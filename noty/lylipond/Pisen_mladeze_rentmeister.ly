\version "2.24.0"
\header {
        title = "Píseň mládeže"
        composer = "H. Rentmeister"
        poet = "W. Huhde, česky J. Sládek"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 256. V tisku dvojhlas až trojhlas v jedné osnově
% bez akordových značek; zapsán jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Volným pochodem" 4=100
        \autoBeamOff
        \partial 8
    a,8 | d4 e f e8. d16 | e4 e8. e16 e4 r8 f |
    bes4 a8. g16 f4 g8. g16 | a2 f4 r8 a |
    d'4 d'8. d'16 c'4 f8. g16 | a4 b8. b16 cis'4 a |
    d'2 a4 a | e'2 a4 b8.[( cis'16]) | d'2 d4 r \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  Své ště -- stí si ni -- kdy ne -- dá -- me vzít
  i svo -- bo -- du a krá -- sné mlá -- dí.
  Už ne -- chce -- me ot -- ro -- čit, my chce -- me žít,
  vždyť má -- me svět vá -- šni -- vě rá -- di.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
