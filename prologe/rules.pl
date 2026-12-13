% 1. MILDIOU
% Agent : Phytophthora infestans

% Profil foliaire caracteristique :
% lesions sombres et humides avec duvet blanc.

diagnostic(mildiou) :-
    type_atteinte(feuilles),
    signe(lesions_humides_avec_duvet_blanc).

% Profil foliaire sans observation directe du duvet.

diagnostic(mildiou) :-
    type_atteinte(feuilles),
    signe(lesions_foliaires_sombres_humides),
    observed(necrose_feuilles).

% Profil sur les fruits.

diagnostic(mildiou) :-
    type_atteinte(fruits),
    observed(taches_brunes_fruits),
    observed(taches_aqueuses_fruits),
    signe(lesions_foliaires_sombres_humides).

% 2. ALTERNARIOSE
% Agent : Alternaria spp.

% Lesions concentriques brunatres sur les feuilles.

diagnostic(alternariose) :-
    type_atteinte(feuilles),
    signe(lesions_concentriques_brunatres),
    observed(jaunissement_feuilles).

% Profil foliaire avec necrose.

diagnostic(alternariose) :-
    type_atteinte(feuilles),
    signe(lesions_concentriques_brunatres),
    observed(necrose_feuilles).

% 3. OIDIUM
% Type : Maladie fongique

% Poudre blanche avec degradation foliaire.

diagnostic(oidium) :-
    type_atteinte(feuilles),
    signe(poudre_blanche_avec_degradation_foliaire).

% Profil foliaire avec taches jaunes.

diagnostic(oidium) :-
    type_atteinte(feuilles),
    observed(poudre_blanche),
    observed(taches_jaunes).

% 4. FUSARIOSE
% Agent : Fusarium oxysporum f. sp. lycopersici

% Atteinte vasculaire et symptomes unilateraux.

diagnostic(fusariose) :-
    type_atteinte(tige),
    signe(atteinte_vasculaire_unilaterale).

% Profil vasculaire avec fletrissement et jaunissement.

diagnostic(fusariose) :-
    type_atteinte(tige),
    observed(brunissement_vasculaire),
    signe(fletrissement_avec_jaunissement).

% Profil foliaire unilateral.

diagnostic(fusariose) :-
    type_atteinte(feuilles),
    observed(jaunissement_unilateral),
    observed(fletrissement_unilateral).

% 5. VERTICILLIOSE
% Agent : Verticillium spp.

% Lesions en V au bord des feuilles avec fletrissement.

diagnostic(verticilliose) :-
    type_atteinte(feuilles),
    signe(lesions_en_v_avec_fletrissement).

% Profil vasculaire associe aux lesions en V.

diagnostic(verticilliose) :-
    type_atteinte(tige),
    observed(brunissement_vasculaire),
    observed(lesions_en_v).

% 6. POURRITURE GRISE
% Agent : Botrytis cinerea

% Moisissure grise sur une lesion foliaire.

diagnostic(pourriture_grise) :-
    type_atteinte(feuilles),
    signe(moisissure_grise_avec_lesion).

% Pourriture de la tige avec moisissure et
% presence de moisissure grise sur les feuilles.

diagnostic(pourriture_grise) :-
    type_atteinte(tige),
    signe(pourriture_tige_avec_moisissure),
    observed(moisissure_grise).

% 7. ANTHRACNOSE
% Agent : Colletotrichum spp.

% Lesions sombres et enfoncees sur les fruits murs.

diagnostic(anthracnose) :-
    type_atteinte(fruits),
    signe(lesions_enfoncees_fruits_murs).

% Lesions circulaires et enfoncees sur fruits murs.

diagnostic(anthracnose) :-
    type_atteinte(fruits),
    signe(lesions_circulaires_brunatres_fruit),
    observed(taches_enfoncees_fruits),
    observed(atteinte_fruits_murs).

% 8. SEPTORIOSE
% Agent : Septoria lycopersici

% Lesions a centre gris, bord sombre et points noirs.

diagnostic(septoriose) :-
    type_atteinte(feuilles),
    signe(lesions_septoriennes).

% Profil foliaire avec jaunissement et lesions
% a centre gris et bord sombre.

diagnostic(septoriose) :-
    type_atteinte(feuilles),
    signe(petites_lesions_grises_avec_jaunissement),
    observed(taches_centre_gris_bord_sombre).

% 9. TACHE BACTERIENNE
% Agent : Xanthomonas spp.

