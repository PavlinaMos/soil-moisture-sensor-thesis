# IHU Thesis - updated fast pdfLaTeX project

This is the complete drop-in replacement LaTeX project generated from the
latest `Thesis.docx`. The Word document is the source of truth: its thesis
wording, equations, numerical values, bibliography entries, and newly added
Chapter 4 material have been transferred without paraphrasing.

`main.tex` is located at the project root and the required compiler is
**pdfLaTeX**.

## Build in Overleaf

1. Upload the ZIP as a new project.
2. Select **pdfLaTeX** as the compiler.
3. Select `main.tex` as the main document.
4. Recompile normally. If the project previously used another compiler, choose
   **Recompile from scratch** once.

## Local build

```bash
latexmk -pdf main.tex
```

No BibTeX or Biber pass is required. The bibliography is stored as a static
`thebibliography` list, keeping compilation fast and preserving the current
reference text and links.

## Update the firmware flowchart

The **Firmware** section in [04-sensor-design.tex](chapters/04-sensor-design.tex)
already includes the exported PDF. To update the figure, edit the Draw.io
source, replace the PDF, and rebuild.

1. Open [firmware-flowchart.drawio](figures/firmware-flowchart.drawio) in
   Draw.io. Drag boxes to move them, double-click to edit their Greek labels,
   and save the editable file.
2. In Draw.io, choose **File → Print** and enable **Crop** in the print options.
   Choose **Microsoft Print to PDF** on Windows or **Save as PDF** in Chrome
   and save as `figures/firmware-flowchart.pdf` inside the thesis folder.
   Check that the PDF contains the complete diagram on one page.
   [Draw.io print-to-PDF guide](https://www.drawio.com/docs/manual/export/pdf-print-to/)
3. Open `main.tex` in VS Code and choose **LaTeX Workshop: Build with
   recipe → latexmk**, or run `latexmk -pdf main.tex` from the thesis folder.
   Check the figure and its reference in the rebuilt PDF.

Keep the `.drawio` source and exported figure PDF together when committing
diagram edits.

## Preserved document decisions

- Chapter 1 contains only its chapter title.
- Greek and English abstract pages are intentionally blank.
- The conclusions and abbreviations sections remain disabled.
- All pages use portrait A4 dimensions.
- Table captions are placed below their tables.
- The paired model-comparison figures remain vertically stacked on portrait
  pages at a consistent page width.
- Chapter 4 includes the latest system-design continuation and Figures 4.7-4.11.
- No editorial comments or migration notes are rendered in the thesis.

## Main files

- `metadata.tex`: institutional and student metadata.
- `chapters/`: editable thesis chapters transferred from the latest Word file.
- `frontmatter/`: title page, declaration, and blank abstracts.
- `figures/`: all figures used by the thesis.
- `bibliography/references-static.tex`: current linked bibliography.
- `ihu-thesis.cls`: formatting and fast-build configuration.
