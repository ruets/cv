# Run from the project root: every path in the project is relative to it.
$pdf_mode = 5;                                   # XeLaTeX
set_tex_cmds('-interaction=nonstopmode -halt-on-error -file-line-error %O %S');
ensure_path('TEXINPUTS', './classes//');        # cv.cls, coverletter.cls, cvcommon.sty
$out_dir = 'build';

# Live reload: latexmk -pvc documents/<type>/<file>.tex  (or: make watch DOC=...)
# The PDF opens and is rebuilt on every save (classes, styles and data included).
# Viewer: uncomment the line matching your system.
# $pdf_previewer = 'open -a Skim %S';           # macOS (Skim reloads automatically)
# $pdf_previewer = 'start SumatraPDF %O %S';    # Windows
# $pdf_previewer = 'zathura %O %S';             # Linux (or evince, okular)
