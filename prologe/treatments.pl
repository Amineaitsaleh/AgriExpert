:- encoding(utf8).
:- use_module(library(lists)).

% 1. MODES DE PRODUCTION

mode_production(biologique, 'Agriculture biologique').

mode_production(conventionnel, 'Agriculture conventionnelle').

% 2. CATEGORIES DES ACTIONS

categorie_action(confirmation, 'Confirmation du diagnostic').

categorie_action(assainissement, 'Assainissement').

categorie_action(lutte_culturale, 'Lutte culturale').

categorie_action(lutte_biologique, 'Lutte biologique').

categorie_action(lutte_chimique, 'Lutte chimique').

categorie_action(lutte_vecteurs, 'Gestion des vecteurs').

categorie_action(nutrition, 'Gestion nutritionnelle').

categorie_action(prevention, 'Prévention').

% 3. MILDIOU

action(mildiou, commun, confirmation, 1,
    'Faire confirmer le diagnostic en cas de doute.').

action(mildiou, commun, assainissement, 2,
    'Retirer les parties fortement infectées en évitant la dispersion des agents pathogènes.').

action(mildiou, commun, lutte_culturale, 2,
    'Éviter de mouiller le feuillage pendant l irrigation.').

action(mildiou, commun, lutte_culturale, 3,
    'Améliorer l aération et réduire la durée d humidité du feuillage.').

action(mildiou, biologique, lutte_biologique, 3,
    'Envisager un produit de protection autorisé en agriculture biologique contre le mildiou.').

action(mildiou, conventionnel, lutte_chimique, 3,
    'Envisager un produit homologué contre le mildiou et respecter les recommandations de gestion des résistances.').

action(mildiou, commun, prevention, 4,
    'Surveiller régulièrement les cultures pendant les périodes humides.').

% 4. ALTERNARIOSE

action(alternariose, commun, assainissement, 2,
    'Retirer les feuilles fortement atteintes lorsque cela est réalisable.').

action(alternariose, commun, lutte_culturale, 2,
    'Éviter les éclaboussures de terre sur les feuilles.').

action(alternariose, commun, nutrition, 3,
    'Maintenir une fertilisation équilibrée et limiter le stress de la plante.').

action(alternariose, biologique, lutte_biologique, 3,
    'Envisager un produit de biocontrôle autorisé contre cette maladie.').

action(alternariose, conventionnel, lutte_chimique, 3,
    'Envisager un fongicide homologué contre l alternariose si nécessaire.').

action(alternariose, commun, prevention, 4,
    'Pratiquer une rotation culturale avec des plantes non hôtes adaptées.').

% 5. OIDIUM

action(oidium, commun, lutte_culturale, 2,
    'Améliorer la circulation de l air autour des plantes.').

action(oidium, commun, nutrition, 3,
    'Éviter les excès de fertilisation azotée.').

action(oidium, biologique, lutte_biologique, 3,
    'Envisager une formulation autorisée à base de soufre ou un autre produit compatible avec le mode biologique.').

action(oidium, conventionnel, lutte_chimique, 3,
    'Envisager un fongicide homologué contre l oïdium.').

action(oidium, commun, prevention, 4,
    'Surveiller régulièrement les premières apparitions de poudre blanche.').

% 6. FUSARIOSE

action(fusariose, commun, confirmation, 1,
    'Faire confirmer la maladie vasculaire afin de la distinguer de la verticilliose.').

action(fusariose, commun, assainissement, 2,
    'Retirer les plantes fortement atteintes et limiter le déplacement de terre contaminée.').

action(fusariose, commun, lutte_culturale, 2,
    'Nettoyer les outils et le matériel ayant été en contact avec les plantes atteintes.').

action(fusariose, biologique, lutte_biologique, 3,
    'Envisager des agents de biocontrôle du sol autorisés, principalement dans une stratégie préventive.').

action(fusariose, conventionnel, lutte_culturale, 3,
    'Privilégier la gestion du sol et les plants résistants. Aucun traitement curatif fiable ne doit être supposé pour une plante déjà infectée.').

action(fusariose, commun, prevention, 4,
    'Utiliser des variétés ou porte-greffes résistants aux races locales du pathogène.').

% 7. VERTICILLIOSE

action(verticilliose, commun, confirmation, 1,
    'Faire confirmer le diagnostic par une analyse phytosanitaire.').

action(verticilliose, commun, assainissement, 2,
    'Retirer les plantes fortement atteintes et limiter la dispersion du sol contaminé.').

