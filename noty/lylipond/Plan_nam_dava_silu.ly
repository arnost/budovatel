\version "2.24.0"
\header {
        title = "Plán nám dává sílu"
        composer = "Paul Rahner"
        poet = "P. Jurgen, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 254–255. V tisku čtyřhlasá sazba (soprán a alt
% v houslovém, tenor a bas v basovém klíči) bez akordových značek a bez označení tempa; zapsán jen soprán.
% Refrén je v C dur se střídáním 4/4 a 2/4; poslední tón je v tisku rozepsán do dvou taktů s korunami.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo 4=104
        \autoBeamOff
        \partial 4
    c4 | c4 c8. d16 es4 d8. c16 | d4 es d d8. g16 | g4 f8. es16 g4 as8. bes16 |
    c'4 bes8. as16 g4 r8 g | d4 es8. f16 g4 c8. d16 | es4 d8. c16 g8 g as g |
    bes4 as8. g16 f4 g8. g16 | es'4 d'8. d'16 c'4 r \bar "||"
    \key c \major \mark \markup { \bold \italic "Refrén" }
    g4 f8. e16 g4 a8 g | \time 2/4 c'2 | \time 4/4 a4 g8. f16 a4 b8 a |
    \time 2/4 d'4 e'8. d'16 | c'4 g8. a16 | g4 a8. b16 | a4 b8. c'16 | b4 c'8 d' |
    c'2 | d'4 c' | g'2\fermata~ | g'2\fermata \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  Den vče -- rej -- ší z~pa -- mě -- ti ne -- zmi -- zí nám,
  však zít -- řek už ra -- ší jak ra -- dost -- ný stvol.
  My zdr -- ce -- ně ne -- stá -- li jsme na ru -- i -- nách,
  a -- le k~čer -- tu jsme po -- sla -- li Krup -- pa a spol.
  Ze sí -- ly zro -- dil se plán, plán za -- se sí -- lu dá nám,
  pro -- to sí -- ly své na -- pře -- te tam, kde se ro -- dí náš plán,
  vel -- ký plán.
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
