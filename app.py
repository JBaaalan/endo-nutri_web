from flask import Flask, render_template, request, jsonify, abort 
import mysql.connector
from collections import Counter
from config import DB_CONFIG

app= Flask(__name__)

def get_db():
    """Open a connection with the read-only web user."""
    return mysql.connector.connect(**DB_CONFIG)

@app.route("/")
def home():
    conn = get_db()
    cur = conn.cursor()
    stats = {}
    for table in ["hospital", "endocrinologist", "nutritionist", "patient", "medication", "target"]:
        cur.execute(f"SELECT COUNT(*) FROM {table}")
        stats[table] = cur.fetchone()[0]
    conn.close()
    return render_template("index.html", stats=stats) 

def run_search(by, q):
    """Run the SQL search. Shared by every search route."""
    column = "h.city" if by == "city" else "pa.diagnosis"
    conn = get_db()
    cur = conn.cursor(dictionary=True)
    cur.execute(f"""
        SELECT pa.full_name AS patient, pa.diagnosis, e.full_name AS doctor,
               h.hospital_name, h.city,
               m.name AS medication, pr.dosage, m.pubchem_cid, m.medication_chembl_id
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
    """Build the HTML result page (table + chart)."""
    rows = run_search(by, q)
    # Chart: searching a diagnosis -> patients per city; searching a city -> patients per diagnosis
    group = "diagnosis" if by == "city" else "city"
    unique_patients = {(r["patient"], r[group]) for r in rows}   # each patient counted once
    counts = Counter(value for _, value in unique_patients)
    chart_title = "Patients per diagnosis" if by == "city" else "Patients per city"
    return render_template("results.html", q=q, by=by, rows=rows, chart_title=chart_title,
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
    return render_template("about.html")

if __name__=="__main__":
    app.run(debug=True)