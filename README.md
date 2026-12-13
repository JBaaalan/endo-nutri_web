# Endo-Nutri Explorer

A Flask web app to explore the **Endo-Nutri** MySQL database: hospitals, endocrinologists,
nutritionists, patients and their medications. Drug data is enriched with **PubChem** and **ChEMBL**.

> Final assignment – Databases course, MSc Life Sciences (Data Science), FHNW.
> All patient data is fictional.

## Features
- **Home page**: full-screen photo slideshow with taglines, and a search form.
- **Search** patients by **diagnosis** (e.g. `Diabetes`, `thyroid`) or by **city** (e.g. `Madrid`, `Barcelona`).
- **Results page**:
  - A photo banner that changes on every search.
  - A results table with a **live filter** (accent-insensitive) and **sortable columns** (click a header).
  - For city searches, a bar chart of patients per diagnosis (Chart.js).
  - Links to PubChem and ChEMBL.
- **Drug detail page**:
  - The chemical structure image from PubChem.
  - Formula, molecular weight and InChIKey.
  - Molecular targets with their mechanism of action (ChEMBL).
  - All the patients who take the drug.
- **Our doctors**: every endocrinologist and nutritionist with their hospital and number of patients (filter + sort).
- **About / Help**:
  - Purpose, data sources and how to search.
  - **Database statistics** (live counts).
  - Contact and photo credits.
- **RESTful URLs and a JSON API** for searches and drugs.
- Same layout on every page (`base.html`: navbar with logo + footer), custom CSS in the logo colours.

## Pages
| URL | Description |
|-----|-------------|
| `/` | Home: photo slideshow + search |
| `/search?by=diagnosis&q=Diabetes` | Results page (from the search form) |
| `/search/<diagnosis\|city>/<text>` | Results page via RESTful URL, e.g. `/search/city/Madrid` |
| `/drug/<id>` | Drug detail page, e.g. `/drug/2` (Metformin) |
| `/doctors` | All doctors |
| `/about` | About / help / statistics / contact |
| `/api/search/<diagnosis\|city>/<text>` | Search results as JSON |
| `/api/drug/<id>` | Drug data, targets and patients as JSON |

## REST API
- `GET /search/<diagnosis|city>/<text>` → HTML result page, e.g. `/search/city/Madrid`
- `GET /api/search/<diagnosis|city>/<text>` → the same results as JSON, e.g. `/api/search/city/Salamanca`

```json
{
  "by": "city",
  "query": "Salamanca",
  "count": 26,
  "results": [
    { "patient": "Adrián Martínez", "diagnosis": "Hypertension", "doctor": "Elena Sánchez",
      "hospital_name": "Hospital Universitario de Salamanca", "city": "Salamanca",
      "medication": "Enalapril", "dosage": "10 mg once daily", "...": "..." }
  ]
}
```

- `GET /api/drug/<id>` → one drug with its targets and patients, e.g. `/api/drug/2`

```json
{
  "medication_id": 2,
  "name": "Metformin",
  "pubchem_cid": 4091,
  "medication_chembl_id": "CHEMBL1431",
  "molecular_formula": "C4H11N5",
  "molecular_weight": "129.16",
  "inchikey": "XZWYZXLIPXDOLR-UHFFFAOYSA-N",
  "targets": [ { "target_chembl_id": "CHEMBL3391681", "action_type": "INHIBITOR", "...": "..." } ],
  "patients": [ { "patient": "Aina Martínez", "diagnosis": "Type 2 Diabetes", "...": "..." } ]
}
```

Any search type other than `diagnosis` or `city`, or a drug id that does not exist, returns **404**.

## Installation
Requirements: Python 3, MySQL 8.

1. **Clone the repository**
   ```
   git clone https://github.com/JBaaalan/endo-nutri_web.git
   cd endo-nutri_web
   ```
2. **Restore the database.** In MySQL Workbench, open and run `database/endo-nutri_dump.sql`.
   It creates the `endo_nutri` schema with all tables and data. You can also use Server → Data Import.
