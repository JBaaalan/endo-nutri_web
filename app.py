from flask import Flask, render_template, request, jsonify, abort 
import mysql.connector
from collections import Counter
from config import DB_CONFIG

app= Flask(__name__)

def get_db():
    """Open a connection with the read-only web user."""
    return mysql.connector.connect(**DB_CONFIG)

def get_stats():
    """Number of rows in the main tables (shown on the About page)."""
    conn = get_db()
    cur = conn.cursor()
    stats = {}
    for table in ["hospital", "endocrinologist", "nutritionist", "patient",
                  "prescription", "medication", "target"]:   # fixed list, never user input
        cur.execute(f"SELECT COUNT(*) FROM {table}")
        stats[table] = cur.fetchone()[0]
    conn.close()
    return stats

# Background photos (static/img/, credits on the About page): file and which part of the photo to show
BACKGROUNDS = [("hero-1.jpg", "center 70%"), ("hero-7.jpg", "center 30%"), ("hero-3.jpg", "center 35%"),
               ("hero-9.jpg", "center 55%"), ("hero-6.jpg", "center 45%"), ("hero-4.jpg", "center 30%"), ("hero-8.jpg", "center 45%"),
               ("hero-5.jpg", "center 50%"), ("hero-2.jpg", "center 50%")]

# Home page slideshow: photo + tagline shown on top of it
HOME_SLIDES = [
    ("hero-1.jpg", "center 70%", "Your health is our priority",
     "Four hospitals in Madrid, Salamanca and Barcelona."),
    ("hero-3.jpg", "center 35%", "Expert teams, by your side",
     "Endocrinologists and nutritionists working together."),
    ("hero-7.jpg", "center 30%", "We are with you, every step of the way",
     "Personalised care for diabetes, thyroid and metabolic conditions."),
    ("hero-5.jpg", "center 50%", "Your health, well organised",
     "Appointments, tests and prescriptions in one place."),
    ("hero-2.jpg", "center 50%", "Caring for you and your family",
     "Healthy habits start at home."),
]

@app.route("/")
def home():
    return render_template("index.html", slides=HOME_SLIDES)

def run_search(by, q):
    """Run the SQL search. Shared by every search route."""
    column = "h.city" if by == "city" else "pa.diagnosis"
    conn = get_db()
    cur = conn.cursor(dictionary=True)
    cur.execute(f"""
        SELECT pa.full_name AS patient, pa.diagnosis, e.full_name AS doctor,
               h.hospital_name, h.city,
               m.medication_id, COALESCE(m.name, pr.medication) AS medication,
               pr.dosage, m.pubchem_cid, m.medication_chembl_id
        FROM patient pa
        LEFT JOIN endocrinologist e ON e.endocrinologist_id = pa.endocrinologist_id
        LEFT JOIN hospital h        ON h.hospital_id = e.hospital_id
        LEFT JOIN prescription pr   ON pr.patient_id = pa.patient_id
        LEFT JOIN medication m      ON m.medication_id = pr.medication_id
        WHERE {column} LIKE %s
        ORDER BY pa.full_name
    """, (f"%{q}%",))
    rows = cur.fetchall()
    conn.close()
    return rows


def results_page(by, q):
    """Build the HTML result page (table, plus a chart for city searches)."""
    rows = run_search(by, q)
    counts = Counter()
    if by == "city":
        # Chart: patients per diagnosis in that city (each patient counted once)
        unique_patients = {(r["patient"], r["diagnosis"]) for r in rows}
        counts = Counter(diagnosis for _, diagnosis in unique_patients)
    return render_template("results.html", q=q, by=by, rows=rows, backgrounds=BACKGROUNDS,
                           chart_labels=list(counts.keys()), chart_values=list(counts.values()))


@app.route("/search")
def search():
    """Search from the form on the home page: /search?by=city&q=Madrid"""
    q = request.args.get("q", "").strip()
    by = request.args.get("by", "diagnosis")
    return results_page(by, q)


@app.route("/search/<by>/<q>")
def search_url(by, q):
    """RESTful URL: /search/city/Madrid or /search/diagnosis/Diabetes"""
    if by not in ("diagnosis", "city"):
        abort(404)
    return results_page(by, q)


@app.route("/api/search/<by>/<q>")
def api_search(by, q):
    """REST API returning JSON: /api/search/city/Madrid"""
    if by not in ("diagnosis", "city"):
        abort(404)
    rows = run_search(by, q)
    return jsonify(by=by, query=q, count=len(rows), results=rows)


def get_drug(medication_id):
    """Return one drug with its ChEMBL targets and the patients taking it (None if not found)."""
    conn = get_db()
    cur = conn.cursor(dictionary=True)
    cur.execute("SELECT * FROM medication WHERE medication_id = %s", (medication_id,))
    drug = cur.fetchone()
    if drug is None:
        conn.close()
        return None
    cur.execute("""
        SELECT t.target_chembl_id, t.target_name, t.target_type, t.organism,
               mt.action_type, mt.mechanism_of_action
        FROM medication_target mt
        JOIN target t ON t.target_chembl_id = mt.target_chembl_id
        WHERE mt.medication_id = %s
        ORDER BY t.target_name
    """, (medication_id,))
    drug["targets"] = cur.fetchall()
    cur.execute("""
        SELECT pa.full_name AS patient, pa.diagnosis, pr.dosage,
               e.full_name AS doctor, h.hospital_name, h.city
        FROM prescription pr
        JOIN patient pa             ON pa.patient_id = pr.patient_id
        LEFT JOIN endocrinologist e ON e.endocrinologist_id = pa.endocrinologist_id
        LEFT JOIN hospital h        ON h.hospital_id = e.hospital_id
        WHERE pr.medication_id = %s
        ORDER BY pa.full_name
    """, (medication_id,))
    drug["patients"] = cur.fetchall()
    conn.close()
    return drug


@app.route("/drug/<int:medication_id>")
def drug_page(medication_id):
    """Detail page for one drug: chemistry, ChEMBL targets and patients."""
    drug = get_drug(medication_id)
    if drug is None:
        abort(404)
    return render_template("drug.html", drug=drug)


@app.route("/api/drug/<int:medication_id>")
def api_drug(medication_id):
    """REST API: the same drug details as JSON."""
    drug = get_drug(medication_id)
    if drug is None:
        abort(404)
    return jsonify(drug)

@app.route("/doctors")
def doctors():
    conn = get_db()
    cur = conn.cursor(dictionary=True)
    cur.execute("""
        SELECT e.full_name AS name, 'Endocrinologist' AS role, e.speciality,
               h.hospital_name, h.city, COUNT(p.patient_id) AS n_patients
        FROM endocrinologist e
        JOIN hospital h     ON h.hospital_id = e.hospital_id
        LEFT JOIN patient p ON p.endocrinologist_id = e.endocrinologist_id
        GROUP BY e.endocrinologist_id, e.full_name, e.speciality, h.hospital_name, h.city
        UNION ALL
        SELECT n.full_name, 'Nutritionist', NULL,
               h.hospital_name, h.city, COUNT(p.patient_id)
        FROM nutritionist n
        JOIN hospital h     ON h.hospital_id = n.hospital_id
        LEFT JOIN patient p ON p.nutritionist_id = n.nutritionist_id
        GROUP BY n.nutritionist_id, n.full_name, h.hospital_name, h.city
        ORDER BY hospital_name, role, name
    """)
    rows = cur.fetchall()
    conn.close()
    return render_template("doctors.html", rows=rows)

@app.route("/about")
def about():
    return render_template("about.html", stats=get_stats())

if __name__=="__main__":
    app.run(debug=True)