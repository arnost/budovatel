\version "2.24.0"
\header {
        title = "Protože máme komunistickou stranu"
        composer = "čínská píseň, upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 77–78. Tisk je trojhlasá sborová úprava
% (1. hlas S., T.; 2. a 3. hlas A., B.); první dva takty jsou jen nástrojový doprovod
% („doprovod stále podobně“). Zapsán jen 1. hlas. Číslice u akordů: 5 = holá kvinta, 8 = jen oktáva.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key e \major \tempo "Tempo di Marcia" 4=112
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  R2 | R2 \bar "||"
  b4 b8 gis8 | fis8 gis8 fis4 | cis'4. gis8 | b4. r8 |
  gis4 fis8 gis8 | e2 | cis'4 b8 cis'8 | b2 |
  gis4 gis8 b8 | cis'4 e'4 | b4 gis8 fis8 | gis4. r8 |
  gis4 fis8 gis8 | b4. cis'8 | e'4 cis'8 e'8 | gis2\fermata \breathe \bar "||"
  fis8 gis8 b8 b8 | cis'8 e'8 cis'4 | b4 fis8 gis8 | e4. r8 |
  e'4 dis'8 cis'8 | gis4 b4 | e'4 cis'8 e'8 | fis'2 \breathe |
  gis8 gis4 b8 | cis'4. e'8 | b4. cis'8 | e'4 gis4 |
  b4 gis8 b8 | gis'4 fis'4 | e'2 \bar "|."
}

text = \lyricmode {
Jak roz -- zá -- řil se teď ži -- vot náš,
tmy po -- sled -- ní jas ro -- zed -- ní.
Lid šťas -- ten krá -- čí v~bu -- douc -- nost svou
ve -- den stra -- nou ko -- mu -- ni -- stic -- kou.
Stra -- na zá -- ří v~srd -- ce li -- du svět -- lem svým,
bu -- douc -- nost stře -- ží svým ví -- těz -- stvím,
štěs -- tí je li -- du, kte -- rý má stra -- nu ko -- mu -- ni -- stic -- kou.
}

accompaniment = \chordmode {
  e2 | e2 |
  e2 | fis2:m | cis2:m | gis2:m |
  b2 | e2:1.5 | a2 | e2 |
  gis2:m | a2 | e2 | e2 |
  cis2:m | gis4.:m cis8:m | a2 | e2:6 |
  e2:1.5 | a2 | b2 | e2:1.5 |
  cis2:m | cis2:m | cis2:m | b2:1.5 |
  e2 | a2 | e2:1.5 | cis2:m |
  gis2:m | b2 | e2:1.8 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
