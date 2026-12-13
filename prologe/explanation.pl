:- use_module(library(lists)).

% 1. SELECTION DE LA MEILLEURE REGLE

meilleure_regle(Maladie, Corps, Score) :-

    findall(
        NegScore-Regle,
        (
            clause(diagnostic(Maladie), Regle),

            score_regle(Regle, ScoreRegle),

            NegScore is -ScoreRegle
        ),
        Regles
    ),

    keysort(Regles, [MeilleurScore-Corps | _]),

    Score is -MeilleurScore.

% 2. ETAT D UNE CONDITION

etat_condition(Satisfaction, satisfaite) :-
    Satisfaction >= 1.0,
    !.

etat_condition(Satisfaction, partielle) :-
    Satisfaction > 0.0,
    !.

etat_condition(_, non_satisfaite).

% 3. TYPE DE CONDITION

type_condition(type_atteinte(_), organe).

type_condition(observed(_), symptome).

type_condition(signe(_), signe).

% 4. IDENTIFIANT D UNE CONDITION

code_condition(type_atteinte(Code), Code).

code_condition(observed(Code), Code).

code_condition(signe(Code), Code).

% 5. LIBELLES DES CONDITIONS

libelle_condition(observed(Code), Libelle) :-
    symptom(Code, _, Libelle),
    !.

libelle_condition(type_atteinte(Code), Libelle) :-

    format(
        atom(Libelle),
        'Organe atteint : ~w',
        [Code]
    ).

libelle_condition(signe(Code), Libelle) :-

    atomic_list_concat(Mots, '_', Code),

    atomic_list_concat(Mots, ' ', Libelle).

% 6. EXPLICATION D UNE CONDITION
% Format :

expliquer_condition(
    Condition,
    condition(
        Type,
        Code,
        Libelle,
        Poids,
        Pourcentage,
        Points,
        Etat
    )
) :-

    type_condition(Condition, Type),

    code_condition(Condition, Code),

    libelle_condition(Condition, Libelle),

    poids_condition(Condition, Poids),

    satisfaction_condition(
        Condition,
        Satisfaction
    ),

    Pourcentage is round(
        Satisfaction * 100
    ),

    Points is Poids * Satisfaction,

    etat_condition(Satisfaction, Etat).

% 7. EXPLICATION DES CONDITIONS D UNE REGLE

expliquer_conditions(Corps, Explications) :-

    extraire_conditions(Corps, ConditionsBrutes),

    list_to_set(
        ConditionsBrutes,
        Conditions
    ),

    maplist(
        expliquer_condition,
        Conditions,
        Explications
    ).

% 8. EXTRACTION DES SYMPTOMES D UNE REGLE
% Reutilisation du moteur recursif de questions.pl.

symptomes_regle(Corps, Symptomes) :-

    findall(
        S,
        (
            symptome_condition(Corps, [], S),

            symptom(S, _, _)
        ),
        Liste
    ),

    sort(Liste, Symptomes).

% 9. SYMPTOMES PRESENTS

symptomes_presents(Corps, Presents) :-

    symptomes_regle(Corps, Symptomes),

    findall(
        S,
        (
            member(S, Symptomes),

            observed(S)
        ),
        Presents
    ).

% 10. SYMPTOMES EXPLICITEMENT ABSENTS

symptomes_absents(Corps, Absents) :-

    symptomes_regle(Corps, Symptomes),

    findall(
        S,
        (
            member(S, Symptomes),

            absent(S)
        ),
        Absents
    ).

% 11. SYMPTOMES INCONNUS

symptomes_inconnus(Corps, Inconnus) :-

    symptomes_regle(Corps, Symptomes),

    findall(
        S,
        (
            member(S, Symptomes),

            inconnu(S)
        ),
        Inconnus
    ).

% 12. SYMPTOMES NON RENSEIGNES

symptomes_non_renseignes(Corps, Manquants) :-

    symptomes_regle(Corps, Symptomes),

    findall(
        S,
        (
            member(S, Symptomes),

            \+ symptome_renseigne(S)
        ),
        Manquants
    ).

% 13. SIGNES UTILISES PAR LA REGLE
% Format : signe_evalue(Code, Score, Etat)

signes_regle(Corps, Signes) :-

    extraire_conditions(Corps, Conditions),

    findall(
        signe_evalue(Code, Score, Etat),
        (
            member(signe(Code), Conditions),

            satisfaction_condition(
                signe(Code),
                Satisfaction
            ),

            Score is round(
                Satisfaction * 100
            ),

            etat_condition(
                Satisfaction,
                Etat
            )
        ),
        Liste
    ),

    sort(Liste, Signes).

% 14. DETAIL DU CALCUL DU SCORE

