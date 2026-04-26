$pdf_mode = 5;
$postscript_mode = $dvi_mode = 0;

my $thesis_font_dir = $ENV{'SCU_THESIS_FONT_DIR'};
if (!defined $thesis_font_dir || $thesis_font_dir eq '') {
    my $font_root = $ENV{'XDG_DATA_HOME'};
    if (!defined $font_root || $font_root eq '') {
        $font_root = "$ENV{'HOME'}/.local/share";
    }
    $thesis_font_dir = "$font_root/fonts/scu-thesis-windows";
}
if (-d $thesis_font_dir) {
    $ENV{'OSFONTDIR'} = defined $ENV{'OSFONTDIR'} && $ENV{'OSFONTDIR'} ne ''
        ? "$thesis_font_dir:$ENV{'OSFONTDIR'}"
        : $thesis_font_dir;
}
