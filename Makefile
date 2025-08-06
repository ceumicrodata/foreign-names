# Foreign Names Classification Project Makefile

# Setup and environment
.PHONY: setup install clean

setup: install
	@echo "Setting up project environment..."
	uv sync --dev

install:
	@echo "Installing dependencies with uv..."
	uv sync

# Data management
.PHONY: data-load data-update

data-load:
	@echo "Loading input data with bead..."
	bead input load annotated-names

data-update:
	@echo "Updating input data with bead..."
	bead input update annotated-names

# Classification tasks
.PHONY: classify-llm classify-other classify-all

classify-llm:
	@echo "Running LLM-based classification..."
	uv run python code/classify/llm_classifier.py

classify-other:
	@echo "Running alternative classification methods..."
	uv run python code/classify/traditional_methods.py

classify-all: classify-llm classify-other
	@echo "Running all classification methods..."

# Evaluation
.PHONY: evaluate evaluate-individual evaluate-comparison

evaluate-individual:
	@echo "Evaluating individual methods..."
	uv run python code/evaluate/individual_performance.py

evaluate-comparison:
	@echo "Comparing methods against human annotations..."
	uv run python code/evaluate/method_comparison.py

evaluate: evaluate-individual evaluate-comparison
	@echo "Running all evaluations..."

# Full pipeline
.PHONY: all pipeline

pipeline: data-load classify-all evaluate
	@echo "Running full analysis pipeline..."

all: pipeline
	@echo "Full project pipeline completed."

# Development and testing
.PHONY: test lint format typecheck dev-check

test:
	@echo "Running tests..."
	uv run pytest

lint:
	@echo "Running linter..."
	uv run ruff check .

format:
	@echo "Formatting code..."
	uv run black .
	uv run ruff format .

typecheck:
	@echo "Type checking..."
	uv run mypy .

dev-check: format lint typecheck test
	@echo "Running all development checks..."

# Cleanup
clean:
	@echo "Cleaning temporary files..."
	rm -rf temp/*
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -name "*.pyc" -delete