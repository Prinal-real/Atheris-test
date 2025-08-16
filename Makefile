.PHONY: build test run fuzz clean

build:
	docker build -t forensic-atheris:latest .

test:
	docker run --rm -v $(PWD)/evidence:/evidence:ro -v $(PWD)/output:/output forensic-atheris:latest pytest -q

run:
	docker run --rm -v $(PWD)/evidence:/evidence:ro -v $(PWD)/output:/output forensic-atheris:latest \
	  run --input /evidence/case.E01 --out /output

fuzz:
	docker run --rm forensic-atheris:latest python -m atheris fuzz/fuzz_signature_parser.py -atheris_runs=50000

clean:
	rm -rf output/* dist build .pytest_cache .ruff_cache
