# ML Big Data Project (7006SCN)

Coursework repository for the Machine Learning and Big Data module: real-world classification with PySpark, multiple ML techniques, and Tableau dashboards.

## Repository structure

```
project/
├── notebooks/
│   ├── 1_data_ingestion.ipynb
│   ├── 2_data_processing.ipynb
│   ├── 3_eda.ipynb
│   ├── 4_feature_engineering.ipynb
│   ├── 5_lr_model_training.ipynb
│   ├── 5_rf_model_training.ipynb
│   ├── 5_gbt_model_training.ipynb
│   ├── 5_dt_model_training.ipynb
│   ├── 6_model_evaluation.ipynb
│   ├── 7_model_visualization.ipynb
│   └── 8_tableau_dashboard_prep.ipynb
├── tableau/
│   ├── README_tableau.md
│   └── (dashboard1–4.twbx when exported from Tableau)
├── scripts/
│   ├── setup_environment.sh
│   ├── run_pipeline.py
│   └── performance_profiler.py
├── config/
│   ├── spark_config.yaml
│   └── tableau_config.json
├── data/
│   ├── schemas/
│   ├── samples/
│   ├── raw/
│   ├── processed/
│   ├── features/
│   ├── models/
│   ├── predictions/
│   ├── results/
│   └── tableau_export/
├── tests/
│   └── test_pipeline.py
├── .gitignore
├── environment.yml
├── Dockerfile
├── requirements.txt
└── README.md
```

## Setup

- **Conda:** `conda env create -f environment.yml` then `conda activate mlproject`
- **pip:** `python -m venv venv`, activate, then `pip install -r requirements.txt`
- **Docker:** build and run per instructions in `Dockerfile`

## Running the pipeline

1. Run notebooks in order: `1_data_ingestion` → `2_data_processing` → `3_eda` → `4_feature_engineering` → `5_*_model_training` → `6_model_evaluation` (and optionally `7_model_visualization`, `8_tableau_dashboard_prep`).
2. Or use Jupyter/Lab from project root and execute cells sequentially.
3. Tableau dashboards use CSVs under `data/tableau_export/` and `data/results/`; see `tableau/README_tableau.md` and `TABLEAU_STEP_BY_STEP_GUIDE.md`.

## Tests

From project root: `python -m pytest tests/ -v`

## Requirements

- Python 3.11+ (3.13 supported with current `requirements.txt`)
- Java (for PySpark)
- See `requirements.txt` and `environment.yml` for dependencies.
