\version "2.24.0"
\header {
        title = "Soustruh si písničku zpívá"
        subtitle = "Kánon o pětiletce"
        composer = "Rudolf Maros"
        poet = "András Bajcza, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 380.
% Poslední dva takty („svou krásnou zem, svou šťastnou zem“) jsou v tisku tří- až čtyřhlasé
% (závěr kánonu), zde jen horní hlas. Nástupy hlasů kánonu tisk neoznačuje.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key e \minor \tempo "Pochodem" 4=112
        \autoBeamOff
  b4 a8 b a4 e8 fis | g4 e r4 fis8 g |
  a4 b8 c' d'4 e'8 d' | b2 r4 g8 a | b4 cis'8 dis' e'4 fis'8 e' |
  d'!4 g r4 d'8 c'! | b4 g8 b a4 g8 fis | e2 r4 d4 |
  d'2 c'4 c'8 d' | b4 b8 a b4 d | c'2 b4 g | a4 g8 fis e4 d |
  g4 a c'8 b a g | fis2 e4 a, | b,2 c4 d | e2 r4 fis |
  g2 e4 a | g2 d4 r4 | e2 b,4 e | d2 r2 | g2 e4 a | b2 a4 r4 |
  d2 fis4 a | e2 r2 | r4 e' d' c'8[( d']) | b4 e' d' c'8[( d']) | e'1 \bar "|."
}

text = \lyricmode {
  Sou -- struh si pís -- ni -- čku zpí -- vá,
  náš je zá -- vod i ú -- rod -- ný lán,
  bu -- de nám od -- mě -- nou vět -- ší ský -- va,
  když na zá -- vo -- dech zvý -- ší -- me plán.
  Je krás -- ně v~na -- šem ú -- rod -- ném kra -- ji,
  lá -- ny i plá -- ny tu zra -- jí,
  skut -- kem bu -- de za -- ne -- dlou -- ho, co zdá se nám snem.
  Měř v~sou -- tě -- ži sí -- lu, chtěj pro -- spět všem,
  měj lás -- ku k~dí -- lu, braň rod -- nou zem,
  svou krás -- nou zem, svou šťast -- nou zem.
}

accompaniment = \chordmode {
  e2:m a2:m | e1:m |
  a2:m d2:7 | g1 | b2:7 e4:m d4 |
  g1 | e2:m a4:m b4:7 | e1:m |
  g2 d2:7 | g1 | d2:7 g2 | a2.:7 d4 |
  g1 | b2:7 e4:m a4:m | e1:m | a2.:m b4:7 |
  e2.:m d4:7 | g1 | e1:m | d1 | g2 a2:m | e1:m |
  b1:m | e1:m | e4:m a4:m b4:m d4:7 | e4:7 a4:m d4:7 b4:m | e1 |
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
