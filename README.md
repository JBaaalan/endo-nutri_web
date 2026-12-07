# Endo-Nutri Explorer

A Flask web app to explore the **Endo-Nutri** MySQL database: hospitals, endocrinologists,
nutritionists, patients and their medications. Drug data is enriched with **PubChem** and **ChEMBL**.

> Final assignment – Databases course, MSc Life Sciences (Data Science), FHNW.
> All patient data is fictional.

## Features
- **Home page**: project description, database statistics and a search form.
- **Search** patients by **diagnosis** (e.g. `Diabetes`, `thyroid`) or by **city** (e.g. `Madrid`, `Salamanca`).
- **Results page**: results table, a bar chart (Chart.js) and links to PubChem and ChEMBL.
- **Our doctors**: every endocrinologist and nutritionist with their hospital and number of patients.
- **About / Help** page.
- **RESTful URLs**: open any result page directly, e.g. `/search/city/Madrid`, plus a JSON API.
- **REST API** returning the search results as JSON.

## Pages
| URL | Description |
|-----|-------------|
| `/` | Home: statistics + search |
| `/search?by=diagnosis&q=Diabetes` | Results page |
| `/doctors` | All doctors |
| `/about` | About / help / contact |
| `/api/search?by=city&q=Madrid` | REST API (JSON) |
| `/search/diagnosis/Diabetes` | Result page via RESTful URL |
| `/api/search/city/Madrid` | REST API (JSON) |

## REST API
Result pages can be opened directly by URL:

- `GET /search/<diagnosis|city>/<text>` → HTML result page, e.g. `/search/city/Madrid`
- `GET /api/search/<diagnosis|city>/<text>` → the same results as JSON, e.g. `/api/search/city/Salamanca`

```json
{
  "by": "city",
  "query": "Salamanca",
  "count": 2,
  "results": [ { "patient": "...", "diagnosis": "Obesity", "doctor": "...", "city": "Salamanca" } ]
}
```
Any other value than `diagnosis` or `city` returns 404.

## Installation
Requirements: Python 3, MySQL 8.

1. **Clone the repository**
   ```
   git clone https://github.com/JBaaalan/endo-nutri_web.git
   cd endo-nutri_web
   ```
2. **Restore the database.** In MySQL Workbench, open and run `database/endo-nutri_dump.sql`.
   It creates the `endo_nutri` schema with all tables and data.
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
11 tables: `hospital`, `endocrinologist`, `nutritionist`, `patient`, `medication`, `prescription`,
`target`, and the linking tables. The web app connects as `web_user`, which only has `SELECT`
permission (least privilege). `config.py` holds the password and is excluded from Git.

## Technologies
Python · Flask · MySQL · Jinja2 · Bootstrap 5 · Chart.js · PubChem PUG REST · ChEMBL API

## Author
Jaime López Balandín – FHNW · GitHub: [JBaaalan](https://github.com/JBaaalan)