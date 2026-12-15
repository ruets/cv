# Run from the project root.
# make                -> builds every document into build/
# make cv             -> only documents/cv (same for letters)
# make watch DOC=documents/cv/resume.tex -> live reload
# make open DOC=documents/cv/resume.tex  -> builds then opens the PDF
#   DOC=documents/cv opens every CV, no DOC opens every PDF
# make clean          -> removes temporary files (keeps the PDFs)
DOCS := $(wildcard documents/*/*.tex)
PDFS := $(addprefix build/,$(notdir $(DOCS:.tex=.pdf)))
OPEN := $(if $(shell command -v xdg-open),xdg-open,open)
DEPS := $(wildcard classes/* styles/*/* data/*) latexmkrc
vpath %.tex $(sort $(dir $(DOCS)))

all: $(PDFS)

build/%.pdf: %.tex $(DEPS)
	latexmk -silent $<

cv letters:
	$(MAKE) $(addprefix build/,$(notdir $(patsubst %.tex,%.pdf,$(wildcard documents/$@/*.tex))))

watch:
	latexmk -pvc $(DOC)

OPENTEX  := $(if $(filter %.tex,$(DOC)),$(DOC),$(if $(DOC),$(wildcard $(DOC:/=)/*.tex),$(DOCS)))
OPENPDFS := $(addprefix build/,$(notdir $(OPENTEX:.tex=.pdf)))
open: $(OPENPDFS)
	for f in $^; do $(OPEN) "$$f"; done

clean:
	latexmk -c $(DOCS) >/dev/null 2>&1 || true
	find build -type f ! -name '*.pdf' -delete

.PHONY: all clean watch open cv letters
