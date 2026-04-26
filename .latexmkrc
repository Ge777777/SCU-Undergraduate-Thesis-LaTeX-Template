$pdf_mode = 5;
$postscript_mode = $dvi_mode = 0;

my $font_root = $ENV{'XDG_DATA_HOME'};
if (!defined $font_root || $font_root eq '') {
    $font_root = "$ENV{'HOME'}/.local/share";
}

my @thesis_font_dirs = ();
if (defined $ENV{'SCU_THESIS_FONT_DIR'} && $ENV{'SCU_THESIS_FONT_DIR'} ne '') {
    push @thesis_font_dirs, $ENV{'SCU_THESIS_FONT_DIR'};
} else {
    push @thesis_font_dirs, "$font_root/fonts/scu-thesis-windows";
    push @thesis_font_dirs, "$font_root/fonts/windows-compat";
}

my $thesis_font_dir = '';
foreach my $candidate (@thesis_font_dirs) {
    if (-d $candidate) {
        $thesis_font_dir = $candidate;
        last;
    }
}

if ($thesis_font_dir ne '') {
    $ENV{'OSFONTDIR'} = defined $ENV{'OSFONTDIR'} && $ENV{'OSFONTDIR'} ne ''
        ? "$thesis_font_dir:$ENV{'OSFONTDIR'}"
        : $thesis_font_dir;
}
