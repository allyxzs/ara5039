CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5039-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5039 demo
grafico:
	./bin/ara5039 grafico assets/grafico.svg
serve:
	./bin/ara5039 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5039 demo
	./bin/ara5039 grafico /tmp/ara5039-grafico.svg
	diff assets/grafico.svg /tmp/ara5039-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5039-bin
clean:
	rm -f bin/ara5039-bin
