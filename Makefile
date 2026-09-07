PAPER_CONTAINER ?= shanshan_latex
MAIN ?= main.tex

.PHONY: pdf clean shell

pdf:
	docker exec $(PAPER_CONTAINER) latexmk -pdf -interaction=nonstopmode -halt-on-error $(MAIN)

clean:
	docker exec $(PAPER_CONTAINER) latexmk -C

shell:
	docker exec -it $(PAPER_CONTAINER) bash
