:- dynamic absent/1.
:- dynamic inconnu/1.
:- dynamic type_atteinte/1.
:- dynamic observed/1.

% 1. Initialisation du patient

set_patient(Organe, Symptomes) :-
    effacer_patient,
    enregistrer_organes(Organe, Symptomes),
    enregistrer_symptomes(Symptomes).

% 2. Deduction automatique des organes atteints

enregistrer_organes(tous, Symptomes) :-
    !,

    findall(
        Organe,
        (
            member(Symptome, Symptomes),
            symptom(Symptome, Organe, _),
            memberchk(
                Organe,
                [feuilles, tige, racines, fruits]
            )
        ),
        OrganesAvecDoublons
    ),

    sort(OrganesAvecDoublons, Organes),

    enregistrer_liste_organes(Organes).

% 3. Selection manuelle d un organe

enregistrer_organes(Organe, _) :-
    memberchk(
        Organe,
        [feuilles, tige, racines, fruits]
    ),
    !,

    assertz(type_atteinte(Organe)).

enregistrer_organes(_, _).

% 4. Enregistrement des organes

enregistrer_liste_organes([]).

enregistrer_liste_organes([Organe | Suite]) :-

    assertz(type_atteinte(Organe)),

    enregistrer_liste_organes(Suite).

% 5. Enregistrement des symptomes observes

enregistrer_symptomes([]).

enregistrer_symptomes([Symptome | Suite]) :-

    (
        observed(Symptome) ->
            true
        ;
            assertz(observed(Symptome))
    ),

    enregistrer_symptomes(Suite).

% 6. Reinitialisation de la base de faits
% Ne jamais supprimer signe/1 :

effacer_patient :-
    retractall(type_atteinte(_)),
    retractall(observed(_)),
    retractall(absent(_)),
    retractall(inconnu(_)).

% Gestion des reponses interactives

% Verification des valeurs autorisees.

reponse_valide(oui).
reponse_valide(non).
reponse_valide(inconnu).

% Enregistrer ou modifier une reponse.

enregistrer_reponse(Symptome, Reponse) :-

    symptom(Symptome, _, _),

    reponse_valide(Reponse),

    retractall(observed(Symptome)),
    retractall(absent(Symptome)),
    retractall(inconnu(Symptome)),

    ajouter_reponse(Symptome, Reponse),

    actualiser_organes.

ajouter_reponse(Symptome, oui) :-
    assertz(observed(Symptome)).

ajouter_reponse(Symptome, non) :-
    assertz(absent(Symptome)).

ajouter_reponse(Symptome, inconnu) :-
    assertz(inconnu(Symptome)).

% Actualisation automatique des organes atteints.

actualiser_organes :-

    findall(S, observed(S), Symptomes),

    retractall(type_atteinte(_)),

    enregistrer_organes(tous, Symptomes).

% Verification si un symptome a deja ete renseigne.

symptome_renseigne(Symptome) :-
    (
        observed(Symptome)
        ;
        absent(Symptome)
        ;
        inconnu(Symptome)
    ),
    !.

% Retourner l etat d un symptome.

etat_symptome(S, present) :-
    observed(S),
    !.

etat_symptome(S, absent) :-
    absent(S),
    !.

etat_symptome(S, inconnu) :-
    inconnu(S),
    !.

etat_symptome(_, non_renseigne).
