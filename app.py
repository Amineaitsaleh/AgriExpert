import os
import secrets
import re

from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

from flask import (
    Flask,
    render_template,
    request,
    jsonify,
    session,
    url_for
)

from pyswip import Prolog


# 1. CONFIGURATION FLASK

BASE_DIR = Path(__file__).resolve().parent

PROLOG_DIR = BASE_DIR / "prologe"

MAIN_FILE = PROLOG_DIR / "main.pl"


app = Flask(__name__)

app.config.update(
    SECRET_KEY=os.environ.get(
        "FLASK_SECRET_KEY",
        secrets.token_hex(32)
    ),
    SESSION_COOKIE_HTTPONLY=True,
    SESSION_COOKIE_SAMESITE="Lax",
    MAX_CONTENT_LENGTH=64 * 1024
)


# 2. EXECUTION PROLOG
# Toutes les operations Prolog sont executees

executor = ThreadPoolExecutor(max_workers=1)

prolog = None


def initialiser_prolog():

    global prolog

    if not MAIN_FILE.is_file():

        raise FileNotFoundError(
            f"Fichier Prolog introuvable : {MAIN_FILE}"
        )

    prolog = Prolog()

    prolog.consult(MAIN_FILE.as_posix())


executor.submit(initialiser_prolog).result()


def query_prolog(query):

    """Execute et materialise une requete Prolog."""

    generator = prolog.query(query)

    try:
        return list(generator)

    finally:
        generator.close()


# 3. CONSTANTES

ORGANES = {
    "feuilles": "Feuilles",
    "tige": "Tige",
    "racines": "Racines",
    "fruits": "Fruits",
    "general": "État général",
    "ravageurs": "Ravageurs"
}


MODES = {
    "biologique",
    "conventionnel"
}


REPONSES = {
    "oui",
    "non",
    "inconnu"
}


MAX_QUESTIONS = 5


DISEASE_IMAGES = {

    "mildiou": "Mildiou.jpg",

    "alternariose": "alternariose.jpg",

    "oidium": "oidium.jpg",

    "fusariose": "fusariose.jpg",

    "verticilliose": "verticilliose.jpg",

    "pourriture_grise": "pourriture_grise.jpg",

    "anthracnose": "anthracnose.jpg",

    "septoriose": "septoriose.jpg",

    "tache_bacterienne": "tache_bacterienne.jpg",

    "chancre_bacterien": "chancre_bacterien.jpg",

    "virus_mosaique": "ToMV.jpg",

    "virus_feuilles_jaunes": "TYLCV.jpg",

    "virus_tomate_bronzee": "TSWV.jpg",

    "pourriture_apicale": "pourriture_apicale.jpg",

    "carence_magnesium": "carence_magnesium.jpg"
}


# 4. OUTILS DE CONVERSION ET VALIDATION

def texte(value):

    if isinstance(value, bytes):
        return value.decode("utf-8")

    return str(value)


def atome(value):

    """
    Autorise uniquement les identifiants Prolog simples.
    Evite l injection de requetes Prolog.
    """

    if not isinstance(value, str):

        raise ValueError("Identifiant invalide.")

    if not re.fullmatch(r"[a-z][a-z0-9_]*", value):

        raise ValueError("Identifiant Prolog invalide.")

    return value


def liste_prolog(values):

    return "[" + ",".join(
        atome(value) for value in values
    ) + "]"


def get_json():

    data = request.get_json(silent=True)

    if not isinstance(data, dict):

        raise ValueError(
            "Le corps de la requête doit être un objet JSON."
        )

    return data


# 5. CATALOGUE DES SYMPTOMES

def charger_symptomes():

    rows = query_prolog(
        "symptom(Code, Organe, Description)"
    )

    return [

        {
            "code": texte(row["Code"]),
            "organe": texte(row["Organe"]),
            "description": texte(row["Description"])
        }

        for row in rows
    ]


SYMPTOMS = executor.submit(
    charger_symptomes
).result()


SYMPTOM_CODES = {
    item["code"] for item in SYMPTOMS
}


def valider_symptomes(symptomes):

    if not isinstance(symptomes, list):

        raise ValueError(
            "Les symptômes doivent être une liste."
        )

    if len(symptomes) > len(SYMPTOM_CODES):

        raise ValueError(
            "Nombre de symptômes invalide."
        )

    for symptome in symptomes:

        atome(symptome)

        if symptome not in SYMPTOM_CODES:

            raise ValueError(
                f"Symptôme inconnu : {symptome}"
            )

    return sorted(set(symptomes))


# 6. CATALOGUE DES MALADIES