% Lesions humides angulaires avec halo jaune.

diagnostic(tache_bacterienne) :-
    type_atteinte(feuilles),
    observed(taches_humides_angulaires),
    observed(taches_avec_halo_jaune).

% Lesions sombres et liegeuses sur les fruits.

diagnostic(tache_bacterienne) :-
    type_atteinte(fruits),
    signe(lesions_liegeuses_et_sombres).

% Profil multi-organes.

diagnostic(tache_bacterienne) :-
    type_atteinte(fruits),
    signe(lesions_liegeuses_et_sombres),
    observed(taches_humides_angulaires).

% 10. CHANCRE BACTERIEN
% Agent : Clavibacter michiganensis

% Chancre de la tige avec atteinte vasculaire.

diagnostic(chancre_bacterien) :-
    type_atteinte(tige),
    signe(chancre_avec_atteinte_vasculaire).

% Chancre de la tige avec taches en oeil d oiseau
% sur les fruits.

diagnostic(chancre_bacterien) :-
    type_atteinte(fruits),
    signe(chancre_avec_taches_oeil_oiseau).

% Profil avec fletrissement et taches caracteristiques
% sur les fruits.

diagnostic(chancre_bacterien) :-
    type_atteinte(tige),
    signe(chancre_avec_fletrissement),
    observed(taches_oeil_oiseau).

% 11. VIRUS DE LA MOSAIQUE DE LA TOMATE
% Agent : Tomato mosaic virus (ToMV)

% Mosaique et deformation des feuilles.

diagnostic(virus_mosaique) :-
    type_atteinte(feuilles),
    signe(mosaique_avec_deformation_foliaire).

% Mosaique associee a une reduction de croissance.

diagnostic(virus_mosaique) :-
    type_atteinte(feuilles),
    observed(mosaique_feuilles),
    observed(croissance_reduite).

% 12. VIRUS DES FEUILLES JAUNES
% Agent : Tomato yellow leaf curl virus (TYLCV)

% Enroulement vers le haut et jaunissement
% des jeunes feuilles.

diagnostic(virus_feuilles_jaunes) :-
    type_atteinte(feuilles),
    signe(enroulement_jeunes_feuilles_jaunes).

% Profil symptomatique avec presence du vecteur.

diagnostic(virus_feuilles_jaunes) :-
    type_atteinte(feuilles),
    signe(enroulement_jaune_avec_mouches_blanches),
    observed(croissance_reduite).

% Profil avec reduction du developpement.

diagnostic(virus_feuilles_jaunes) :-
    type_atteinte(feuilles),
    signe(enroulement_avec_jaunissement),
    observed(croissance_reduite),
    observed(faible_production).

% 13. VIRUS DE LA TOMATE BRONZEE
% Agent : Tomato spotted wilt virus (TSWV)

% Bronzage et necrose des feuilles.

diagnostic(virus_tomate_bronzee) :-
    type_atteinte(feuilles),
    signe(bronzage_avec_necrose).

% Profil multi-organes : bronzage foliaire
% et anneaux sur les fruits.

diagnostic(virus_tomate_bronzee) :-
    type_atteinte(fruits),
    signe(bronzage_avec_anneaux_fruits).

% Profil foliaire avec presence du vecteur.

diagnostic(virus_tomate_bronzee) :-
    type_atteinte(feuilles),
    signe(bronzage_avec_thrips),
    observed(necrose_feuilles).

% Profil symptomatique des fruits.

diagnostic(virus_tomate_bronzee) :-
    type_atteinte(fruits),
    signe(anneaux_avec_maturation_irreguliere).

% 14. POURRITURE APICALE
% Type : Trouble physiologique non infectieux

% Lesion sombre et necrotique a l extremite florale.

diagnostic(pourriture_apicale) :-
    type_atteinte(fruits),
    signe(lesion_apicale_necrotique).

% Lesion apicale enfoncee.

diagnostic(pourriture_apicale) :-
    type_atteinte(fruits),
    signe(lesion_apicale_enfoncee).

% 15. CARENCE EN MAGNESIUM
% Type : Trouble nutritionnel non infectieux

% Chlorose internervaire des feuilles anciennes
% avec conservation de la couleur verte des nervures.

diagnostic(carence_magnesium) :-
    type_atteinte(feuilles),
    signe(chlorose_internervaire_ancienne).

% FIN DE LA BASE DE REGLES
