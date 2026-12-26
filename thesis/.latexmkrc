$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
# Use the same engine for the default VS Code latexmk -pdf recipe.
$pdflatex = $xelatex;
$bibtex_use = 0;
$max_repeat = 3;
$cleanup_includes_cusdep_generated = 1;
