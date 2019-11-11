.DEFAULT_GOAL := test

.PHONY: html_coverage, quality, requirements

html_coverage:
	coverage html && open htmlcov/index.html

requirements:
	pip install -r requirements/base.txt

test_requirements:
	pip install -r requirements/base.txt
	pip install -r requirements/test.txt

upgrade: export CUSTOM_COMPILE_COMMAND=make upgrade
upgrade: ## update the requirements/*.txt files with the latest packages satisfying requirements/*.in
	pip install -qr requirements/pip-tools.txt
	# Make sure to compile files after any other files they include!
	pip-compile --upgrade --verbose --rebuild -o requirements/pip-tools.txt requirements/pip-tools.in
	pip-compile --upgrade --verbose --rebuild -o requirements/base.txt requirements/base.in
	pip-compile --upgrade --verbose --rebuild -o requirements/test.txt requirements/test.in
	# Let tox control the Django version for tests
	sed '/^[dD]jango==/d' requirements/test.txt > requirements/test.tmp
	mv requirements/test.tmp requirements/test.txt

test:
	tox
