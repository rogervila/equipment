.PHONY: prepare build test

prepare:
	rm -rf ./dist
	rm -rf ./equipment.egg-info
	rm -rf ./project/equipment
	mkdir -p ./project/equipment
	cp -r ./equipment/* ./project/equipment/

build:
	uv build

test:
	uv run --locked coverage run -m unittest discover -s tests
