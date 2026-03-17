all: process.pdf fixture.pdf

process.pdf:
	pandoc README.md -o process.pdf --pdf-engine=xelatex   -V mainfont="DejaVu Sans"

fixture.pdf:
	pandoc fixture.md -o fixture.pdf --pdf-engine=xelatex   -V mainfont="DejaVu Sans"

clean:
	rm process.pdf fixture.pdf
