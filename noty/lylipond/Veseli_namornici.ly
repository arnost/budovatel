\version "2.24.0"
\header {
        title = "Veselí námořníci"
        composer = "autor neznámý"
        poet = "český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 214 (oddíl Polsko).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Svižně, vesele" 4=132
        \autoBeamOff
  \partial 4 c4 |
  f4. g8 a8. g16 f8 d | c2 d | e4 d8 c g4 a | f2 r4 c |
  f4. g8 a8. g16 f8 d | c2 d | e4 d8 c g4 a | f2 r4 c^\markup \italic "Refrén" |
  bes4. bes8 bes4 bes | a2 g | f4 g8 a e4 d | g2 r |
  a8. a16 bes8 c' a4 g | f8. f16 g8 a e4 d | c4 c'8. c'16 c'4 c' | a2 r |
  a8. a16 bes8 c' a4 g | f8. f16 g8 a e4 d | c4 c'8. c'16 c'4 c' | f2 r \bar "|."
}

text = \lyricmode {
  Hej, ve -- se -- lí jsou ná -- moř -- ní -- ci, žít se jim vy -- plá -- cí.
  Hej, kam se na ně hra -- bou vši -- ci o -- stat -- ní vo -- já -- ci.
  Vždy v~no -- ci zpí -- va -- jí si a ve dne v~sí -- ti spí,
  ať už na Bal -- ti -- ku, či na At -- lan -- ti -- ku, všu -- de se po -- ba -- ví.
  Ať už na Bal -- ti -- ku, či na At -- lan -- ti -- ku, všu -- de se po -- ba -- ví.
}

textB = \lyricmode {
  Na vý -- let je -- dou do In -- di -- e, od -- tud jsou v~Čí -- ně hned.
  Za tý -- den Fris -- ko u -- vi -- dí je, je -- jich je ce -- lý svět.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  f1 | f1 | c1:7 | f1 |
  f1 | f1 | c1:7 | f1 |
  c1:7 | f2 c:7 | f2 g:7 | c1 |
  f1 | f1 | c1:7 | f1 |
  f1 | f1 | c1:7 | f1 |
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
