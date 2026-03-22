all: pdf

pdf:
	for i in *.md; do pandoc $$i -o $$(basename $$i .md).pdf --pdf-engine=xelatex   -V mainfont="DejaVu Sans"; done

clean:
	rm *.pdf
