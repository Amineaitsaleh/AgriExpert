:- ensure_loaded('main.pl').

:- begin_tests(diagnostic_tomate).

test(mildiou) :-
    set_patient(tous, [
        taches_brunes,
        taches_humides,
        duvet_blanc_face_inferieure
    ]),
    once(diagnostic(mildiou)).

test(alternariose) :-
    set_patient(tous, [
        taches_brunes,
        taches_concentriques,
        jaunissement_feuilles
    ]),
    once(diagnostic(alternariose)).

test(oidium) :-
    set_patient(tous, [
        poudre_blanche,
        dessechement_feuilles
    ]),
    once(diagnostic(oidium)).

test(fusariose) :-
    set_patient(tous, [
        brunissement_vasculaire,
        jaunissement_unilateral
    ]),
    once(diagnostic(fusariose)).

test(verticilliose) :-
    set_patient(tous, [
        lesions_en_v,
        fletrissement_feuilles
    ]),
    once(diagnostic(verticilliose)).

test(pourriture_grise) :-
    set_patient(tous, [
        moisissure_grise,
        taches_humides
    ]),
    once(diagnostic(pourriture_grise)).

test(anthracnose) :-
    set_patient(tous, [
        taches_brunes_fruits,
        taches_enfoncees_fruits,
        atteinte_fruits_murs
    ]),
    once(diagnostic(anthracnose)).

test(septoriose) :-
    set_patient(tous, [
        taches_centre_gris_bord_sombre,
        points_noirs_dans_lesions
    ]),
    once(diagnostic(septoriose)).

test(tache_bacterienne) :-
    set_patient(tous, [
        lesions_liegeuses_fruits,
        taches_noires_fruits
    ]),
    once(diagnostic(tache_bacterienne)).

test(chancre_bacterien) :-
    set_patient(tous, [
        chancre_tige,
        taches_oeil_oiseau
    ]),
    once(diagnostic(chancre_bacterien)).

test(virus_mosaique) :-
    set_patient(tous, [
        mosaique_feuilles,
        deformation_feuilles
    ]),
    once(diagnostic(virus_mosaique)).

test(virus_feuilles_jaunes) :-
    set_patient(tous, [
        enroulement_vers_haut,
        atteinte_jeunes_feuilles,
        jaunissement_feuilles
    ]),
    once(diagnostic(virus_feuilles_jaunes)).

test(virus_tomate_bronzee) :-
    set_patient(tous, [
        bronzage_feuilles,
        anneaux_fruits
    ]),
    once(diagnostic(virus_tomate_bronzee)).

test(pourriture_apicale) :-
    set_patient(tous, [
        tache_sombre_extremite_florale,
        taches_enfoncees_fruits
    ]),
    once(diagnostic(pourriture_apicale)).

test(carence_magnesium) :-
    set_patient(tous, [
        jaunissement_internervaire,
        nervures_vertes,
        atteinte_feuilles_anciennes
    ]),
    once(diagnostic(carence_magnesium)).

% Tests negatifs

test(aucun_symptome, [fail]) :-
    set_patient(tous, []),
    diagnostic(_).

test(symptome_general_insuffisant, [fail]) :-
    set_patient(tous, [
        jaunissement_feuilles
    ]),
    diagnostic(_).

test(moisissure_blanche_non_botrytis, [fail]) :-
    set_patient(tous, [
        moisissure_blanche,
        taches_humides
    ]),
    diagnostic(pourriture_grise).

test(mouches_blanches_seules, [fail]) :-
    set_patient(tous, [
        presence_mouches_blanches
    ]),
    diagnostic(virus_feuilles_jaunes).

test(thrips_seuls, [fail]) :-
    set_patient(tous, [
        presence_thrips
    ]),
    diagnostic(virus_tomate_bronzee).

:- end_tests(diagnostic_tomate).
