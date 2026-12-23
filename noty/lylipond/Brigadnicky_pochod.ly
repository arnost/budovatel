\version "2.24.0"
\header {
        title = "Brigádnický pochod"
        composer = "Endre Székely"
        poet = "István Raics, český text Josef Urban"
}

melody =  \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
c4 c c' c | g8 a bes c a f4. | g8 a bes a g f4. | c2 c4 r |
c4 c c' c | g8 a bes c a f4. | g8 a bes c a g4. | f2 f4 r |
\repeat volta 2 {
  f'2 d4 d | c4. d8 c2 | c4 a8 bes c4 a8 g | f4. d8 c4 r |
  c4 c c' c | g8 a bes c a f4. | f'4 d c a | c8 c d e f2 |
}
}

text = \lyricmode {
Le -- tí pí -- seň, s~kří -- dly vě -- tru le -- tí,
s~kří -- dly vě -- tru le -- tí, pá -- dí.
Je -- de, je -- de, je -- de do vsi na -- ší
na bri -- gá -- du svě -- ží mlá -- dí.
Slyš, pi -- la pí -- seň hrá,
stroj hu -- čí, zpěv na -- ší prá -- ce zní.
Pil -- né ru -- ce bu -- du -- jí a zdo -- bí,
ži -- vot no -- vý pra -- cí li -- du hřmí.
}

accompaniment = \chordmode {
f1 | c2:7 f | c:7 f | c1:7 |
f1 | c2:7 f | c1:7 | f1 |
\repeat volta 2 {
  bes1 | f | f | bes2:6 c:7 |
  f1 | c2:7 f | bes f | c:7 f |
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
