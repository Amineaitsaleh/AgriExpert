% 0. PREDICATS AUXILIAIRES

% Atteinte des tissus vasculaires.

atteinte_vasculaire :-
    ( observed(decoloration_vasculaire)
    ; observed(brunissement_vasculaire)
    ).

% Fletrissement de la plante ou des feuilles.

fletrissement_plante :-
    ( observed(fletrissement_general)
    ; observed(fletrissement_feuilles)
    ).

% Jaunissement general ou foliaire.

jaunissement_plante :-
    ( observed(jaunissement_general)
    ; observed(jaunissement_feuilles)
    ).

% Reduction du developpement de la plante.

developpement_reduit :-
    ( observed(croissance_reduite)
    ; observed(retard_croissance)
    ).

% 1. SIGNES FOLIAIRES

% 1.1 Lesions foliaires sombres et humides

signe(lesions_foliaires_sombres_humides) :-
    ( observed(taches_brunes)
    ; observed(taches_noires)
    ),
    observed(taches_humides).

% 1.2 Lesions concentriques brunatres

signe(lesions_concentriques_brunatres) :-
    observed(taches_brunes),
    observed(taches_concentriques).

% 1.3 Lesions foliaires avec halo jaune

signe(lesions_foliaires_avec_halo_jaune) :-
    ( observed(taches_brunes)
    ; observed(taches_noires)
    ; observed(taches_humides_angulaires)
    ),
    observed(taches_avec_halo_jaune).

% 1.4 Petites lesions grises avec jaunissement

signe(petites_lesions_grises_avec_jaunissement) :-
    observed(petites_taches_grises),
    observed(jaunissement_feuilles).

% 1.5 Necrose foliaire seche

signe(necrose_foliaire_seche) :-
    observed(necrose_feuilles),
    observed(dessechement_feuilles).

% 1.6 Jaunissement avec chute foliaire

signe(jaunissement_avec_chute_foliaire) :-
    observed(jaunissement_feuilles),
    observed(chute_feuilles).

% 1.7 Mosaique avec deformation foliaire

signe(mosaique_avec_deformation_foliaire) :-
    observed(mosaique_feuilles),
    observed(deformation_feuilles).

% 1.8 Enroulement avec jaunissement

signe(enroulement_avec_jaunissement) :-
    ( observed(enroulement_feuilles)
    ; observed(enroulement_vers_haut)
    ),
    jaunissement_plante.

% 1.9 Poudre blanche avec degradation foliaire

signe(poudre_blanche_avec_degradation_foliaire) :-
    observed(poudre_blanche),
    ( observed(necrose_feuilles)
    ; observed(dessechement_feuilles)
    ).

% 1.10 Moisissure avec lesion foliaire
% Signe general, non specifique d une maladie.

signe(moisissure_avec_lesion_foliaire) :-
    ( observed(moisissure_grise)
    ; observed(moisissure_blanche)
    ),
    ( observed(taches_humides)
    ; observed(necrose_feuilles)
    ).

% 1.11 Lesions humides avec duvet blanc
% Signe compatible avec le mildiou.

signe(lesions_humides_avec_duvet_blanc) :-
    signe(lesions_foliaires_sombres_humides),
    observed(duvet_blanc_face_inferieure).

% 1.12 Lesions septoriennes
% Centre gris, bord sombre et petits points noirs.

signe(lesions_septoriennes) :-
    observed(taches_centre_gris_bord_sombre),
    observed(points_noirs_dans_lesions).

% 1.13 Moisissure grise avec lesion
% Signe compatible avec la pourriture grise.

signe(moisissure_grise_avec_lesion) :-
    observed(moisissure_grise),
    ( observed(taches_humides)
    ; observed(necrose_feuilles)
    ).

% 1.14 Chlorose internervaire des feuilles anciennes
% Signe compatible avec une carence en magnesium.

signe(chlorose_internervaire_ancienne) :-
    observed(jaunissement_internervaire),
    observed(nervures_vertes),
    observed(atteinte_feuilles_anciennes).

% 1.15 Lesions en V avec fletrissement
% Signe compatible avec la verticilliose.

signe(lesions_en_v_avec_fletrissement) :-
    observed(lesions_en_v),
    fletrissement_plante.

% 1.16 Enroulement des jeunes feuilles jaunes
% Signe compatible avec le TYLCV.

