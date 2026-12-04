# Force XeLaTeX for Korean font support
# Override pdflatex to use xelatex instead
$pdflatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
