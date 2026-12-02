# Slip-dependent coupling plot
# Input file: data.txt
# Column 11: Our Method / eV
# Column 12: Extracted Paper Values / eV

set terminal pngcairo size 1400,1040 enhanced font 'Sans,16'
set output 'slip_coupling.png'

set encoding utf8
set datafile separator whitespace
set datafile missing '?'

# Fixed margins leave room for tick labels plus axis labels
set lmargin at screen 0.15
set rmargin at screen 0.96
set bmargin at screen 0.15
set tmargin at screen 0.96

set xlabel 'slip / Å' font ',24' offset 0,-1.5
set ylabel 'Coupling / eV' font ',24' offset -3,0
set xrange [0:8]
set yrange [-0.025:0.13]
set xtics 0,2,8
set ytics 0.00,0.05,0.10
set format y '%.2f'

unset key
set border lw 1.8
set tics scale 0.9
set tics font ',24'
set xtics offset 0,-0.5
set ytics offset -0.5,0
set grid noxtics noytics

# Origin line at y = 0 (spans the full x-range)
set arrow 1 from graph 0, first 0 to graph 1, first 0 \
    nohead linecolor rgb '#000000' linewidth 1.8 dashtype 2 back

# The first extracted-paper value is missing in data.txt and is omitted.
# Smooth lines are drawn first, then markers on the raw data points.
plot 'hexatriene_data.txt' using 1:12 smooth csplines with lines \
         linecolor rgb '#e41a1c' linewidth 2.4 notitle, \
     'hexatriene_data.txt' using 1:12 with points \
         linecolor rgb '#e41a1c' pointtype 5 pointsize 2.8125 notitle, \
     'hexatriene_data.txt' using 1:11 smooth csplines with lines \
         linecolor rgb '#0000ff' linewidth 2.4 notitle, \
     'hexatriene_data.txt' using 1:11 with points \
         linecolor rgb '#0000ff' pointtype 7 pointsize 2.8125 notitle

unset arrow 1
unset output
