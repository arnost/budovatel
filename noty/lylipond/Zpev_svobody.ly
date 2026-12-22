\version "2.24.0"
\header {
        title = "Zpěv svobody"
        composer = "Jan Seidel"
        poet = "Josef Hora"
}

melody = \relative c' {
        \time 4/4 \key f \major \tempo "Pochodem" 4=112
c4 c f2 | g8 a bes g a4 f | a8 bes c d c4 a |
g2. r4 | d4 d g2 | g8 a bes c d4 f |
c8 d c bes a4 g | f2 r4 f8 f | f'2 ( f8 ) d bes d |
c4 a2. | g8 d' c bes a4 bes | c2 r4 f,8 f |
f'2 ( f8 ) d bes d | c4 a2. | g8 d' c bes a4 g | f2. r4 |
        \bar "|."
}

text = \lyricmode {
To jsem já, já svo -- bo -- da mla -- dá, v~čer -- ve -- ný květ roz --
kvet -- lá,
to jsem já, z~dě -- su dý -- ma -- vých měst,
z~dě -- su bí -- dy vy -- rost -- lá.
To jsem já, svo -- bo -- da mla -- dá, v~čer -- ve -- ný květ
roz -- kvet -- lá,
to jsem já, svo -- bo -- da mla -- dá, v~čer -- ve -- ný květ
roz -- kvet -- lá.
}

accompaniment = \chordmode {
f1 | c2 f | f2. g4:9 | c1 |
g1:m | g2:m bes | f2. c4:7 | f1 |
bes1 | f2 d:7 | g2:m f4 g:m | f2. f4:7 |
bes1 | f1 | g2:m f4 c:7 | f1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOn \melody }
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