action(verticilliose, commun, lutte_culturale, 2,
    'Adapter la rotation culturale aux plantes hôtes du pathogène.').

action(verticilliose, biologique, lutte_culturale, 3,
    'Envisager la solarisation du sol lorsque les conditions climatiques et culturales le permettent.').

action(verticilliose, conventionnel, lutte_culturale, 3,
    'Mettre en place une stratégie de gestion du sol. Il n existe pas de traitement curatif fiable des plantes infectées.').

action(verticilliose, commun, prevention, 4,
    'Privilégier les variétés et porte-greffes résistants disponibles.').

% 8. POURRITURE GRISE

action(pourriture_grise, commun, assainissement, 2,
    'Retirer les tissus infectés et les débris végétaux contaminés.').

action(pourriture_grise, commun, lutte_culturale, 2,
    'Réduire la condensation et améliorer la ventilation.').

action(pourriture_grise, commun, lutte_culturale, 3,
    'Limiter les blessures lors de la taille et des manipulations.').

action(pourriture_grise, biologique, lutte_biologique, 3,
    'Envisager un agent de biocontrôle autorisé contre Botrytis cinerea.').

action(pourriture_grise, conventionnel, lutte_chimique, 3,
    'Envisager un fongicide homologué contre Botrytis et gérer les risques de résistance.').

action(pourriture_grise, commun, prevention, 4,
    'Éviter les plantations trop denses et les périodes prolongées de forte humidité.').

% 9. ANTHRACNOSE

action(anthracnose, commun, assainissement, 2,
    'Retirer les fruits atteints et les débris contaminés.').

action(anthracnose, commun, lutte_culturale, 2,
    'Récolter les fruits mûrs sans retard excessif.').

action(anthracnose, commun, lutte_culturale, 3,
    'Limiter les éclaboussures et le contact des fruits avec le sol.').

action(anthracnose, biologique, lutte_biologique, 3,
    'Envisager une protection préventive autorisée en agriculture biologique.').

action(anthracnose, conventionnel, lutte_chimique, 3,
    'Envisager un fongicide homologué contre l anthracnose lorsque cela est justifié.').

action(anthracnose, commun, prevention, 4,
    'Mettre en place une rotation culturale et gérer les résidus infectés.').

% 10. SEPTORIOSE

action(septoriose, commun, assainissement, 2,
    'Retirer les feuilles fortement infectées sans disperser les spores.').

action(septoriose, commun, lutte_culturale, 2,
    'Privilégier une irrigation localisée au niveau du sol.').

action(septoriose, commun, lutte_culturale, 3,
    'Utiliser un paillage adapté pour limiter les éclaboussures.').

action(septoriose, biologique, lutte_biologique, 3,
    'Envisager une protection autorisée contre la septoriose en production biologique.').

action(septoriose, conventionnel, lutte_chimique, 3,
    'Envisager un fongicide homologué contre la septoriose.').

action(septoriose, commun, prevention, 4,
    'Éliminer les résidus contaminés et gérer les plantes hôtes adventices.').

% 11. TACHE BACTERIENNE

action(tache_bacterienne, commun, confirmation, 1,
    'Faire confirmer l origine bactérienne des lésions en cas de doute.').

action(tache_bacterienne, commun, lutte_culturale, 2,
    'Éviter de manipuler les plantes lorsque le feuillage est humide.').

action(tache_bacterienne, commun, assainissement, 2,
    'Nettoyer le matériel et gérer les tissus infectés.').

action(tache_bacterienne, biologique, lutte_biologique, 3,
    'Envisager une protection bactéricide autorisée en production biologique. Elle ne guérit pas les tissus déjà infectés.').

action(tache_bacterienne, conventionnel, lutte_chimique, 3,
    'Envisager un produit bactéricide homologué si nécessaire, en tenant compte des résistances possibles.').

action(tache_bacterienne, commun, prevention, 4,
    'Utiliser des semences et plants présentant des garanties sanitaires.').

% 12. CHANCRE BACTERIEN

action(chancre_bacterien, commun, confirmation, 1,
    'Faire confirmer rapidement le diagnostic par un spécialiste phytosanitaire.').

action(chancre_bacterien, commun, assainissement, 1,
    'Isoler les plantes suspectes et éviter leur manipulation inutile.').

action(chancre_bacterien, commun, assainissement, 2,
    'Nettoyer et désinfecter le matériel selon un protocole adapté.').

action(chancre_bacterien, commun, lutte_culturale, 2,
    'Éviter les opérations susceptibles de transmettre la bactérie entre les plantes.').

