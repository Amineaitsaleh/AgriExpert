:- use_module(library(lists)).

% 1. POIDS DES CONDITIONS

poids_condition(type_atteinte(_), 10).

poids_condition(observed(_), 30).

poids_condition(signe(_), 60).

% 2. SCORE GLOBAL D UNE MALADIE

score_correspondance(Maladie, Score) :-

    findall(
        ScoreRegle,
        (
            clause(diagnostic(Maladie), Corps),
            score_regle(Corps, ScoreRegle)
        ),
        Scores
    ),

    (
        Scores = [] ->
            Score = 0
        ;
            max_list(Scores, Score)
    ).

% 3. SCORE PONDERE D UNE REGLE

score_regle(Corps, Score) :-

    extraire_conditions(Corps, ConditionsBrutes),

    % Suppression des conditions identiques.
    list_to_set(ConditionsBrutes, Conditions),

    calculer_poids(
        Conditions,
        PoidsTotal,
        PoidsSatisfait
    ),

    (
        PoidsTotal =:= 0 ->
            Score = 0
        ;
            Score is round(
                100 * PoidsSatisfait / PoidsTotal
            )
    ).

% 4. EXTRACTION DES CONDITIONS CONJONCTIVES
% Exemple :

extraire_conditions((A, B), Conditions) :-
    !,

    extraire_conditions(A, ConditionsA),

    extraire_conditions(B, ConditionsB),

    append(
        ConditionsA,
        ConditionsB,
        Conditions
    ).

extraire_conditions(Condition, [Condition]).

% 5. CALCUL DES POIDS

calculer_poids([], 0, 0).

calculer_poids(
    [Condition | Suite],
    PoidsTotal,
    PoidsSatisfait
) :-

    poids_condition(Condition, Poids),

    satisfaction_condition(
        Condition,
        Satisfaction
    ),

    Points is Poids * Satisfaction,

    calculer_poids(
        Suite,
        TotalSuite,
        SatisfaitSuite
    ),

    PoidsTotal is Poids + TotalSuite,

    PoidsSatisfait is Points + SatisfaitSuite.

% 6. SATISFACTION D UNE CONDITION
% Resultat compris entre 0.0 et 1.0.

satisfaction_condition(Condition, Satisfaction) :-

    evaluer_condition(
        Condition,
        [],
        Satisfaction
    ).

% 7. EVALUATION RECURSIVE

% 7.1 Constantes logiques

evaluer_condition(true, _, 1.0) :-
    !.

evaluer_condition(fail, _, 0.0) :-
    !.

evaluer_condition(false, _, 0.0) :-
    !.

% 7.2 Symptome observe

evaluer_condition(observed(Symptome), _, Score) :-
    !,

    (
        observed(Symptome) ->
            Score = 1.0
        ;
            Score = 0.0
    ).

% 7.3 Organe atteint

evaluer_condition(type_atteinte(Organe), _, Score) :-
    !,

    (
        type_atteinte(Organe) ->
            Score = 1.0
        ;
            Score = 0.0
    ).

% 7.4 Operateur ET
% Moyenne de toutes les conditions.

evaluer_condition((A, B), Visites, Score) :-
    !,

    extraire_conditions((A, B), ConditionsBrutes),

    list_to_set(ConditionsBrutes, Conditions),

    evaluer_liste(
        Conditions,
        Visites,
        Scores
    ),

    moyenne_scores(Scores, Score).

% 7.5 Operateur OU
% Conservation de la meilleure branche.

evaluer_condition((A ; B), Visites, Score) :-
    !,

    evaluer_condition(A, Visites, ScoreA),

    evaluer_condition(B, Visites, ScoreB),

    Score is max(ScoreA, ScoreB).

% 7.6 Protection contre les cycles
% Evite une recursion infinie si une regle

evaluer_condition(Condition, Visites, 0.0) :-

    memberchk(Condition, Visites),

    !.

% 7.7 Evaluation des signes inferes

evaluer_condition(signe(Signe), Visites, Score) :-
    !,

    evaluer_predicat(
        signe(Signe),
        Visites,
        Score
    ).

% 7.8 Evaluation des predicats auxiliaires autorises

evaluer_condition(Predicat, Visites, Score) :-

    predicat_auxiliaire(Predicat),

    !,

    evaluer_predicat(
        Predicat,
        Visites,
        Score
    ).

% 7.9 Condition non prise en charge

evaluer_condition(_, _, 0.0).

% 8. PREDICATS AUXILIAIRES AUTORISES
% Predicats definis dans signs.pl.

predicat_auxiliaire(atteinte_vasculaire).

predicat_auxiliaire(fletrissement_plante).

predicat_auxiliaire(jaunissement_plante).

predicat_auxiliaire(developpement_reduit).

% 9. EVALUATION DU CORPS D UN PREDICAT
% Si plusieurs clauses existent, elles representent

evaluer_predicat(Predicat, Visites, Score) :-

    findall(
        ScoreClause,
        (
            clause(Predicat, Corps),

            evaluer_condition(
                Corps,
                [Predicat | Visites],
                ScoreClause
            )
        ),
        Scores
    ),

    (
        Scores = [] ->
            Score = 0.0
        ;
            max_list(Scores, Score)
    ).

% 10. EVALUATION D UNE LISTE DE CONDITIONS

evaluer_liste([], _, []).

evaluer_liste(
    [Condition | Suite],
    Visites,
    [Score | AutresScores]
) :-

    evaluer_condition(
        Condition,
        Visites,
        Score
    ),

    evaluer_liste(
        Suite,
        Visites,
        AutresScores
    ).

% 11. MOYENNE DES SCORES

moyenne_scores([], 0.0) :-
    !.

moyenne_scores(Scores, Moyenne) :-

    sum_list(Scores, Somme),

    length(Scores, Nombre),

    Moyenne is Somme / Nombre.

% 12. POURCENTAGE DE SATISFACTION D UN SIGNE
% Utile pour les tests et les explications.

score_signe(Signe, Pourcentage) :-

    satisfaction_condition(
        signe(Signe),
        Satisfaction
    ),

    Pourcentage is round(Satisfaction * 100).

% FIN DU FICHIER
