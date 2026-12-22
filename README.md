# Sens1 Formula Sheet

A formula sheet for the course **Sensorik 1** (Sens1) at OST, written in LaTeX. The content is in German and follows the notation used in the lecture by Prof. Guido Keel.

**[Download the PDF](Sens1_Formelsammlung.pdf)** (A4 landscape, three columns, 10 pages)

The exam allows a summary of at most 10 pages, so the sheet is exactly that long. It is meant for solving problems: it collects formulas, circuits, step-by-step procedures and typical mistakes, but no solutions to old exams.

## Contents

| No. | Chapter | Topics |
| --- | --- | --- |
| 1 | AC measurement and lock-in | Peak detector, rectifiers, synchronous demodulation, I and Q, integrating ADCs, selectivity |
| 2 | Capacitive sensors | Electrodes, measuring methods, oscillators, switched-capacitor charge amplifier, capacitance-to-digital converter, level sensing |
| 3 | Real op amps | Feedback factor, DC errors, bandwidth, slew rate, phase margin, compensation, transimpedance amplifier |
| 4 | Sound and piezo | Sound pressure, reflection, Doppler effect, piezo equivalent circuit, quality factor |
| 5 | Ultrasonic sensing | From datasheet to received voltage, time of flight, flow measurement, front-end electronics |
| 6 | Force, pressure, vibrating wire | Strain gauges, bridge circuits, signal chain with ADC, piezo force sensor, resonant sensors |
| 7 | Special amplifiers | OTA, gm-C filters, CFA, differential and instrumentation amplifiers, correlated double sampling, autozero, chopper, second-order filters |
| 8 | Temperature | NTC, platinum sensors, diode and PTAT, bandgap reference, thermocouples |
| 9 | Calculating | Decibels, Bode plots, step responses, signals and ADC, sigma-delta converters, constants, typical values |

The first column has a guide (*Wegweiser*) that maps typical exam questions to the matching section, and a checklist for the final answer. A small orange star in the margin marks material that has come up in practice problems.

## Building the PDF

You need a TeX distribution (TeX Live, MiKTeX or TinyTeX) with `latexmk`.

```sh
latexmk
```

The settings in `.latexmkrc` select pdfLaTeX and put auxiliary files in `build/`. The PDF is written to the project root. Without `latexmk`, run `pdflatex Sens1_Formelsammlung.tex` three times.

Overleaf should work as well, but this has not been tested: upload the repository as a ZIP file and set `Sens1_Formelsammlung.tex` as the main document. The build needs several passes, which may exceed the time limit of a free account.

## Project structure

```text
Sens1_Formelsammlung.tex   Main file
praeambel.tex              Packages, colors, layout, boxes, macros
schaltzeichen.tex          Circuit symbols, with instructions
titelbild.tex              Selects the title graphic
titelbilder/               Six title graphics to choose from
kapitel/                   One file per chapter
grafiken/                  One file per figure (TikZ, pgfplots)
```

All figures are drawn in LaTeX, there are no image files.

## Editing

**Change a formula:** open the matching file in `kapitel/`.

**Change a figure:** open the matching file in `grafiken/`. A chapter includes it with `\grafik{name}`.

**Draw a circuit:** use the symbols from `schaltzeichen.tex` inside `\begin{tikzpicture}[schaltung]`. The comments at the top of that file explain the grid and each symbol.

**Label a plot:** use `\node[wort]` for text inside the axes. Its white background hides the grid. Set the color with `text=`, for example `\node[wort,text=rot]`; a color name on its own would also fill the background.

**Change the title graphic:** enter another file name from `titelbilder/` in `titelbild.tex`. All six graphics are scaled to the same height, so the rest of the page does not move.

**Star a topic:** put `\stern` on the line, or use `\grafik*{name}` for a figure. Do not use it inside `\section` or `\subsection`. To hide all stars, set `\sternfarbe` to `white` in `praeambel.tex`.

**Add a chapter:** create a file in `kapitel/`, add an `\input` line to the main file and an entry to `\navigation` in `praeambel.tex`.

**Change the colors:** edit the color definitions at the top of `praeambel.tex`.

**Keep the page limit:** check the page count after each change. A few extra lines can push a box or figure into the next column.

**Use a box:**

| Environment | Purpose |
| --- | --- |
| `\begin{formel}` | Key formulas (gray) |
| `\begin{rezept}{Title}` | Step-by-step procedure (blue) |
| `\begin{achtung}` | Warning or common mistake (red) |
| `\begin{beispiel}{Title}` | Worked example (orange) |

**Common macros:**

| Macro | Meaning |
| --- | --- |
| `\siehe{label}` | Clickable cross-reference |
| `\auch{label}` | Further cross-reference after `\siehe` |
| `\thema{Title}` | Bold lead-in for a paragraph |
| `\stern` | Star in the margin next to the current line |
| `\ein{unit}` | Unit in math mode, for example `5\ein{mV}` |
| `\pa` | Parallel connection |
| `\Tfb`, `\Tin`, `\Aol`, `\GBP`, `\Vos` | Feedback factor β, input factor, open-loop gain, gain-bandwidth product, offset voltage |

## Disclaimer

This is a student's summary, not official course material. It may contain errors, so use it at your own risk. Corrections are welcome as issues or pull requests.
