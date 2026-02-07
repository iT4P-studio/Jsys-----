$pdf_mode = 3;
$out_dir = "build";
$aux_dir = "build";
$max_repeat = 5;

$latex = "uplatex %O -kanji=utf8 -interaction=nonstopmode -file-line-error -synctex=1 %S";
$dvipdf = "dvipdfmx %O -o %D %S";