signe(enroulement_jeunes_feuilles_jaunes) :-
    observed(enroulement_vers_haut),
    observed(atteinte_jeunes_feuilles),
    observed(jaunissement_feuilles).

% 1.17 Bronzage avec necrose
% Signe compatible avec le TSWV.

signe(bronzage_avec_necrose) :-
    observed(bronzage_feuilles),
    observed(necrose_feuilles).

% 2. SIGNES DE LA TIGE

% 2.1 Chancre avec atteinte vasculaire

signe(chancre_avec_atteinte_vasculaire) :-
    ( observed(chancre_tige)
    ; observed(chancres_tige_allonges)
    ),
    atteinte_vasculaire.

% 2.2 Lesion sombre avec atteinte vasculaire

signe(lesion_sombre_avec_atteinte_vasculaire) :-
    ( observed(taches_brunes_tige)
    ; observed(noircissement_tige)
    ),
    atteinte_vasculaire.

% 2.3 Pourriture de la tige avec moisissure

signe(pourriture_tige_avec_moisissure) :-
    observed(pourriture_tige),
    observed(moisissure_tige).

% 2.4 Chancre avec fletrissement

signe(chancre_avec_fletrissement) :-
    ( observed(chancre_tige)
    ; observed(chancres_tige_allonges)
    ),
    ( observed(fletrissement_tige)
    ; observed(fletrissement_general)
    ).

% 2.5 Tige retrecie avec fletrissement

signe(tige_retrecie_avec_fletrissement) :-
    observed(retrecissement_tige),
    ( observed(fletrissement_tige)
    ; observed(fletrissement_general)
    ).

% 2.6 Lesion encerclante avec fletrissement

signe(lesion_encerclante_avec_fletrissement) :-
    observed(lesion_tige_qui_entoure),
    ( observed(fletrissement_tige)
    ; observed(fletrissement_general)
    ).

% 2.7 Atteinte vasculaire unilaterale
% Signe compatible avec la fusariose.

signe(atteinte_vasculaire_unilaterale) :-
    atteinte_vasculaire,
    ( observed(jaunissement_unilateral)
    ; observed(fletrissement_unilateral)
    ).

% 3. SIGNES DES RACINES

% 3.1 Pourriture racinaire avec decoloration

signe(pourriture_racinaire_avec_decoloration) :-
    observed(pourriture_racines),
    ( observed(brunissement_racines)
    ; observed(noircissement_racines)
    ).

% 3.2 Necrose racinaire avec deformation

signe(necrose_racinaire_avec_deformation) :-
    observed(necrose_racines),
    observed(racines_deformees).

% 3.3 Galles avec faible developpement

signe(galles_avec_faible_developpement) :-
    observed(galles_racines),
    developpement_reduit.

% 3.4 Developpement racinaire insuffisant

signe(developpement_racinaire_insuffisant) :-
    ( observed(racines_peu_developpees)
    ; observed(absence_racines_secondaires)
    ),
    developpement_reduit.

% 4. SIGNES DES FRUITS

% 4.1 Lesions circulaires brunatres

signe(lesions_circulaires_brunatres_fruit) :-
    observed(taches_brunes_fruits),
    observed(taches_circulaires_fruits).

% 4.2 Lesions enfoncees sur les fruits

signe(lesions_enfoncees_fruit) :-
    observed(taches_enfoncees_fruits),
    ( observed(taches_brunes_fruits)
    ; observed(taches_noires_fruits)
    ).

% 4.3 Pourriture avec ramollissement

signe(pourriture_avec_ramollissement_fruit) :-
    observed(pourriture_fruits),
    observed(ramollissement_fruits).

% 4.4 Lesions aqueuses avec pourriture

signe(lesions_aqueuses_avec_pourriture_fruit) :-
    observed(taches_aqueuses_fruits),
    observed(pourriture_fruits).

% 4.5 Lesion apicale necrotique

signe(lesion_apicale_necrotique) :-
    observed(tache_sombre_extremite_florale),
    observed(necrose_fruits).

% 4.6 Anneaux avec maturation irreguliere

signe(anneaux_avec_maturation_irreguliere) :-
    observed(anneaux_fruits),
    observed(maturation_irreguliere).

% 4.7 Fruit fissure et deforme

signe(fruit_fissure_et_deforme) :-
    observed(fissures_fruits),
    observed(deformation_fruits).

% 4.8 Lesions enfoncees sur les fruits murs
% Signe compatible avec l anthracnose.

