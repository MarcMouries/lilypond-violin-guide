# Plan — Lilypond Violin Guide

Enhancement ideas for the guide, roughly ordered by impact.

## Complete stubbed sections

[ ] Fill in the POSITIONS section (currently empty): notating shifts, position indications (e.g. "III"), and using `\markup` or `TextSpanner` for position brackets
[ ] Fill in the ORNAMENTS section with rendered examples: `\grace`, `\acciaccatura`, `\appoggiatura`, `\trill`, `\mordent`, `\turn`
[ ] Fill in the GLISSANDO section: render `example_glissando` (it is defined but never displayed) and show portamento vs. shift styling
[ ] Add a slurs and legato section: phrasing slurs (`\(...\)`) vs. regular slurs, and slurred string crossings

## New violin-specific topics

[ ] Add a chords / triple- and quadruple-stops section (arpeggiated chords with `\arpeggio`, divisi conventions)
[ ] Add a pizzicato section: `pizz.` / `arco` text, left-hand pizzicato (`+`), snap/Bartók pizzicato
[ ] Add bowing techniques: sul ponticello, sul tasto, col legno, tremolo (`:32`), spiccato
[ ] Add dynamics and expressive marks: hairpins, `\espressivo`, text dynamics like `sub. p`
[ ] Add open-string vs. fingered-note conventions (0 fingering) and when to mark them
[ ] Document the string-number spanner helper (`stringNumberSpanner.ly`) in the guide, with an example (e.g. "sul G" passages)
[ ] Add scordatura notation example (e.g. tuning for folk styles)

## Rhythm & style examples

[ ] Expand the rhythmic patterns promised in the README: jig (6/8), waltz (3/4), swing/shuffle notation with example tunes
[ ] Add a short complete example tune per style (like `boxer.ly`) with source + rendered output side by side

## Structure & polish

[ ] Add a table of contents to the generated PDF (`\markuplist \table-of-contents` or bookmark headers)
[ ] Split the single `.ly` file into one file per section with `\include`, keeping a master build file
[ ] Normalize the example layout: some sections use the `\example` markup command, others hand-rolled `\fill-line` — pick one
[ ] Fix the ARTIFICIAL harmonics code caption: shows `<e_1 a'\harmonic>4-4>` (stray trailing `>`)
[ ] Add page headers/footers with section names and page numbers

## Build & repo hygiene

[ ] Add a Makefile or build script to compile the guide and examples (`lilypond lilypond-violin-guide.ly`)
[ ] Add a GitHub Action that compiles the `.ly` files on push and uploads the PDF as an artifact/release
[ ] Move generated outputs (`.pdf`, `.midi`, `.png`) out of version control or into a `build/` directory; add `.gitignore`
[ ] Clean up `tests/`: rename files with spaces/parentheses (`harmonic pitch.pdf`, `include-pattern_tune_(Dm).ly`), remove generated PDFs
[ ] Update the README with build instructions, the LilyPond version required (2.24), and a link to the compiled PDF
[ ] Pin/document the LilyPond version and verify the guide compiles with the latest stable release

## MIDI & extras

[ ] Expand MIDI TIPS into a full section: per-note dynamics in MIDI, `\unfoldRepeats`, generating practice tempos
[ ] Generate MIDI output for each example tune so learners can hear the rhythm styles
[ ] Add cropped PNG/SVG snippets of each example for embedding in the README (GitHub-friendly preview)