action(chancre_bacterien, commun, lutte_culturale, 3,
    'Ne pas supposer qu un traitement chimique ou biologique peut guérir une infection vasculaire installée.').

action(chancre_bacterien, commun, prevention, 4,
    'Utiliser des plants sains et respecter les recommandations phytosanitaires locales.').

% 13. ToMV

action(virus_mosaique, commun, confirmation, 1,
    'Faire confirmer l infection virale, notamment pour la distinguer des autres virus de mosaïque.').

action(virus_mosaique, commun, assainissement, 2,
    'Isoler les plantes suspectes et gérer les plantes infectées après confirmation.').

action(virus_mosaique, commun, lutte_culturale, 2,
    'Limiter la transmission mécanique par les mains, les outils et le matériel.').

action(virus_mosaique, commun, lutte_culturale, 3,
    'Aucun traitement curatif ne permet d éliminer le virus dans une plante infectée.').

action(virus_mosaique, commun, prevention, 4,
    'Utiliser des semences saines et des variétés résistantes adaptées.').

% 14. TYLCV

action(virus_feuilles_jaunes, commun, confirmation, 1,
    'Faire confirmer l infection par le TYLCV.').

action(virus_feuilles_jaunes, commun, assainissement, 2,
    'Gérer les plantes infectées afin de limiter les sources de contamination.').

action(virus_feuilles_jaunes, commun, lutte_vecteurs, 2,
    'Surveiller les populations de mouches blanches, notamment Bemisia tabaci.').

action(virus_feuilles_jaunes, biologique, lutte_vecteurs, 3,
    'Privilégier les filets anti-insectes et les auxiliaires biologiques adaptés aux mouches blanches.').

action(virus_feuilles_jaunes, conventionnel, lutte_vecteurs, 3,
    'Envisager un insecticide homologué contre le vecteur dans une stratégie de lutte intégrée.').

action(virus_feuilles_jaunes, commun, lutte_culturale, 3,
    'La lutte contre les vecteurs ne guérit pas les plantes déjà infectées.').

action(virus_feuilles_jaunes, commun, prevention, 4,
    'Utiliser des plants sains et des variétés résistantes adaptées.').

% 15. TSWV

action(virus_tomate_bronzee, commun, confirmation, 1,
    'Faire confirmer l infection par le TSWV.').

action(virus_tomate_bronzee, commun, assainissement, 2,
    'Gérer les plantes infectées et les sources végétales de contamination.').

action(virus_tomate_bronzee, commun, lutte_vecteurs, 2,
    'Surveiller les populations de thrips vecteurs.').

action(virus_tomate_bronzee, biologique, lutte_vecteurs, 3,
    'Envisager des auxiliaires biologiques adaptés à la lutte contre les thrips.').

action(virus_tomate_bronzee, conventionnel, lutte_vecteurs, 3,
    'Envisager un insecticide homologué contre les thrips dans une stratégie intégrée.').

action(virus_tomate_bronzee, commun, lutte_culturale, 3,
    'Aucun traitement curatif ne permet de guérir une plante infectée par le virus.').

action(virus_tomate_bronzee, commun, prevention, 4,
    'Utiliser des plants sains et des variétés résistantes lorsque disponibles.').

% 16. POURRITURE APICALE
% Trouble physiologique non infectieux

action(pourriture_apicale, commun, confirmation, 1,
    'Vérifier les conditions hydriques, racinaires et nutritionnelles de la culture.').

action(pourriture_apicale, commun, lutte_culturale, 2,
    'Maintenir une irrigation régulière et éviter les variations importantes de disponibilité en eau.').

action(pourriture_apicale, commun, nutrition, 2,
    'Évaluer la disponibilité du calcium et les facteurs limitant son transport vers les fruits.').

action(pourriture_apicale, commun, nutrition, 3,
    'Corriger la fertilisation uniquement selon les besoins établis par les analyses.').

action(pourriture_apicale, commun, assainissement, 3,
    'Retirer les fruits fortement endommagés si nécessaire. Les lésions existantes ne guérissent pas.').

action(pourriture_apicale, commun, prevention, 4,
    'Limiter le stress racinaire et les excès de salinité.').

% 17. CARENCE EN MAGNESIUM
% Trouble nutritionnel non infectieux

action(carence_magnesium, commun, confirmation, 1,
    'Confirmer la carence par une analyse du sol ou des tissus végétaux.').

action(carence_magnesium, commun, nutrition, 2,
    'Vérifier le pH du sol et les équilibres entre magnésium, potassium et calcium.').

