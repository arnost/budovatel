\version "2.24.0"
\header {
        title = "Hedvábný náš rudý prapor"
        composer = "Endre Székely"
        poet = "I. Raics, český text L. Kubišta"
}

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
\repeat volta 3 {
f4 e d4. e8 | f4 e f g | c4. b8 c4 d | a2. r4 |
a4 b cis d | a4 a8 bes a4 f | f4 e8 d e4 a | d,2. r4 |
c4 c a'4. g8 | f4 e8 d c4 c | d4 d d'8 c bes a | g2. r4 |
a4 b c d | e4 d a g | a4 f' f8 e d cis |
}
\alternative {
  { d2. r4 | }
  { d1 \bar "|." }
}
}

text = \lyricmode {
Hed -- váb -- ný náš ru -- dý pra -- por
jen se tře -- pe -- tá,
v~rod -- né ši -- ré kon -- či -- ně mí -- ru
štěs -- tí nám roz -- kvé -- tá.
Hr -- dá pí -- seň nad kra -- jem le -- tí,
ce -- lý svět ať u -- vi -- dí,
jak svou ze -- mi bu -- du -- je -- me
a jak nad ní vo -- ják bdí
bdí.
}

accompaniment = \chordmode {
\repeat volta 3 {
bes1 f1 c1 f1
a2. d4:m a1:7 d2:m a2:7 d1:m
c1 f1 bes2 d2:7 g1:m
a2:7 d2:m c2:7 f4 a4:7 d2:m a2:7
}
\alternative {
  { d1:m }
  { d1:m }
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
