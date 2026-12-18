SHELL := cmd.exe
PYTHON := .venv\Scripts\python.exe

.PHONY: venv freeze install test build clean

# Create a virtual environment
venv:
	python -m venv .venv

# Save installed dependencies
freeze:
	$(PYTHON) -m pip freeze > requirements.txt

# Install dependencies
install:
	$(PYTHON) -m pip install -r requirements.txt

# Install and test the project
test:
	$(PYTHON) -m pip install -e .
	$(PYTHON) -m pytest -q

# Build sdist and wheel
build:
	$(PYTHON) -m build

# Remove generated artifacts and virtual environment
clean:
	if exist build rmdir /S /Q build
	if exist dist rmdir /S /Q dist
	if exist src\math_utils.egg-info rmdir /S /Q src\math_utils.egg-info
	if exist .venv rmdir /S /Q .venv