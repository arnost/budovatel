\version "2.24.0"
\header {
        title = "Píseň jednotné fronty"
        composer = "Hanns Eisler"
        poet = "Bertolt Brecht, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 231–232. V tisku dvoj- až trojhlas bez akordových značek;
% zde jen nápěv (horní hlas). V t. 13 je v tisku tečka jen u spodních hlasů (c8.), doplněna i v nápěvu.

melody = \fixed c' {
        \clef treble \numericTimeSignature
        \time 4/4 \key g \major \tempo "Ne příliš rychle" 4=100
        \autoBeamOff
  \partial 8 b,8\f |
  \repeat volta 2 {
    e4 fis4 g4 e4 | fis4 fis2 b,4 |
    fis8 fis8 fis8 g8 a8 a8 fis8 c'8 | b2. b4 |
    b4 b4 d'4 d'4 | c'4 b4 a4 g4 |
    fis4 fis4 g8 g4.^> | e2. a4^> |
    e8 r8 e4^> e4^> c'4^> | fis8 r8 fis4^> fis4^> e8 e8 |
    b4 b4 d'8 d'4. | c'2. e8 e8 |
    c'4 c'8. c'16 c'4 b8. ais16 |
    b4 g4 e4 e8 g8 | b4 a4 g4 fis8 fis8 |
  }
  \alternative {
    { e2. b,4 | }
    { e2. \bar "|." }
  }
}

text = \lyricmode {
  Že člo -- vě -- kem je člo -- věk,
  je tře -- ba, a -- by ně -- kdy je -- dl též,
  však žvá -- sty ne -- na -- sy -- tí jej
  a ne -- na -- sy -- tí lež.
  A pro -- to le -- vou vy -- kroč k~nám,
  tvo -- je mí -- sto u nás jest ve fron -- tě
  je -- dnot -- né pro -- le -- tář -- ských mas,
  vždyť i ty máš děl -- ni -- ckou čest. Že
  čest.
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