def charger_maladies():

    rows = query_prolog(
        "disease(Code, Nom, Description)"
    )

    return [

        {
            "code": texte(row["Code"]),
            "name": texte(row["Nom"]),
            "description": texte(row["Description"])
        }

        for row in rows
    ]


DISEASES = executor.submit(
    charger_maladies
).result()


DISEASE_CODES = {
    item["code"] for item in DISEASES
}


def valider_maladie(code):

    atome(code)

    if code not in DISEASE_CODES:

        raise ValueError(
            f"Maladie inconnue : {code}"
        )

    return code


# 7. GESTION DES IMAGES

def image_maladie(code):

    filename = DISEASE_IMAGES.get(code)

    if not filename:

        return None

    path = BASE_DIR / "static" / "images" / filename

    if not path.is_file():

        return None

    return url_for(
        "static",
        filename=f"images/{filename}"
    )


def ajouter_images(results):

    for result in results:

        result["image"] = image_maladie(
            result["code"]
        )

    return results


# 8. GESTION DE LA SESSION

def etat_initial():

    return {

        "symptomes": [],

        "reponses": {},

        "mode": "conventionnel",

        "diagnostic_started": False
    }


def get_state():

    return session.get(
        "diagnostic",
        etat_initial()
    )


def save_state(state):

    session["diagnostic"] = state

    session.modified = True


# 9. RESTAURATION DE LA BASE DE FAITS

def restaurer_patient(state):

    symptomes = valider_symptomes(
        state["symptomes"]
    )

    query_prolog(
        f"set_patient(tous, {liste_prolog(symptomes)})"
    )

    for symptome, reponse in state["reponses"].items():

        if symptome not in SYMPTOM_CODES:

            raise ValueError("Symptôme inconnu.")

        if reponse not in REPONSES:

            raise ValueError("Réponse invalide.")

        query_prolog(
            f"enregistrer_reponse("
            f"{atome(symptome)},"
            f"{atome(reponse)})"
        )


def operation_patient(state, operation, *args):

    """
    Restaure la session, execute l operation
    et nettoie les faits.
    """

    try:

        restaurer_patient(state)

        return operation(*args)

    finally:

        query_prolog("effacer_patient")


def executer_patient(state, operation, *args):

    future = executor.submit(
        operation_patient,
        state,
        operation,
        *args
    )

    return future.result()


# 10. RESULTATS DU DIAGNOSTIC

def calculate_scores():

    rows = query_prolog(
        """
        resultat_diagnostic(
            Code,
            Nom,
            Description,
            Score,
            Statut,
            Niveau
        )
        """
    )

    return [

        {
            "code": texte(row["Code"]),
            "name": texte(row["Nom"]),
            "description": texte(row["Description"]),
            "score": int(row["Score"]),
            "status": texte(row["Statut"]),
            "level": texte(row["Niveau"])
        }

        for row in rows
    ]


# 11. QUESTIONS INTERACTIVES

def recuperer_questions():

    rows = query_prolog(
        """
        questions_classees(Questions),
        prendre_premiers(5, Questions, Top),
        member(
            question(Code, Texte, Score),
            Top
        )
        """
    )

    return [

        {
            "code": texte(row["Code"]),
            "text": texte(row["Texte"]),
            "score": int(row["Score"])
        }

        for row in rows
    ]


def recuperer_question_suivante():

    rows = query_prolog(
        """
        question_suivante(Code, Texte, Score)
        """
    )

    if not rows:

        return None

    row = rows[0]

    return {

        "code": texte(row["Code"]),

        "text": texte(row["Texte"]),

        "score": int(row["Score"])
    }


# 12. EXPLICATION DU DIAGNOSTIC

