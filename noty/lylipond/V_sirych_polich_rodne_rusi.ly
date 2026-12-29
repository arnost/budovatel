\version "2.24.0"
\header {
        title = "V širých polích rodné Rusi"
        composer = "Jurij Miljutin"
        poet = "Jevgenij Dolmatovskij, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 42–43.
% Takt 2: v tisku a'4 a osminy g'–a', tj. 3 doby ve 2/4 taktu; podle obdobného
% taktu 5 opraveno na a'8 g'16 a'16.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key g \major \tempo "Mírně" 4=92
        \autoBeamOff
  r8\mf b4 b8 | a8 g16[( a]) b8 a8 | e4 e4 | r8 d'4 d8 |
  c8 b16[( c]) d8 c8 | b2~ | b8 r8 r4 | e,4( b'8) c16[( b]) |
  a4 e'4 | d8[( c]) b8[( a]) | b4 g4 | a4 c4 |
  b4 g4 | fis4 b4 | e,4 d8 d8 | g4. a8 |
  c8 b8 a8 g8 | a4 d,4 | r4 d8 d8 | a'4. b8 |
  d8 c8 b8 a8 | d4 g,4 | r4 g8 g8 | e'4 d8 d8 |
  c4 b8 a8 | e2~ | e8 r8 c'8 e8 | d8 b8 c8 a8 |
  b8 g8 a8 c8 | b8 g8 a8 d8 | g,4 r4 \bar "|."
}

text = \lyricmode {
V~ši -- rých po -- lích rod -- né Ru -- si
naj -- deš vís -- ku kol -- choz -- ní.
Ve -- li -- kých a slav -- ných li -- dí
pěk -- ná řád -- ka vy -- šla z~ní.
Na do -- žín -- kách ví -- tá -- me je rá -- di,
sjíž -- dě -- jí se ho -- sté sta -- ří, mla -- dí,
a ti na -- ši ho -- sté vá -- že -- ní
ma -- jí růz -- ná jmé -- na, a -- le vši -- chni stej -- né příj -- me -- ní.
}

accompaniment = \chordmode {
  e2:m | a4:m b:7 | e2:m | g |
  a4:m d:7 | g2 | b:7 | e |
  a:m | d:7 | g | a:m |
  e:m | b:7 | e4:m d:7 | g2 |
  g | d:7 | d:7 | d:7 |
  d:7 | g | g4 g:7 | c g |
  a:m b:7 | e2:m | e4:m c | g b:7 |
  e:m c | g d | g2 |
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
