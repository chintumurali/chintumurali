#!/usr/bin/env bash
# Setup environment for ML Big Data project (7006SCN)
# Run from project root: bash scripts/setup_environment.sh

set -e
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

echo "Project root: $PROJECT_ROOT"

# Option 1: Conda (if environment.yml exists)
if [ -f "environment.yml" ]; then
    echo "Creating conda env from environment.yml..."
    conda env create -f environment.yml 2>/dev/null || conda env update -f environment.yml --prune
    echo "Activate with: conda activate mlproject"
fi

# Option 2: venv + pip
if [ -f "requirements.txt" ]; then
    if [ ! -d "venv" ]; then
        echo "Creating venv and installing from requirements.txt..."
        python3 -m venv venv
    fi
    source venv/bin/activate 2>/dev/null || true
    pip install -r requirements.txt
fi

echo "Done. Use: conda activate mlproject  OR  source venv/bin/activate"
