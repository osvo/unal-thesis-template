# Plantilla LaTeX no oficial para trabajos UNAL

Esta es una **plantilla no oficial**, comunitaria, mínima y comentada para
tesis, trabajos finales y monografías de la Universidad Nacional de Colombia.
Incluye la tipografía Ancízar, una paleta institucional básica, portada
configurable, resúmenes en español e inglés, capítulos de ejemplo y
bibliografía autor-año.

[Previsualizar el PDF de ejemplo](template-preview.pdf)

> [!IMPORTANT]
> Este proyecto no es una plantilla oficial ni está avalado por la Universidad
> Nacional de Colombia. Los requisitos pueden variar entre sedes, facultades,
> programas y niveles de formación. Verifique siempre las reglas aplicables a
> su trabajo.

## Inicio rápido

Requisitos:

- Una distribución TeX Live reciente.
- XeLaTeX.
- `latexmk` y BibTeX.

Compile con:

```bash
make
```

O directamente:

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
```

El resultado será `main.pdf`.

## Personalización

1. Edite únicamente los valores de `config.tex`.
2. Reemplace el contenido de `frontmatter/abstracts.tex`.
3. Sustituya los capítulos de ejemplo dentro de `chapters/`.
4. Añada referencias en `bibliography/references.bib`.
5. Active las listas de figuras, tablas o apéndices desde `main.tex` cuando
   sean necesarios.

## Estructura

```text
.
├── assets/                 # Logotipo utilizado en la portada
├── bibliography/           # Base BibTeX
├── chapters/               # Capítulos y apéndice de ejemplo
├── fonts/                  # Ancízar Serif y Sans + licencia OFL
├── frontmatter/            # Portada y resúmenes
├── config.tex              # Datos que debe editar la persona usuaria
├── main.tex                # Orden y estructura del documento
├── unal-thesis.sty         # Paquetes y estilo, comentados
└── Makefile                # Comandos de compilación y limpieza
```

## Paquetes utilizados

La plantilla evita dependencias específicas de una disciplina. Cada paquete
está explicado también dentro de `unal-thesis.sty`.

| Paquete | Función |
| --- | --- |
| `fontspec` | Carga las fuentes OpenType Ancízar con XeLaTeX. |
| `babel` | Configura español e inglés y sus convenciones tipográficas. |
| `geometry` | Define tamaño de papel y márgenes. |
| `graphicx` | Inserta el logotipo y figuras. |
| `xcolor` | Declara la paleta institucional. |
| `microtype` | Mejora justificación y espaciado. |
| `parskip` | Separa párrafos sin sangría inicial. |
| `setspace` | Controla el interlineado. |
| `fancyhdr` | Personaliza encabezados y pies de página. |
| `amsmath`, `amssymb` | Proporcionan notación matemática estándar. |
| `booktabs` | Mejora la composición de tablas. |
| `natbib` | Gestiona citas autor-año con BibTeX. |
| `lipsum` | Genera texto temporal; puede eliminarse al finalizar. |
| `hyperref` | Añade enlaces, marcadores y metadatos al PDF. |

## Fuentes e identidad visual

Ancízar se distribuye bajo la SIL Open Font License 1.1. Esta licencia permite
incluir las fuentes en una plantilla abierta; consulte `fonts/OFL.txt`.

Los símbolos institucionales no están cubiertos por la licencia MIT del código.
Consulte `NOTICE.md` y la
[Guía de identidad visual](https://identidad.unal.edu.co/guia-identidad-visual/).

## Licencias

- Código LaTeX y documentación: MIT, consulte `LICENSE`.
- Tipografías Ancízar: SIL OFL 1.1, consulte `fonts/OFL.txt`.
- Identidad y símbolos institucionales: pertenecen a la Universidad Nacional
  de Colombia y se rigen por sus lineamientos.

## Alcance

La plantilla deliberadamente no incluye:

- comandos científicos propios de una disciplina;
- algoritmos, glosarios o nomenclaturas;
- figuras, datos o bibliografía de una tesis particular;
- declaraciones personales, agradecimientos o contenido de investigación;
- configuración de presentaciones o material de sustentación.

Esto mantiene el proyecto pequeño y permite ampliarlo según las necesidades de
cada programa académico.
