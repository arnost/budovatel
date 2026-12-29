\version "2.24.0"
\header {
        title = "Ať žije svoboda"
        composer = "Konradin Kreutzer"
        poet = "A. H. Hoffmann von Fallersleben, český text J. Sládek"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 233. V tisku dvojhlas; zde horní hlas.
% D. C. al Fine: v MIDI se první díl opakuje až po Fine.

partAbody = \fixed c' {
  e4 g8 g4 c'8 | c'4. g4 g8 | c'4 c'8 c'8[( b8)] c'8 | d'4.~ d'8 r8 d'8 |
  d'8[( b8)] d'8 d'8[( b8)] d'8 | d'4. g4 g8 | e'4 e'8 d'8[( e'8)] d'8 | c'4.~ c'8 r8
}
partB = \fixed c' {
  \key g \major
  c'8 | c'4 c'8 c'8[( b8)] a8 | a4. b4 b8 |
  d'8[( c'8)] a8 d'8[( c'8)] a8 | b4.~ b8 r8 gis8 |
  c'4 c'8 c'8[( b8)] a8 | a4. b4 b8 | d'4 g8 a8[( b8)] a8 |
}

melody = {
        \clef treble
        \time 6/8 \key c \major \tempo 4.=72
        \autoBeamOff
  \partial 8 g'8 |
  \partAbody
  \tag #'layout {
    \bar "||" \mark \markup \small \italic "Fine"
    \partB g'4 r4 r4 \bar "||" \mark \markup \small \italic "D. C. al Fine"
  }
  \tag #'midi { \partB g'4 r4 r8 \key c \major g'8 | \partAbody \bar "|." }
}

chordsA = \chordmode { c2. | c2. | c2. | g2. | g2.:7 | g2.:7 | c4 s8 g4.:7 | c4. s4 }
chordsB = \chordmode { s8 | a4.:m d4. | a4.:m g4. | d2. | g4. s4 e8 | a4.:m d4. | a4.:m g4. | d4 g8 d4. | }
accompaniment = {
  \partial 8 c8 | \chordsA
  \tag #'layout { \chordsB g2. }
  \tag #'midi { \chordsB g4 s4 s8 c8 | \chordsA }
}

text = \lyricmode {
  Ať ži -- je vše, co tou -- ží na ze -- mi vol -- ně žít, __
  kdo o svo -- bo -- dě zpí -- vá, kdo zná se za ni bít. __
  Svět s~ra -- dost -- mi __ a krá -- sou bez ní je bez -- cen -- ný, __
  vždyť ze svo -- bo -- dy lás -- ka i štěs -- tí pra -- me -- ní.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \keepWithTag #'layout \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \keepWithTag #'layout \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames \keepWithTag #'midi \accompaniment
          \new Voice { \keepWithTag #'midi \melody }
        >>
        \midi { }
}
