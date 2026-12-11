# The Skool - SQL Analysis with DuckDB

## Project Overview

This project analyzes the results of the 2025 YH (Higher Vocational Education) application round using SQL, DuckDB and Python.

The goal was to explore application outcomes, identify patterns across educational areas, and support The Skool with data-driven insights.

---

## Technologies

- Python
- DuckDB
- SQL
- Pandas
- Jupyter Notebook
- Git & GitHub

---

## Dataset

The analysis is based on the 2025 application results published by MYH.

Main sources used:

- Tabell 3
- Tabell 4 (Bonus task)

Data was imported from Excel using DuckDB's `read_xlsx()` function and analyzed using SQL queries

---

## Project Structure

```text
.
├── data/
│   └── resultat-ansokningsomgang-2025.xlsx
├── notebooks/
├── sql/
├── README.md
├── requirements.txt
├── .gitignore
└── sql_myh.pdf
```

Most of the work was performed in Jupyter Notebooks, organised by task (01, 02 and 03).

The SQL folder contains the final queries used throughout the project. Task 1 follows the naming convention `01a.sql`, `01b.sql`, etc., while Task 2 is named after the SQL technique used.

---

## Task 1 - Basic EDA

The following analyses were performed:

- Applications per education area
- Approved applications per education area
- Rejected applications per education area
- Approved and rejected programmes within Data/IT
- Top 5 counties by approved applications
- Distance vs campus-based education
- AI-related programmes

### Example

Example result for:

**Approved applications by provider and programme within Data/IT**

In duckdb ui and jupyter notebook

![Task 1 Results](images/task1_results.png)
![Task 1 Results](images/task1_resultsduckdb.png)
![Task 1 Results](images/task1_resultsduckdbUI.png)

---

## Task 2 - Data-Driven Decisions

Three additional business questions were designed and answered using more advanced SQL techniques.

### Window Function

**Question:** Which education providers have the highest number of approved applications within each education area?

Technique used:

- `ROW_NUMBER()`
- `PARTITION BY`

![Window Function](images/window_function.png)

### Set Operation

**Question:** Which programme names appear in both approved and rejected applications?

Technique used:

- `INTERSECT`

![Set Operation](images/set_operation.png)

### Regex Function

**Question:** Which programmes contain keywords related to emerging technology areas such as AI, Data, Machine Learning, Analytics, Cloud or Cybersecurity?

Technique used:

- `regexp_matches()`

![Regex Function](images/regex_function.png)

---

## Bonus Task

Tabell 3 and Tabell 4 were combined using `Diarienummer` to enrich the dataset with municipality information.

The analysis focused on:

- Whether applications receive the same decision across all municipalities
- How many applications involve multiple municipalities.
- Which education provider operates in the highest number of municipalities


---

## Key Findings

- Educational demand varies considerably across education areas
- Several programmes appear in both approved and rejected applications
- Technology-related programmes are strongly represented
- Some providers have a significantly larger geographical presence than others
- Combining Tabell 3 and Tabell 4 provides a more complete view of multi-municipality applications

---

## Notes

While writing this README I realized that I unintentionally mixed English and Swedish throughout the project. Apparently "Swinglish" became the project's unofficial language

Fortunately, I managed not to mix Spanish in there as well