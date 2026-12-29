\version "2.24.0"
\header {
        title = "Tiflis"
        subtitle = "Z „Kantáty o Stalinovi“"
        composer = "Jean Kurt Forest"
        poet = "Kuba, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 227–228. V tisku dvojřadá (klavírní) sazba bez akordových značek;
% zde jen nápěv (horní hlas pravé ruky). Druhá volta je v tisku nadepsána „CODA“ (po 3. sloce).

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key c \major \tempo "Vivace" 4=120
        \autoBeamOff
  \partial 8 c8 |
  \repeat volta 3 {
    f4 g8 a8 bes8 a4 g8 |
    c'4 d'8 b8 c'4 \breathe f8. g16 |
    a4 f8. e16 d4 c'8. d'16 |
    g2. \breathe f4 |
    d'4. f8 f'8 r8 f4 |
    b4. f8 c'4 f4 |
    d4 e4 f4 g4 |
    a2. \breathe c4 |
    \mark \markup \small \italic "Refrén"
    c'4. a8 f4 f4 |
    g2 c4 r8 f16 g16 |
    a4 r8 a16 bes16 c'4 r8 d'8 |
    g4 r4 r4 f8 f8 |
    d'4. e'8 f'4 d'4 |
    c'4 a2 r8 f8 |
    d'8 r8 d'8. d'16 d'4 r8 c'8 |
  }
  \alternative {
    \volta 1,2 { f'8 r8 r4 r4 r8 c8 | }
    \volta 3 { f'2. r8 \bar "|." }
  }
}

text = \lyricmode {
  Byl da -- le -- ko Tif -- lis, však při -- šla i sem
  kni -- ha vel -- ká a za -- ča -- la žít.
  A ráz -- ně má -- vá kla -- di -- vem
  i pet -- ro -- hrad -- ský lid:
  A kla -- div ti -- síc zvu -- čí:
  com -- mon aim, la com -- mune, so -- vět.
  Po -- zdrav kav -- kaz -- ské -- mu vůd -- ci:
  Sa -- lut, ca -- ma -- rade, pri -- vět. Zní vět.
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
