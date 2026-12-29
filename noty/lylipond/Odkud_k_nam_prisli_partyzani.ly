\version "2.24.0"
\header {
        title = "Odkud k nám přišli partyzáni"
        subtitle = "albánská partyzánská"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 423. Autor hudby neznámý; tempo v tisku neuvedeno.

melody =  \relative c'' {
        \clef treble
        \time 2/4 \key g \minor \tempo 4=96
        \autoBeamOff
  g4. d'8 | d8[( c]) c d | bes4. c8 | a4 g\fermata |
  g4. d'8 | d8[( c]) c d | bes4. c8 | a4 c8[( d16 c]) |
  c8 bes4 c8 | a4 bes8 a | g2~ | g4 r \bar "|."
}

text = \lyricmode {
Od -- kud k~nám při -- šli par -- ty -- zá -- ni
chrá -- nit nás šťast -- ně vlast -- ní zbra -- ní?
Bez báz -- ně, mlá -- de -- ži, v~boj!
}

accompaniment = \chordmode {
  g2:m | g2:m | g2:m | d4:7 g4:m |
  g2:m | g2:m | g2:m | d2:7 |
  g2:m | d2 | g2:m | g2:m |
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
