CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3936-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3936 demo
grafico:
	./bin/ara3936 grafico assets/grafico.svg
serve:
	./bin/ara3936 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3936 demo
	./bin/ara3936 grafico /tmp/ara3936-grafico.svg
	diff assets/grafico.svg /tmp/ara3936-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3936-bin
clean:
	rm -f bin/ara3936-bin
