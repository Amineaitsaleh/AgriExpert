:- use_module(library(lists)).

% 1. PARAMETRES

% Seuil preliminaire, inferieur au seuil d affichage.

seuil_question(30).

nombre_max_questions(5).

% 2. EXTRACTION RECURSIVE DES SYMPTOMES

symptome_condition(observed(S), _, S) :-
    !.

% Conjonction logique.

symptome_condition((A, B), Visites, S) :-
    !,
    (
        symptome_condition(A, Visites, S)
        ;
        symptome_condition(B, Visites, S)
    ).

% Disjonction logique.

symptome_condition((A ; B), Visites, S) :-
    !,
    (
        symptome_condition(A, Visites, S)
        ;
        symptome_condition(B, Visites, S)
    ).

% Exploration des signes imbriques.

symptome_condition(signe(Code), Visites, S) :-

    !,

    \+ memberchk(signe(Code), Visites),

    clause(signe(Code), Corps),

    symptome_condition(
        Corps,
        [signe(Code) | Visites],
        S
    ).

% Exploration des predicats auxiliaires.

symptome_condition(Predicat, Visites, S) :-

    predicat_auxiliaire(Predicat),

    \+ memberchk(Predicat, Visites),

    clause(Predicat, Corps),

    symptome_condition(
        Corps,
        [Predicat | Visites],
        S
    ).

% 3. SYMPTOMES ASSOCIES A UNE MALADIE

symptomes_maladie(Maladie, Symptomes) :-

    findall(
        S,
        (
            clause(diagnostic(Maladie), Corps),

            symptome_condition(Corps, [], S),

            symptom(S, _, _)
        ),
        Liste
    ),

    sort(Liste, Symptomes).

% 4. MALADIES A AFFINER

maladies_a_affiner(Maladies) :-

    seuil_question(Seuil),

    findall(
        Code,
        (
            disease(Code, _, _),

            score_correspondance(Code, Score),

            Score >= Seuil,

            preuve_symptomatique(Code)
        ),
        Liste
    ),

    sort(Liste, Maladies).

% 5. SYMPTOMES NON RENSEIGNES

symptomes_manquants(Maladie, Manquants) :-

    symptomes_maladie(Maladie, Symptomes),

    findall(
        S,
        (
            member(S, Symptomes),

            \+ symptome_renseigne(S)
        ),
        Manquants
    ).

% 6. QUESTIONS CANDIDATES

questions_candidates(Maladies, Questions) :-

    findall(
        S,
        (
            member(Maladie, Maladies),

            symptomes_manquants(Maladie, Manquants),

            member(S, Manquants)
        ),
        Liste
    ),

    sort(Liste, Questions).

% 7. RELATION SYMPTOME - MALADIE

symptome_associe(Maladie, Symptome) :-

    symptomes_maladie(Maladie, Symptomes),

    memberchk(Symptome, Symptomes).

% 8. POUVOIR DISCRIMINANT
% Une question est interessante lorsqu elle separe

score_question(Symptome, Maladies, Score) :-

    length(Maladies, Total),

    findall(
        Maladie,
        (
            member(Maladie, Maladies),

            symptome_associe(Maladie, Symptome)
        ),
        AvecSymptome
    ),

    length(AvecSymptome, N1),

    N2 is Total - N1,

    (
        Total =:= 1 ->

            Score = 100

        ;

            Score is round(
                400 * N1 * N2 / (Total * Total)
            )
    ).

% 9. CLASSEMENT DES QUESTIONS

questions_classees(Resultats) :-

    maladies_a_affiner(Maladies),

    questions_candidates(Maladies, Questions),

    findall(
        cle(NegScore, Symptome)-
        question(Symptome, Texte, Score),
        (
            member(Symptome, Questions),

            score_question(
                Symptome,
                Maladies,
                Score
            ),

            texte_question(Symptome, Texte),

            NegScore is -Score
        ),
        Liste
    ),

    keysort(Liste, Triee),

    extraire_questions(Triee, Resultats).

extraire_questions([], []).

extraire_questions(
    [_-Question | Suite],
    [Question | Resultats]
) :-

    extraire_questions(Suite, Resultats).

% 10. TEXTES DES QUESTIONS

% Questions personnalisees.

question_personnalisee(
    duvet_blanc_face_inferieure,
    'Observez-vous un duvet blanc sous les feuilles ?'
).

question_personnalisee(
    taches_concentriques,
    'Les taches presentent-elles des anneaux concentriques ?'
).

question_personnalisee(
    taches_avec_halo_jaune,
    'Les taches sont-elles entourees d un halo jaune ?'
).

question_personnalisee(
    presence_mouches_blanches,
    'Observez-vous de petites mouches blanches ?'
).

question_personnalisee(
    presence_thrips,
    'Observez-vous de petits insectes de type thrips ?'
).

question_personnalisee(
    nervures_vertes,
    'Les nervures restent-elles vertes ?'
).

question_personnalisee(
    atteinte_feuilles_anciennes,
    'Les feuilles anciennes sont-elles principalement atteintes ?'
).

question_personnalisee(
    brunissement_vasculaire,
    'Les tissus internes de la tige sont-ils brunis ?'
).

question_personnalisee(
    points_noirs_dans_lesions,
    'Observez-vous de petits points noirs dans les lesions ?'
).

% Generation automatique si aucun texte personnalise
% n est disponible.

texte_question(Symptome, Texte) :-

    question_personnalisee(Symptome, Texte),

    !.

texte_question(Symptome, Texte) :-

    symptom(Symptome, _, Description),

    format(
        atom(Texte),
        'Observez-vous ce symptome : ~w ?',
        [Description]
    ).

% 11. SELECTION DES MEILLEURES QUESTIONS

top_questions(Questions) :-

    questions_classees(Toutes),

    nombre_max_questions(Max),

    prendre_premiers(Max, Toutes, Questions).

% 12. QUESTION SUIVANTE

question_suivante(Symptome, Texte, Score) :-

    questions_classees([
        question(Symptome, Texte, Score) | _
    ]).

% 13. INTERFACE POUR FLASK

repondre_question(Symptome, Reponse) :-

    enregistrer_reponse(Symptome, Reponse).

% FIN DU FICHIER
