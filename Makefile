process.pdf:
	pandoc process.md -o process.pdf --pdf-engine=xelatex

clean:
	rm process.pdf
