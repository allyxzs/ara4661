CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4661-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4661 demo
grafico:
	./bin/ara4661 grafico assets/grafico.svg
serve:
	./bin/ara4661 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4661 demo
	./bin/ara4661 grafico /tmp/ara4661-grafico.svg
	diff assets/grafico.svg /tmp/ara4661-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4661-bin
clean:
	rm -f bin/ara4661-bin
