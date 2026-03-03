"""
Run the ML pipeline (ingestion -> processing -> feature engineering -> training -> evaluation).
Execute from project root: python scripts/run_pipeline.py
Or run notebooks in order: 1_data_ingestion, 2_data_processing, 3_eda, 4_feature_engineering,
  5_*_model_training, 6_model_evaluation, 7_model_visualization, 8_tableau_dashboard_prep.
"""
import os
import sys

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(PROJECT_ROOT)
if PROJECT_ROOT not in sys.path:
    sys.path.insert(0, PROJECT_ROOT)

def main():
    print("Project root:", PROJECT_ROOT)
    print("Notebooks (run in order):")
    nb_dir = os.path.join(PROJECT_ROOT, "notebooks")
    if os.path.isdir(nb_dir):
        for f in sorted(os.listdir(nb_dir)):
            if f.endswith(".ipynb") and not f.startswith("."):
                print("  -", f)
    print("\nRun notebooks via Jupyter/Lab or: jupyter nbconvert --execute notebooks/1_data_ingestion.ipynb (etc.)")
    return 0

if __name__ == "__main__":
    sys.exit(main())
