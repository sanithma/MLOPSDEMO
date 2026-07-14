install:
	python -m pip install --upgrade pip
	python -m pip install -r requirements.txt

lint:
    python -m pylint --disable=R,C model_utils.py test_model_utils.py

test:
	python -m pytest -v --cov=model_utils text_model_utils.py

alli: lint test
