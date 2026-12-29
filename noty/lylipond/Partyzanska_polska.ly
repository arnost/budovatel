\version "2.24.0"
\header {
        title = "Partyzánská"
        poet = "Český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 193 (tisk: „Autor neznám“).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key e \minor \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 4 b,8 b,8 |
  e4 e8 fis8 g8 fis8 g8 a8 | b4 b8 a8 g8 fis8 e8 g8 | a4 a8 b8 c'4 b8 a8 | b4 r2 e'8 d'8 |
  c'4 a8 b8 c'8 b8 c'8 d'8 | e'4 b8 a8 g8 fis8 e8 g8 | b4 fis8 g8 a8~ a8 g8 fis8 | e4 r4 r2 \bar "|."
}

text = \lyricmode {
Jed -- nou ve -- čer se sne -- sl a my
vy -- šli jsme z~le -- sů fa -- šis -- tům svo -- ji u -- ká -- zat pěst.
Za no -- ci šli jsme na ně, pro od -- díl do -- být zbra -- ně,
pro se -- be zís -- kat slá -- vu a čest.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  e1:m | b1:7 | a2:m d2:7 | g1 |
  a1:m | e1:m | e2:m a4:m b4:7 | e1:m |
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
