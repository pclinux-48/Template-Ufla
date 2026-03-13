$pdf_mode = 1;
$bibtex_use = 2;
$makeindex = 'makeindex -s %S %O -o %D %S';
$clean_ext = "acn acr alg glg glo gls ist fls fdb_latexmk log aux bbl blg idx ind lof lot out toc snm nav vrb";

# Custom dependency for makeglossaries
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('abb', 'abr', 0, 'makeglossaries');
add_cus_dep('sym', 'syr', 0, 'makeglossaries');

sub makeglossaries {
    my ($base) = @_;
    if ( $silent ) {
        system "makeglossaries -q \"$base\"";
    } else {
        system "makeglossaries \"$base\"";
    };
}