action(carence_magnesium, biologique, nutrition, 3,
    'Utiliser une source de magnésium autorisée en agriculture biologique si la carence est confirmée.').

action(carence_magnesium, conventionnel, nutrition, 3,
    'Apporter un fertilisant magnésien adapté selon les résultats des analyses.').

action(carence_magnesium, commun, prevention, 4,
    'Maintenir un programme de fertilisation équilibré.').

% 18. SELECTION DES ACTIONS SELON LE MODE

action_adaptee(
    Maladie,
    Mode,
    Categorie,
    Priorite,
    Description
) :-

    mode_production(Mode, _),

    action(
        Maladie,
        ModeAction,
        Categorie,
        Priorite,
        Description
    ),

    (
        ModeAction == commun
        ;
        ModeAction == Mode
    ).

% 19. GENERATION DU PLAN D ACTION
% Les actions sont triees par priorite.

plan_action(Maladie, Mode, Plan) :-

    disease(Maladie, _, _),

    mode_production(Mode, _),

    findall(
        Priorite-mesure(
            Categorie,
            Priorite,
            Description
        ),
        action_adaptee(
            Maladie,
            Mode,
            Categorie,
            Priorite,
            Description
        ),
        Actions
    ),

    keysort(Actions, ActionsTriees),

    extraire_mesures(ActionsTriees, Plan).

extraire_mesures([], []).

extraire_mesures(
    [_-Mesure | Suite],
    [Mesure | Plan]
) :-

    extraire_mesures(Suite, Plan).

% 20. PLAN ADAPTE AU STATUT DU DIAGNOSTIC
% Si le diagnostic est partiel, on limite les conseils

categorie_prudente(confirmation).

categorie_prudente(lutte_culturale).

categorie_prudente(prevention).

plan_action_diagnostic(Maladie, Mode, Plan) :-

    statut_diagnostic(Maladie, Statut),

    plan_action(Maladie, Mode, PlanComplet),

    (
        Statut == complet ->

            Plan = [
                mesure(
                    confirmation,
                    1,
                    'Faire valider le diagnostic avant toute intervention phytosanitaire spécifique.'
                ) | PlanComplet
            ]

        ;

            include(
                mesure_prudente,
                PlanComplet,
                PlanPrudent
            ),

            Plan = [
                mesure(
                    confirmation,
                    1,
                    'Diagnostic partiel : compléter les observations avant de choisir un traitement.'
                ) | PlanPrudent
            ]
    ).

mesure_prudente(mesure(Categorie, _, _)) :-

    categorie_prudente(Categorie).

% 21. INTERFACE POUR PYTHON / FLASK

recommandation(
    Maladie,
    Mode,
    Categorie,
    LibelleCategorie,
    Priorite,
    Description
) :-

    plan_action_diagnostic(Maladie, Mode, Plan),

    member(
        mesure(
            Categorie,
            Priorite,
            Description
        ),
        Plan
    ),

    categorie_action(
        Categorie,
        LibelleCategorie
    ).

% 22. PRECAUTIONS GENERALES

precaution(
    'Le diagnostic du système expert constitue une hypothèse et non une confirmation de laboratoire.'
).

precaution(
    'Utiliser uniquement des produits homologués localement pour la tomate et pour l usage concerné.'
).

precaution(
    'Respecter les instructions de l étiquette, les équipements de protection et les délais réglementaires.'
).

precaution(
    'En agriculture biologique, vérifier également la conformité du produit au référentiel de certification applicable.'
).

precaution(
    'Ne pas appliquer de traitement spécifique sur la seule base du score de correspondance.'
).

% 23. AFFICHAGE DANS SWI-PROLOG

afficher_plan_action(Maladie, Mode) :-

    disease(Maladie, Nom, _),

    mode_production(Mode, NomMode),

    plan_action_diagnostic(Maladie, Mode, Plan),

    nl,

    writeln('========================================'),

    format('PLAN D ACTION : ~w~n', [Nom]),

    format('Mode : ~w~n', [NomMode]),

    writeln('========================================'),

    maplist(afficher_mesure, Plan),

    nl,

    writeln('PRECAUTIONS :'),

    forall(
        precaution(Texte),
        format('- ~w~n', [Texte])
    ).

afficher_mesure(
    mesure(Categorie, Priorite, Description)
) :-

    categorie_action(Categorie, Libelle),

    nl,

    format(
        '[Priorité ~w] ~w~n',
        [Priorite, Libelle]
    ),

    format('- ~w~n', [Description]).

% FIN DU FICHIER