detail_score(
    Corps,
    PoidsTotal,
    PointsObtenus,
    Score
) :-

    extraire_conditions(Corps, ConditionsBrutes),

    list_to_set(
        ConditionsBrutes,
        Conditions
    ),

    calculer_poids(
        Conditions,
        PoidsTotal,
        PointsObtenus
    ),

    (
        PoidsTotal =:= 0 ->
            Score = 0
        ;
            Score is round(
                100 * PointsObtenus / PoidsTotal
            )
    ).

% 15. STATUT DE LA REGLE EXPLIQUEE

statut_regle(Corps, complet) :-

    satisfaction_condition(Corps, Satisfaction),

    Satisfaction >= 1.0,

    !.

statut_regle(_, partiel).

% 16. EXPLICATION COMPLETE D UNE MALADIE

expliquer_diagnostic(
    Maladie,
    Score,
    Statut,
    Conditions,
    Signes,
    Presents,
    Absents,
    Inconnus,
    Manquants,
    PoidsTotal,
    PointsObtenus
) :-

    disease(Maladie, _, _),

    meilleure_regle(Maladie, Corps, Score),

    statut_regle(Corps, Statut),

    expliquer_conditions(Corps, Conditions),

    signes_regle(Corps, Signes),

    symptomes_presents(Corps, Presents),

    symptomes_absents(Corps, Absents),

    symptomes_inconnus(Corps, Inconnus),

    symptomes_non_renseignes(Corps, Manquants),

    detail_score(
        Corps,
        PoidsTotal,
        PointsObtenus,
        Score
    ).

% 17. INTERFACE SIMPLIFIEE POUR PYTHON

explication_symptome(
    Maladie,
    Symptome,
    Libelle,
    Etat
) :-

    meilleure_regle(Maladie, Corps, _),

    symptomes_regle(Corps, Symptomes),

    member(Symptome, Symptomes),

    symptom(Symptome, _, Libelle),

    etat_symptome(Symptome, Etat).

explication_condition(
    Maladie,
    Type,
    Code,
    Libelle,
    Poids,
    Pourcentage,
    Points,
    Etat
) :-

    meilleure_regle(Maladie, Corps, _),

    expliquer_conditions(Corps, Conditions),

    member(
        condition(
            Type,
            Code,
            Libelle,
            Poids,
            Pourcentage,
            Points,
            Etat
        ),
        Conditions
    ).

% 18. AFFICHAGE DANS SWI-PROLOG

afficher_explication(Maladie) :-

    expliquer_diagnostic(
        Maladie,
        Score,
        Statut,
        Conditions,
        Signes,
        Presents,
        Absents,
        Inconnus,
        Manquants,
        PoidsTotal,
        PointsObtenus
    ),

    disease(Maladie, Nom, _),

    nl,

    writeln('========================================'),

    format('EXPLICATION : ~w~n', [Nom]),

    writeln('========================================'),

    format('Score : ~w/100~n', [Score]),

    format('Statut : ~w~n', [Statut]),

    nl,

    writeln('CONDITIONS DE LA REGLE :'),

    maplist(
        afficher_condition,
        Conditions
    ),

    nl,

    writeln('SIGNES EVALUES :'),

    maplist(writeln, Signes),

    nl,

    writeln('SYMPTOMES PRESENTS :'),

    afficher_symptomes(Presents),

    nl,

    writeln('SYMPTOMES ABSENTS :'),

    afficher_symptomes(Absents),

    nl,

    writeln('SYMPTOMES INCONNUS :'),

    afficher_symptomes(Inconnus),

    nl,

    writeln('SYMPTOMES NON RENSEIGNES :'),

    afficher_symptomes(Manquants),

    nl,

    format(
        'Calcul : (~2f / ~w) x 100 = ~w~n',
        [PointsObtenus, PoidsTotal, Score]
    ),

    writeln('========================================').

% 19. OUTILS D AFFICHAGE

afficher_condition(
    condition(
        Type,
        _,
        Libelle,
        Poids,
        Pourcentage,
        Points,
        Etat
    )
) :-

    format(
        '- [~w] ~w~n',
        [Type, Libelle]
    ),

    format(
        '  Satisfaction : ~w/100~n',
        [Pourcentage]
    ),

    format(
        '  Points : ~2f / ~w~n',
        [Points, Poids]
    ),

    format(
        '  Etat : ~w~n',
        [Etat]
    ).

afficher_symptomes([]) :-
    writeln('  Aucun.').

afficher_symptomes([S | Suite]) :-

    symptom(S, _, Libelle),

    format('  - ~w~n', [Libelle]),

    afficher_symptomes_suite(Suite).

afficher_symptomes_suite([]).

afficher_symptomes_suite([S | Suite]) :-

    symptom(S, _, Libelle),

    format('  - ~w~n', [Libelle]),

    afficher_symptomes_suite(Suite).

% FIN DU FICHIER
