# Compila el documento con XeLaTeX y ejecuta automáticamente BibTeX cuando
# latexmk detecta citas o referencias pendientes.
all:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex

# Elimina archivos auxiliares sin borrar el PDF final.
clean:
	latexmk -c

# Elimina también el PDF generado.
distclean:
	latexmk -C
