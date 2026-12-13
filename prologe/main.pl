% 1. CHARGEMENT DES FICHIERS

:- use_module(library(lists)).
:- ensure_loaded('symptoms.pl').
:- ensure_loaded('patient.pl').
:- ensure_loaded('diseases.pl').
:- ensure_loaded('signs.pl').
:- ensure_loaded('rules.pl').
:- ensure_loaded('score.pl').
:- ensure_loaded('questions.pl').
:- ensure_loaded('explanation.pl').
:- ensure_loaded('treatments.pl').

% 2. PARAMETRES DU DIAGNOSTIC

% Score minimal pour retenir une maladie.

seuil_diagnostic(50).

% Nombre maximal de resultats.

nombre_max_resultats(3).

% 3. LANCEMENT DU DIAGNOSTIC

main(Organe, Symptomes) :-

    set_patient(Organe, Symptomes),

    afficher_resultats.

% 4. STATUT DU DIAGNOSTIC
% complet : une regle est entierement satisfaite.

statut_diagnostic(Code, complet) :-
    once(diagnostic(Code)),
    !.

statut_diagnostic(_, partiel).

% 5. PRIORITE DU STATUT
% Utilisee en cas d egalite des scores.

priorite_statut(complet, 0).

priorite_statut(partiel, 1).

% 6. NIVEAU DE CORRESPONDANCE

niveau_correspondance(Score, forte) :-
    Score >= 80,
    !.

niveau_correspondance(Score, moyenne) :-
    Score >= 50,
    !.

niveau_correspondance(_, insuffisante).

% 7. VERIFICATION DES PREUVES SYMPTOMATIQUES
% Une maladie doit disposer d au moins un indice

preuve_symptomatique(Code) :-

    clause(diagnostic(Code), Corps),

    extraire_conditions(Corps, Conditions),

    member(Condition, Conditions),

    condition_symptomatique(Condition),

    satisfaction_condition(Condition, Satisfaction),

    Satisfaction > 0,

    !.

condition_symptomatique(observed(_)).

condition_symptomatique(signe(_)).

% 8. MALADIE CANDIDATE

maladie_candidate(
    Code,
    Nom,
    Description,
    Score,
    Statut,
    Niveau
) :-

    disease(Code, Nom, Description),

    score_correspondance(Code, Score),

    seuil_diagnostic(Seuil),

    Score >= Seuil,

    preuve_symptomatique(Code),

    statut_diagnostic(Code, Statut),

    niveau_correspondance(Score, Niveau).

% 9. CLASSEMENT DETAILLE
% Criteres :

resultats_classes(Resultats) :-

    findall(
        cle(NegScore, Priorite, Code)-
        resultat(
            Code,
            Nom,
            Description,
            Score,
            Statut,
            Niveau
        ),
        (
            maladie_candidate(
                Code,
                Nom,
                Description,
                Score,
                Statut,
                Niveau
            ),

            NegScore is -Score,

            priorite_statut(Statut, Priorite)
        ),
        Liste
    ),

    keysort(Liste, ListeTriee),

    extraire_resultats(ListeTriee, Resultats).

% 10. EXTRACTION DES RESULTATS

extraire_resultats([], []).

extraire_resultats(
    [_-Resultat | Suite],
    [Resultat | Resultats]
) :-

    extraire_resultats(Suite, Resultats).

% 11. SELECTION DU TOP 3

top_resultats(Resultats) :-

    resultats_classes(TousResultats),

    nombre_max_resultats(Max),

    prendre_premiers(Max, TousResultats, Resultats).

prendre_premiers(0, _, []) :-
    !.

prendre_premiers(_, [], []) :-
    !.

prendre_premiers(
    N,
    [Element | Suite],
    [Element | Resultats]
) :-

    N > 0,

    N1 is N - 1,

    prendre_premiers(N1, Suite, Resultats).

% 12. COMPATIBILITE AVEC L ANCIEN MAIN.PL
% Format historique :

resultats_tries(Resultats) :-

    resultats_classes(ResultatsClasses),

    findall(
        NegScore-(Code-Nom),
        (
            member(
                resultat(
                    Code,
                    Nom,
                    _,
                    Score,
                    _,
                    _
                ),
                ResultatsClasses
            ),

            NegScore is -Score
        ),
        Resultats
    ).

% 13. INTERFACE POUR PYTHON / FLASK
% Retourne les maladies du Top 3 une par une.

resultat_diagnostic(
    Code,
    Nom,
    Description,
    Score,
    Statut,
    Niveau
) :-

    top_resultats(Resultats),

    member(
        resultat(
            Code,
            Nom,
            Description,
            Score,
            Statut,
            Niveau
        ),
        Resultats
    ).

% 14. AFFICHAGE DES RESULTATS DANS SWI-PROLOG

afficher_resultats :-

    top_resultats(Resultats),

    nl,

    writeln('========================================'),

    writeln('       RESULTATS DU DIAGNOSTIC'),

    writeln('========================================'),

    (
        Resultats = [] ->

            writeln(
                'Informations insuffisantes pour le diagnostic.'
            )

        ;

            afficher_liste_resultats(Resultats, 1)
    ),

    nl,

    writeln('----------------------------------------'),

    writeln(
        'Le score mesure une correspondance symptomatique.'
    ),

    writeln(
        'Il ne represente pas une probabilite de maladie.'
    ),

    writeln('----------------------------------------').

% 15. AFFICHAGE DETAILLE

afficher_liste_resultats([], _).

afficher_liste_resultats(
    [
        resultat(
            Code,
            Nom,
            Description,
            Score,
            Statut,
            Niveau
        ) | Suite
    ],
    Rang
) :-

    nl,

    format('~w. ~w (~w)~n', [Rang, Nom, Code]),

    format('   Score  : ~w/100~n', [Score]),

    format('   Statut : ~w~n', [Statut]),

    format('   Niveau : ~w~n', [Niveau]),

    format('   Description : ~w~n', [Description]),

    RangSuivant is Rang + 1,

    afficher_liste_resultats(Suite, RangSuivant).

% 16. REINITIALISATION DU PATIENT

reinitialiser :-

    effacer_patient,

    writeln('Les observations ont ete effacees.').

% FIN DU FICHIER
