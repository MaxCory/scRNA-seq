#!/bin/bash
# run_pipeline.sh
# Executes all notebooks sequentially and saves executed versions
# Run with: bash run_pipeline.sh

set -e  # stop immediately if any notebook fails

echo "Running Notebook 01..."
jupyter nbconvert --to notebook --execute notebooks/01_data_loading_and_exploration.ipynb --output notebooks/01_executed.ipynb

echo "Running Notebook 02..."
jupyter nbconvert --to notebook --execute notebooks/02_filtering_and_normalization.ipynb --output notebooks/02_executed.ipynb

echo "Running Notebook 03..."
jupyter nbconvert --to notebook --execute notebooks/03_clustering.ipynb --output notebooks/03_executed.ipynb

echo "Running Notebook 04..."
jupyter nbconvert --to notebook --execute notebooks/04_cell_type_annotation.ipynb --output notebooks/04_executed.ipynb

echo "Running Notebook 05..."
jupyter nbconvert --to notebook --execute notebooks/05_differential_expression.ipynb --output notebooks/05_executed.ipynb

echo "Pipeline complete."