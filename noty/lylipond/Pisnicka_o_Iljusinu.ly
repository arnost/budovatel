\version "2.24.0"
\header {
        title = "Písnička o Iljušinu"
        composer = "Edward Olearczyk"
        poet = "R. Stiller, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 216–217. Zde jen nápěv (horní hlas dvojhlasu).
% V taktu 8 je v tisku jen osminová pomlka (takt by měl 3¾ doby), doplněna tečka jako v obdobném taktu 12.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Radostným pochodem" 4=116
        \autoBeamOff
  \partial 4 g8. f16 |
  e4. e8 f4 fis4 | g4( e'4) c'4 b8. c'16 | d'4. d'8 c'4 a4 | g2. g8. fis16 |
  f8. d'16 d'8. d'16 d'8. d'16 c'8. d'16 | e'8. e'16 c'8. a16 g4 fis8. g16 |
  a4 fis8. g16 a4 b8. c'16 | d'2 r8. \mark \markup \small \italic "Refrén" g16 e'8. d'16 |
  c'8. g16 e8. a16 g8. e16 f8. fis16 | g4 g4 r4 \tuplet 3/2 { e8 f fis } | g2 c'4 e'4 |
  d'2 r8. a16 f'8. e'16 | d'8. a16 f8. bes16 a8. f16 g8. gis16 | a4 a4 r4 \tuplet 3/2 { gis8 a b } |
  c'2 b4 c'4 | d'2. g8. g16 | c'4 c'8. c'16 c'4 b8. c'16 | d'4 a4 r4 a8. a16 |
  d'4 d'8. d'16 d'4 cis'8. d'16 | e'2 d'8 r16 g16 e'8. d'16 |
  c'8. g16 e8. a16 g8. e16 f8. fis16 | g4 g4 r4 \tuplet 3/2 { g8 f e } |
  f4 \tuplet 3/2 { f8 a c' } e'4 d'4 | c'4 r4 r2 \bar "|."
}

text = \lyricmode {
  Při -- jdi v~no -- ci do han -- gá -- rů, na po -- lích když jem -- ně mží.
  U -- sly -- šíš, jak za -- sně -- ně si, ti -- še
  pře -- dou srd -- ce dvě schou -- le -- ná v~půl -- noč -- ním ml -- če -- ní.
  Ti bra -- tři dva jsem tu -- hle já a můj I -- lju -- šin,
  vi -- chři -- ce nás dob -- ře zná.
  Leč stro -- je řev a srd -- ce zpěv hrom ne -- pře -- hlu -- ší,
  es -- kad -- ra když vzlét -- nout má.
  Rá -- di má -- me se s~mým I -- lju -- ši -- nem,
  v~žád -- né bou -- ři my dva ne -- za -- hy -- nem.
  Kde ví -- tr hrá, tam lí -- tám já a můj I -- lju -- šin,
  lí -- tá -- me my a na -- še es -- ka -- dra.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  c2 g2:7 | c1 | d1:7 | g1 |
  g1:7 | c2 g2 | d1 | g1:7 |
  c2 g2:7 | c1 | c1 |
  g1:7 | d1:m | g2.:9 e4:7 |
  a1:m | g1 | c2 a2:m | d1:m |
  d1:m | d2:9 g4 g4:7 |
  c1 | c1 |
  d2.:m g4:7 | c1 |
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
