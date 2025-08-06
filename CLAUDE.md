# Foreign Names Classification Project - Claude Instructions

## Project Overview

This project classifies non-Hungarian names by language using LLMs and traditional methods, comparing results against human annotations. The dataset contains 1,174 names across 26 languages from the Hungarian company registry.

## Data Management

### Input Data
- Primary dataset: `input/annotated-names/names.csv` (1,174 manually annotated names)
- Managed by bead - use `bead input load annotated-names` for access
- Data is proprietary (CAT3) - handle with appropriate privacy considerations

### Key Languages in Dataset
- German: 416 names (largest category)
- English: 100 names  
- Italian: 89 names
- French: 43 names
- Russian: 37 names
- Dutch: 34 names
- Polish: 29 names
- Slovak: 26 names
- Other languages: 1-18 names each

## Development Commands

### Setup and Environment
- `make setup`: Install dependencies and set up environment
- `make install`: Install Python packages only
- `uv sync --dev`: Sync development dependencies

### Development Workflow
- `make dev-check`: Run all code quality checks (format, lint, typecheck, test)
- `make format`: Format code with black and ruff
- `make lint`: Check code style with ruff  
- `make typecheck`: Run mypy type checking
- `make test`: Run pytest tests

### Analysis Pipeline  
- `make pipeline`: Run full classification and evaluation workflow
- `make classify-all`: Run all classification methods
- `make classify-llm`: LLM-based classification only
- `make classify-other`: Traditional ML methods only
- `make evaluate`: Compare all methods against human annotations

## Code Organization

### Directory Structure
- `code/classify/`: Classification implementations
  - `llm_classifier.py`: LLM-based methods using `llm` package
  - `traditional_methods.py`: Baseline ML methods with scikit-learn
- `code/evaluate/`: Performance evaluation
  - `individual_performance.py`: Per-method metrics
  - `method_comparison.py`: Cross-method comparison
- `code/utils/`: Shared utilities and data processing functions

### Coding Standards
- Follow PEP 8 style guide with type annotations
- Use `polars` for data manipulation (preferred over pandas)
- Use `llm` package for LLM interactions
- All scripts should be callable from root directory via Makefile
- Write modular, single-responsibility functions

## LLM Integration

### Using the `llm` Package
- Primary tool for LLM-based classification
- Configure models and prompts in `code/classify/llm_classifier.py`
- Handle API rate limits and error conditions gracefully
- Log all LLM interactions for reproducibility

### Classification Approach
- Design prompts that provide context about name origin/language classification
- Consider few-shot learning with examples from training data
- Implement fallback mechanisms for API failures
- Compare multiple LLM models if feasible

## Privacy and Ethics

- Names are real personal data (CAT3 classification)
- Do not log or display actual names in output unless necessary
- Aggregate results where possible
- Respect data licensing agreement with Opten Kft

## Performance Expectations

- Runtime: ~30 minutes on standard desktop
- Memory: <8GB RAM required
- Storage: <25MB for all outputs
- LLM API calls may introduce variable timing

## Output Requirements

### Generated Files
- `temp/llm_classifications.csv`: LLM classification results
- `temp/traditional_classifications.csv`: Baseline method results  
- `output/performance_comparison.csv`: Method comparison metrics

### Evaluation Metrics
- Accuracy against human annotations
- Per-language performance (especially for major languages)
- Confusion matrices showing misclassification patterns
- Runtime and resource usage comparison

## Testing and Validation

- Unit tests for data processing utilities
- Integration tests for classification pipelines  
- Performance benchmarks against baseline methods
- Validation against holdout portion of annotated data

## Dependencies and Tools

### Core Dependencies
- `llm>=0.15.0`: LLM interactions
- `polars>=0.20.0`: Data processing  
- `scikit-learn>=1.3.0`: Traditional ML
- `pandas>=2.0.0`: Secondary data support
- `numpy>=1.24.0`: Numerical operations

### Development Tools
- `black`: Code formatting
- `ruff`: Linting and code quality
- `mypy`: Type checking
- `pytest`: Testing framework

## Research Context

This work contributes to understanding automated name classification accuracy compared to human judgment, with applications in:
- Business registry data processing
- Demographic analysis  
- Migration and ethnicity studies
- Automated data cleaning pipelines

The Hungarian company registry context provides a realistic test case for multilingual name classification in administrative data.