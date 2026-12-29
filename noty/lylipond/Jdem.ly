\version "2.24.0"
\header {
        title = "Jdem!"
        composer = "autor hudby neznámý"
        poet = "L. Pasternak, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 186–187. Tisk je dvojhlasý,
% zde jen horní (melodický) hlas. V 5. taktu refrénu („píseň vede nás“) má tisk
% o osminu víc (h' jako čtvrťová); zde h' osminová podle stavby 1. a 3. taktu refrénu.

melody = \fixed c {
        \clef treble
        \time 4/4 \key e \minor \tempo "Pochodem" 4=112
        \autoBeamOff
  \partial 4 b'8. b'16 |
  b'4 g'8. fis'16 e'4 dis'8. e'16 | fis'4.( dis'8) b4 b'8. b'16 |
  b'4 ais'8. b'16 fis''4 g''8. fis''16 | e''2 r4 e''8. dis''16 |
  \repeat volta 2 {
    fis''4 e''8. c''16 a'4 c''8. e''16 | b'2 b'4 b'8. c''16 |
    b'4 fis'8. g'16 a'8 a' g'8. g'16 |
  }
  \alternative {
    { e'2 r4 e''8. dis''16 }
    { e'2 r4 b4 }
  }
  \repeat volta 2 {
    b'2~ b'8 b' a'8. g'16 | a'2~ a'4 b4 |
    a'2~ a'8 c'' b'8. fis'16 | g'2~ g'4 b4 |
    g'2~ g'8 g' a' b' | c''2~ c''8 a' b' c'' |
    b'4 a' g' fis' |
  }
  \alternative {
    { e'2 r4 b4 }
    { e'2~ e'4 }
  }
  \bar "|."
}

text = \lyricmode {
  Před po -- cho -- dem vždy noc krát -- ká bý -- vá, ješ -- tě
  za tmy ti sen pla -- ší s~řas. Vstá -- vej
  sou -- dru -- hu, bu -- dí -- ček zpí -- vá, vstá -- vej,
  vrá -- tit se do -- mů už je čas. Vstá -- vej
  čas. Jdem
  dá -- le, už je čas, krok pá -- dně le -- sem zní
  a pí -- seň ve -- de nás přes ře -- ky, ho -- ry, do -- li -- ny. Leť
}

textB = \lyricmode {
  \repeat unfold 43 { \skip 1 }
  pí -- sni, dál a dál, do ú -- to -- ku veď nás!
  Byť hrom bil, ví -- tr vál, my do vla -- sti jdem, už je
  \skip 1 \skip 1 čas.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  e1:m | b1:7 | e2:m b:7 | e2.:m a4:m |
  \repeat volta 2 { d1 | g1 | e2:m b:7 | }
  \alternative { { e2.:m a4:m } { e1:m } }
  \repeat volta 2 { e1:m | a2:m b:7 | b1:7 | e1:m | e1:m | a1:m | b1:7 | }
  \alternative { { e1:m } { e2.:m } }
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
