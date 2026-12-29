\version "2.24.0"
\header {
        title = "Demokratická mládež"
        composer = "Ma-Ko"
        poet = "Hsi Yang, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 98. V tisku bez akordových značek.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo "Allegro" 4=120
        \autoBeamOff
  c'8 c'4 a8 | g8 a g([ e]) | c4 e | d4. e8 |
  g4 a8. e16 | g4 e'4 | d'2~ | d'4 r |
  c'8. c'16 c'4 | d'8 c'4 a8 | g4( c') | e4 g |
  c4. d8 | e4 a | g4 e8.([ g16]) | d2~ |
  d4 r | c4. e8 | g8. a16 g4 | a4. g8 |
  c'8. c'16 c'4 | d'8 d'4 c'8 | e'4 e' | d'8 d'4 e'8 |
  g4 a8([ d']) | c'2~ | c'2 \bar "|."
}

text = \lyricmode {
Do zpě -- vu dej se, náš li -- de, mlá -- de -- ži,
smě -- le jdou -- cí vpřed.
Ma -- o Ce -- tun ve -- de nás,
slo -- vem svým ke slun -- ci pří -- štích let.
S~Ma -- o Ce -- tu -- nem lid již zví -- tě -- zí,
vždyť z~bi -- tev mlá -- dež jak slun -- ce vy -- chá -- zí.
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