3. **Create the read-only user.** Open `database/web_user.sql`, replace `CHANGE_ME` with a password and run it.
4. **Configure the connection.** Copy `config.example.py` to `config.py` and put the same password in it.
5. **Install the dependencies**
   ```
   pip install flask mysql-connector-python
   ```
6. **Run the app**
   ```
   python app.py
   ```
   Open http://127.0.0.1:5000

## Database
11 tables: `hospital`, `endocrinologist`, `nutritionist`, `patient`, `appointment`, `medical_test`,
`treatment`, `prescription`, `medication`, `target` and the link table `medication_target`.

| | Rows |
|---|---|
| Hospitals (Madrid ×2, Salamanca, Barcelona) | 4 |
| Endocrinologists / nutritionists | 13 / 8 |
| Patients | 120 |
| Prescriptions | 80 |
| Drugs enriched from PubChem + ChEMBL / molecular targets | 9 / 9 |

The patients have typical endocrinology and nutrition diagnoses:
- **Diabetes:** type 1, type 2, prediabetes, gestational diabetes
- **Weight and metabolism:** obesity, metabolic syndrome, hypertension, dyslipidaemia, PCOS
- **Thyroid:** hypothyroidism, Hashimoto thyroiditis, hyperthyroidism, Graves disease
- **Bone:** osteoporosis

Every patient also has a lab test and appointments, and nutrition patients have a diet plan.

**Drugs.** Every prescribed drug is enriched with PubChem (structure, formula, weight, InChIKey) and
ChEMBL (targets and mechanism of action), and has its own detail page:

| Drug | Type | Target | Action |
|---|---|---|---|
| Metformin | small molecule | mitochondrial complex I, glycerol-3-phosphate dehydrogenase | inhibitor |
| Levothyroxine | small molecule | thyroid hormone receptor | agonist |
| Methimazole | small molecule | thyroid peroxidase | inhibitor |
| Insulin glargine, insulin detemir | protein | insulin receptor | agonist |
| Semaglutide | peptide | GLP-1 receptor | agonist |
| Atorvastatin | small molecule | HMG-CoA reductase | inhibitor |
| Enalapril | small molecule | angiotensin-converting enzyme | inhibitor |
| Alendronic acid | small molecule | farnesyl pyrophosphate synthase | inhibitor |

- `database/endo-nutri_dump.sql`: full dump (schema + all data). This is the file to restore.
- `database/add_more_data.sql` and `database/add_more_drugs.sql`: the scripts that added the extra fictional
  patients and the 6 extra drugs to the first version. They are already included in the dump:
  **do not run them after the dump.**
- `database/web_user.sql`: creates the web user.

**Security:**
- The web app connects as `web_user`, which only has `SELECT` permission (least privilege).
- `config.py` holds the password and is excluded from Git.
- All queries use parameters (`%s`). Only fixed, whitelisted column names are written into the SQL.

## Project structure
```
app.py               Flask routes and SQL queries
config.example.py    Template for config.py (database connection)
database/            Dump, extra-data scripts and web user script
templates/           Jinja2 HTML: base.html (layout) + one file per page
static/style.css     Custom styles (logo colours, photo slideshow, banner, tables)
static/js/tables.js  Live filter and sortable columns
static/img/          Background photos
static/logo*.png     Endo-Nutri logo
```

## Technologies
Python · Flask · MySQL · Jinja2 · HTML · CSS · JavaScript · Bootstrap 5 · Chart.js · PubChem PUG REST · ChEMBL API

## Photo credits
- [Unsplash](https://unsplash.com) (Unsplash License): LEDC, Jessica Rockowitz.
- [Magnific](https://www.magnific.com) (free license with attribution): senivpetro, Lifestylememory, DC Studio,
  evening_tao, Drazen Zigic, snowing.

Links to each photo are on the About page.

## Author
Jaime López Balandín – FHNW · GitHub: [JBaaalan](https://github.com/JBaaalan)
