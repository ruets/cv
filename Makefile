# Run from the project root.
# make                -> builds every document into build/
# make cv             -> only documents/cv (same for letters)
# make watch DOC=documents/cv/resume.tex -> live reload
# make clean          -> removes temporary files (keeps the PDFs)
DOCS := $(wildcard documents/*/*.tex)
PDFS := $(addprefix build/,$(notdir $(DOCS:.tex=.pdf)))
DEPS := $(wildcard classes/* styles/*/* data/*) latexmkrc
vpath %.tex $(sort $(dir $(DOCS)))

all: $(PDFS)

build/%.pdf: %.tex $(DEPS)
	latexmk -silent $<

cv letters:
	$(MAKE) $(addprefix build/,$(notdir $(patsubst %.tex,%.pdf,$(wildcard documents/$@/*.tex))))

watch:
	latexmk -pvc $(DOC)

clean:
	latexmk -c $(DOCS) >/dev/null 2>&1 || true
	find build -type f ! -name '*.pdf' -delete

.PHONY: all clean watch cv letters
