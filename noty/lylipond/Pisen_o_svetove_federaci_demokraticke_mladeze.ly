\version "2.24.0"
\header {
        title = "Píseň o Světové federaci demokratické mládeže"
        composer = "E. Bekier"
        poet = "Krzysztof Gruszczyński, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 200–201.
% Refrén je v tisku dvojhlasý, zapsán horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \minor \tempo "Volným pochodem" 4=100
        \autoBeamOff
  f4 e8. f16 | d4 d8 r8 | g4 f8. g16 | e4 e8 r8 |
  a4 a8. a16 | c'4 a4 | g4 f8. g16 | a4 a8 r8 |
  d'4 e'8 f'8 | e'4 d'4 | c'4 c'8 d'8 | a4 g4 | d'4 a8 f8 |
  g8 a8 \tuplet 3/2 { d8 c8 e8 } | d4 d4~ | d8 r8 r8 a8 \bar "||"
  \time 4/4 \key d \major
  \textMark \markup \italic "Refrén"
  a4 fis8. fis16 e4( fis8.) e16 | d2 r4 r8 d8 |
  b4 b8. cis'16 d'4 cis'8. b16 | a4 a4 r4 r8 a8 |
  b4 b8. g16 e8 e8 fis8 g8 | a4 a8. fis16 d8 d8 e8 fis8 |
  e4 d'4 d'8 d'8 cis'8 b8 | cis'4 a4 r4 r8 a8 |
  a4 fis8. fis16 e4( fis8.) e16 | d4 d4 r4 r8 d8 |
  bes4 bes8. c'!16 d'4 c'8. bes16 | a4 g8 bes8 a8 a8 r8 a8 |
  b!4 b8. g16 e4 fis8. g16 | fis4 a8 fis8 d4 r8 fis8 |
  e4 fis8. g16 a4 fis8. e16 | e2 d2 \bar "|."
}

text = \lyricmode {
Jde sou -- druh z~Kur -- ska, Po -- lák z~Kra -- ko -- va,
Špa -- něl, jenž brá -- nil měs -- to Cor -- do -- ba,
Řek ze So -- lu -- ně, ka -- ma -- rád z~Čí -- ny, u -- li -- cí
jdou a pís -- nič -- ka s~ni -- mi: Ač
kaž -- dý řeč růz -- nou má, my
po -- ro -- zu -- mí -- me si pře -- ce, vždyť
pro vše -- cky stej -- ně zní zpěv ptá -- ků a vo -- da v~ře -- ce
a jed -- ny jsou ran -- ní mra -- ky a
jed -- na krev pod bo -- dá -- ky a
zbo -- ře -- né do -- my a je -- den boj a mír a
v~mla -- dém je ro -- du jen je -- di -- ný boj jen
je -- di -- ný boj za svo -- bo -- du.
}

textB = \lyricmode {
Jde Bul -- har z~Var -- ny, z~Mo -- de -- ny I -- tal,
Ru -- mun se s~Če -- chem u -- přím -- ně ví -- tá,
z~Pa -- ří -- že Fran -- couz, an -- glic -- ký Jim -- my u -- li -- cí
jdou a pís -- nič -- ka s~ni -- mi:
}

accompaniment = \chordmode {
  d4:m a4:7 | d2:m | g4:m d4:m | a2:7 |
  d2:m | f2 | bes2 | a2:7 |
  d2:m | a4:m bes4 | f2 | f4 a4:7 | d2:m |
  g2:m | d2:m | d2:m |
  d2 a2:7 | d1 |
  g2 d4 a4:7 | d1 |
  g2 a2:7 | d2 g2 |
  e1:7 | a1 |
  d2 a2:7 | d1 |
  g1:m | d4 g4:m d2 |
  e2:m a2:7 | d4 a4 g2 |
  g2 a2:7 | a2:7 d2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
