all: process.pdf fixture.pdf

process.pdf:
	pandoc process.md -o process.pdf --pdf-engine=xelatex

fixture.pdf:
	pandoc fixture.md -o fixture.pdf --pdf-engine=xelatex

clean:
	rm process.pdf fixture.md
