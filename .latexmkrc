# latexmk configuration: pdfLaTeX, auxiliary files go to build/
$pdf_mode = 1;
$aux_dir  = 'build';
$out_dir  = '.';
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
@default_files = ('Sens1_Formelsammlung.tex');
