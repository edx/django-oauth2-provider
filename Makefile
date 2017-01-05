clean:
	find . -name '*.pyc' -delete
	coverage erase
	rm -rf build

requirements:
	pip install -e .    # Install this package and, more importantly for autodoc, its dependencies
	pip install -r test_requirements.txt
	pip install -r docs/requirements.txt

test:
	tox

.PHONY: clean, quality, requirements