signe(lesions_enfoncees_fruits_murs) :-
    signe(lesions_enfoncees_fruit),
    observed(atteinte_fruits_murs).

% 4.9 Lesions liegeuses et sombres
% Signe compatible avec la tache bacterienne.

signe(lesions_liegeuses_et_sombres) :-
    observed(lesions_liegeuses_fruits),
    ( observed(taches_brunes_fruits)
    ; observed(taches_noires_fruits)
    ).

% 4.10 Lesion apicale enfoncee
% Signe compatible avec la pourriture apicale.

signe(lesion_apicale_enfoncee) :-
    observed(tache_sombre_extremite_florale),
    observed(taches_enfoncees_fruits).

% 5. SIGNES GENERAUX DE LA PLANTE

% 5.1 Fletrissement avec jaunissement

signe(fletrissement_avec_jaunissement) :-
    fletrissement_plante,
    jaunissement_plante.

% 5.2 Fletrissement avec croissance reduite

signe(fletrissement_avec_croissance_reduite) :-
    fletrissement_plante,
    developpement_reduit.

% 5.3 Jaunissement avec croissance reduite

signe(jaunissement_avec_croissance_reduite) :-
    jaunissement_plante,
    developpement_reduit.

% 5.4 Jaunissement avec faible production

signe(jaunissement_avec_faible_production) :-
    jaunissement_plante,
    observed(faible_production).

% 5.5 Chute des fleurs avec faible production

signe(chute_fleurs_avec_faible_production) :-
    observed(chute_fleurs),
    observed(faible_production).

% 5.6 Mort de la plante avec fletrissement

signe(mort_avec_fletrissement) :-
    observed(mort_plante),
    fletrissement_plante.

% 6. SIGNES ASSOCIES AUX RAVAGEURS
% La presence d un insecte vecteur constitue un indice.

% 6.1 Pucerons avec miellat

signe(pucerons_avec_miellat) :-
    observed(presence_pucerons),
    observed(miellat_feuilles).

% 6.2 Mouches blanches avec jaunissement

signe(mouches_blanches_avec_jaunissement) :-
    observed(presence_mouches_blanches),
    jaunissement_plante.

% 6.3 Thrips avec points argentes

signe(thrips_avec_points_argentes) :-
    observed(presence_thrips),
    observed(points_argentes).

% 6.4 Chenilles avec degats foliaires

signe(chenilles_avec_degats_foliaires) :-
    observed(presence_chenilles),
    ( observed(feuilles_mangees)
    ; observed(perforation_feuilles)
    ).

% 6.5 Galeries avec degats foliaires

signe(galeries_avec_degats_foliaires) :-
    observed(galeries_feuilles),
    ( observed(feuilles_mangees)
    ; observed(perforation_feuilles)
    ).

% 6.6 Acariens avec toiles

signe(acariens_avec_toiles) :-
    observed(presence_acariens),
    observed(toiles_feuilles).

% 6.7 Enroulement jaune avec mouches blanches
% Indice supplementaire en faveur du TYLCV.

signe(enroulement_jaune_avec_mouches_blanches) :-
    signe(enroulement_avec_jaunissement),
    observed(presence_mouches_blanches).

% 6.8 Bronzage avec thrips
% Indice supplementaire en faveur du TSWV.

signe(bronzage_avec_thrips) :-
    observed(bronzage_feuilles),
    observed(presence_thrips).

% 7. SIGNES MULTI-ORGANES
% Combinaison de symptomes observes sur plusieurs

% 7.1 Chancre avec taches en oeil d oiseau
% Signe compatible avec le chancre bacterien.

signe(chancre_avec_taches_oeil_oiseau) :-
    observed(taches_oeil_oiseau),
    ( observed(chancre_tige)
    ; observed(chancres_tige_allonges)
    ).

% 7.2 Bronzage avec anneaux sur les fruits
% Signe compatible avec le TSWV.

signe(bronzage_avec_anneaux_fruits) :-
    observed(bronzage_feuilles),
    observed(anneaux_fruits).

% 8. OUTILS DE CONSULTATION

% Retourner tous les signes inferes sans doublons.

signes_inferes(Signes) :-
    findall(Signe, signe(Signe), Liste),
    sort(Liste, Signes).

% Retourner le nombre de signes inferes.

nombre_signes_inferes(Nombre) :-
    signes_inferes(Signes),
    length(Signes, Nombre).

% FIN DU FICHIER
