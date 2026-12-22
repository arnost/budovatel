\version "2.24.0"
\header {
        title = "Píseň vítězná"
        composer = "Fr. A. Kypta"
        poet = "Ant. Čejka"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 18. Tempo v tisku neuvedeno.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key g \major \tempo 4=112
        \autoBeamOff
  g4 g8 b d4 b | a8 b a fis e4 d |
  g4 g8 b d4 b | b8 a g a b4 r |
  e4-> c8-> e-> d4-> b8-> b-> | c8-> b-> a-> g-> e4-> d-> |
  g4 g8 b d4 b | a8 g a b g4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Ví -- těz -- ná pí -- seň pod pra -- por nás vo -- lá
ke svor -- né prá -- ci, tak nás po -- zná svět.
My jde -- me ku -- pře -- du, nic nám ne -- o -- do -- lá,
ke své -- mu cí -- li, ni -- kdy o krok zpět.
}

textB = \lyricmode {
\set stanza = "2."
Ví -- těz -- ná pí -- seň ra -- dost -- ně zní kra -- jem,
spo -- leč -- nou vů -- lí do -- by -- li jsme svět.
Za prav -- du bo -- jo -- vat ni -- kdy ne -- pře -- sta -- nem,
vstříc hr -- dě k~cí -- li, ni -- kdy o krok zpět.
}

textC = \lyricmode {
\set stanza = "3."
Ví -- těz -- ná pí -- seň do po -- cho -- du vo -- lá,
náš že je zí -- třek a svo -- bod -- ných svět.
My jde -- me ku -- pře -- du, nic nám ne -- o -- do -- lá,
ke své -- mu cí -- li, ni -- kdy o krok zpět.
}

accompaniment = \chordmode {
  g1 | d2 a4:7 d:7 |
  g2 b:m | a4.:m7 c8 b2 |
  d2:7 f:dim | a2:m7 a4:7 d:7 |
  g2 e:7 | a4:m d:7 g2 |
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