def recuperer_explication(code):

    code = valider_maladie(code)

    rows = query_prolog(
        f"""
        explication_condition(
            {code},
            Type,
            Code,
            Libelle,
            Poids,
            Pourcentage,
            Points,
            Etat
        )
        """
    )

    conditions = [

        {
            "type": texte(row["Type"]),
            "code": texte(row["Code"]),
            "label": texte(row["Libelle"]),
            "weight": int(row["Poids"]),
            "satisfaction": int(row["Pourcentage"]),
            "points": round(float(row["Points"]), 2),
            "state": texte(row["Etat"])
        }

        for row in rows
    ]


    rows = query_prolog(
        f"""
        explication_symptome(
            {code},
            Symptome,
            Libelle,
            Etat
        )
        """
    )

    symptomes = [

        {
            "code": texte(row["Symptome"]),
            "label": texte(row["Libelle"]),
            "state": texte(row["Etat"])
        }

        for row in rows
    ]


    rows = query_prolog(
        f"""
        meilleure_regle({code}, Corps, Score),
        detail_score(
            Corps,
            PoidsTotal,
            PointsObtenus,
            Score
        ),
        statut_regle(Corps, Statut)
        """
    )

    calcul = None

    if rows:

        row = rows[0]

        calcul = {

            "score": int(row["Score"]),

            "total_weight": int(row["PoidsTotal"]),

            "earned_points": round(
                float(row["PointsObtenus"]), 2
            ),

            "status": texte(row["Statut"])
        }


    return {

        "code": code,

        "conditions": conditions,

        "symptoms": symptomes,

        "present": [
            s for s in symptomes
            if s["state"] == "present"
        ],

        "absent": [
            s for s in symptomes
            if s["state"] == "absent"
        ],

        "unknown": [
            s for s in symptomes
            if s["state"] == "inconnu"
        ],

        "missing": [
            s for s in symptomes
            if s["state"] == "non_renseigne"
        ],

        "calculation": calcul
    }


# 13. PLAN D ACTION

def recuperer_traitement(code, mode):

    code = valider_maladie(code)

    if mode not in MODES:

        raise ValueError(
            "Mode de production invalide."
        )

    rows = query_prolog(
        f"""
        recommandation(
            {code},
            {atome(mode)},
            Categorie,
            Libelle,
            Priorite,
            Description
        )
        """
    )

    actions = [

        {
            "category": texte(row["Categorie"]),
            "label": texte(row["Libelle"]),
            "priority": int(row["Priorite"]),
            "description": texte(row["Description"])
        }

        for row in rows
    ]


    precautions = query_prolog(
        "precaution(Texte)"
    )


    return {

        "code": code,

        "mode": mode,

        "actions": actions,

        "precautions": [

            texte(row["Texte"])

            for row in precautions
        ]
    }


# 14. ETAT COMPLET DU DIAGNOSTIC

def recuperer_diagnostic():

    results = calculate_scores()

    question = recuperer_question_suivante()

    organes = query_prolog(
        "type_atteinte(Organe)"
    )

    observations = query_prolog(
        "observed(Symptome)"
    )

    signes = query_prolog(
        "signes_inferes(Signes)"
    )

    return {

        "results": results,

        "question": question,

        "organs": [

            texte(row["Organe"])

            for row in organes
        ],

        "observations": [

            texte(row["Symptome"])

            for row in observations
        ],

        "signs": [

            texte(s)

            for s in signes[0]["Signes"]

        ] if signes else []
    }


def construire_reponse(state):

    data = executer_patient(
        state,
        recuperer_diagnostic
    )

    ajouter_images(data["results"])

    nombre_reponses = len(state["reponses"])

    if nombre_reponses >= MAX_QUESTIONS:

        data["question"] = None

    data["success"] = True

    data["mode"] = state["mode"]

    data["answered_questions"] = nombre_reponses

    data["max_questions"] = MAX_QUESTIONS

    data["finished"] = data["question"] is None

    data["message"] = (

        "Diagnostic disponible."

        if data["results"]

        else "Informations insuffisantes pour le diagnostic."
    )

    return data


# 15. PAGE PRINCIPALE

@app.get("/")
@app.get("/observation")
def index():
    return render_template("index.html")


# 16. API : SYMPTOMES

@app.get("/api/symptoms")
def api_symptoms():

    groupes = {}

    for symptome in SYMPTOMS:

        organe = symptome["organe"]

        if organe not in groupes:

            groupes[organe] = {

                "code": organe,

                "label": ORGANES.get(
                    organe,
                    organe.capitalize()
                ),

                "symptoms": []
            }

        groupes[organe]["symptoms"].append(
            symptome
        )

    return jsonify({

        "success": True,

        "total": len(SYMPTOMS),

        "categories": list(groupes.values())
    })


# 17. API : MALADIES

@app.get("/api/diseases")
def api_diseases():

    maladies = [

        dict(item)

        for item in DISEASES
    ]

    ajouter_images(maladies)

    return jsonify({

        "success": True,

        "total": len(maladies),

        "diseases": maladies
    })


# 18. API : MODES DE PRODUCTION

@app.get("/api/modes")
def api_modes():

    return jsonify({

        "success": True,

        "modes": [

            {
                "code": "biologique",
                "label": "Agriculture biologique"
            },

            {
                "code": "conventionnel",
                "label": "Agriculture conventionnelle"
            }
        ]
    })


# 19. API : DIAGNOSTIC INITIAL

