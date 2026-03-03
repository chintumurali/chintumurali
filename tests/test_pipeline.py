"""
Minimal pipeline tests for ML Big Data project (7006SCN).
Run from project root: python -m pytest tests/ -v
"""
import os
import sys

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, PROJECT_ROOT)


def test_project_structure():
    """Check required folders and key files exist."""
    assert os.path.isdir(os.path.join(PROJECT_ROOT, "notebooks")), "notebooks/ missing"
    assert os.path.isdir(os.path.join(PROJECT_ROOT, "data")), "data/ missing"
    assert os.path.isdir(os.path.join(PROJECT_ROOT, "config")), "config/ missing"
    assert os.path.isdir(os.path.join(PROJECT_ROOT, "scripts")), "scripts/ missing"
    assert os.path.isdir(os.path.join(PROJECT_ROOT, "tableau")), "tableau/ missing"
    assert os.path.isfile(os.path.join(PROJECT_ROOT, "requirements.txt")), "requirements.txt missing"
    assert os.path.isfile(os.path.join(PROJECT_ROOT, "Dockerfile")), "Dockerfile missing"


def test_config_files():
    """Check config files exist."""
    assert os.path.isfile(os.path.join(PROJECT_ROOT, "config", "spark_config.yaml"))
    assert os.path.isfile(os.path.join(PROJECT_ROOT, "config", "tableau_config.json"))
