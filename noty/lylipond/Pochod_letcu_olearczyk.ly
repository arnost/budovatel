\version "2.24.0"
\header {
        title = "Pochod letců"
        composer = "Edward Olearczyk"
        poet = "Tadeusz Kubiak, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 215. V tisku místy dvojhlas, zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 4. g,8 c d |
  e4 d8. c16 d4 g | e4 c r8 c e g | c'4. c'8 b4 a | g4 r r8 g, c d |
  e4 d8. c16 d4 g | e4 c r8 c d e | d4 g b a | g4 r r r8 g^\markup \italic "Refrén" |
  c'4 g8. f16 e4 d8. c16 | b4 a8. gis16 b4 a8. c16 | b,4 a8. a16 a4 g8. fis16 | a2 g4 r8 g |
  e'4 c'8. a16 g4 fis8. g16 | b4 a8. gis16 b4 a8. c16 | b,4 a8. a16 a4 g8. b,16 | d2 c8 r r4 \bar "|."
}

text = \lyricmode {
  Nás ne -- le -- knou hro -- my, bles -- ky si -- né,
  my stro -- je má -- me bez -- vad -- né.
  My sa -- mi v~bles -- ky se pro -- mě -- ní -- me,
  až ne -- pří -- tel nás na -- pad -- ne.
  Buď při -- pra -- ven ke star -- tu, ry -- tí -- ři vý -- šek,
  co na tom, že vi -- chři -- ce ší -- lí.
  Buď při -- pra -- ven u -- há -- jit mír měst i ví -- sek,
  leť od -- váž -- ně v~o -- bla -- cích bí -- lých!
}

textB = \lyricmode {
  Na kříd -- lech čer -- ve -- no -- mod -- ro -- bí -- lých
  lé -- tá -- me vzhů -- ru k~ří -- ši hvězd,
  by na vsích ú -- ro -- du vy -- mlá -- ti -- li,
  by ros -- tly stav -- by no -- vých měst.
}

textC = \lyricmode {
  Za mír a svo -- bo -- du, lid -- ské štěs -- tí
  i krev svou dá -- me vla -- sti své.
  Na kříd -- lech stří -- bři -- tých chce -- me nés -- ti
  dech bu -- douc -- nos -- ti ú -- žas -- né.
}

accompaniment = \chordmode {
  \partial 4. s4. |
  c2 g | c1 | a2:m b:7 | e2:m g:7 |
  c2 g | c1 | g2. d4:7 | g1 |
  c1 | d2.:m f4 | g1:7 | b2:7 e4.:m g8:7 |
  c1 | d2.:m f4 | g1:7 | g2:7 c2 |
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
          \new Lyrics \lyricsto "one" \textC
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