@app.post("/api/diagnose")
@app.post("/diagnose")
def api_diagnose():

    data = get_json()

    symptomes = valider_symptomes(
        data.get(
            "symptoms",
            data.get("symptomes", [])
        )
    )

    mode = data.get(
        "mode",
        "conventionnel"
    )

    if mode not in MODES:

        raise ValueError(
            "Mode de production invalide."
        )

    if not symptomes:

        raise ValueError(
            "Sélectionnez au moins un symptôme."
        )

    state = {

        "symptomes": symptomes,

        "reponses": {},

        "mode": mode,

        "diagnostic_started": True
    }

    response = construire_reponse(state)

    save_state(state)

    return jsonify(response)


# 20. API : REPONSE INTERACTIVE

@app.post("/api/answer")
def api_answer():

    data = get_json()

    symptome = data.get("symptom")

    reponse = data.get("answer")

    atome(symptome)

    if symptome not in SYMPTOM_CODES:

        raise ValueError(
            "Symptôme inconnu."
        )

    if reponse not in REPONSES:

        raise ValueError(
            "Réponse invalide."
        )

    state = get_state()

    if not state["diagnostic_started"]:

        raise ValueError(
            "Lancez d'abord un diagnostic."
        )

    if len(state["reponses"]) >= MAX_QUESTIONS:

        raise ValueError(
            "Nombre maximal de questions atteint."
        )

    question = executer_patient(
        state,
        recuperer_question_suivante
    )

    if not question or question["code"] != symptome:

        raise ValueError(
            "Cette question n'est plus active."
        )

    state["reponses"][symptome] = reponse

    response = construire_reponse(state)

    save_state(state)

    return jsonify(response)


# 21. API : RESULTATS ACTUALISES

@app.get("/api/results")
def api_results():

    return jsonify(
        construire_reponse(get_state())
    )


# 22. API : QUESTIONS

@app.get("/api/questions")
def api_questions():

    state = get_state()

    restant = max(
        0,
        MAX_QUESTIONS - len(state["reponses"])
    )

    questions = executer_patient(
        state,
        recuperer_questions
    )

    return jsonify({

        "success": True,

        "questions": questions[:restant],

        "remaining": restant
    })


# 23. VERIFICATION DES MALADIES CANDIDATES

def verifier_candidat(code, state):

    valider_maladie(code)

    results = executer_patient(
        state,
        calculate_scores
    )

    if code not in {
        result["code"] for result in results
    }:

        raise ValueError(
            "Cette maladie ne figure pas "
            "dans les résultats actuels."
        )


# 24. API : EXPLICATION

@app.get("/api/explanation/<code>")
def api_explanation(code):

    state = get_state()

    verifier_candidat(code, state)

    result = executer_patient(
        state,
        recuperer_explication,
        code
    )

    return jsonify({

        "success": True,

        "explanation": result
    })


# 25. API : PLAN D ACTION

@app.get("/api/treatment/<code>")
def api_treatment(code):

    state = get_state()

    verifier_candidat(code, state)

    mode = request.args.get(
        "mode",
        state["mode"]
    )

    result = executer_patient(
        state,
        recuperer_traitement,
        code,
        mode
    )

    return jsonify({

        "success": True,

        "treatment": result
    })


# 26. API : CHANGEMENT DU MODE

@app.post("/api/mode")
def api_mode():

    data = get_json()

    mode = data.get("mode")

    if mode not in MODES:

        raise ValueError(
            "Mode de production invalide."
        )

    state = get_state()

    state["mode"] = mode

    save_state(state)

    return jsonify({

        "success": True,

        "mode": mode
    })


# 27. API : REINITIALISATION

@app.post("/api/reset")
def api_reset():

    session.pop("diagnostic", None)

    return jsonify({

        "success": True,

        "message": "Diagnostic réinitialisé."
    })


# 28. GESTION DES ERREURS

@app.errorhandler(ValueError)
def handle_value_error(error):

    return jsonify({

        "success": False,

        "error": str(error)

    }), 400


@app.errorhandler(404)
def handle_not_found(error):

    return jsonify({

        "success": False,

        "error": "Ressource introuvable."

    }), 404


@app.errorhandler(500)
def handle_server_error(error):

    app.logger.error(
        "Erreur serveur : %s",
        error
    )

    return jsonify({

        "success": False,

        "error": "Erreur interne du système expert."

    }), 500


# 29. DEMARRAGE DU SERVEUR
if __name__ == "__main__":
    app.run(
        host="0.0.0.0",
        port=5000,
        debug=False,
        use_reloader=False
    )
