\version "2.24.0"
\header {
        title = "Když ve zbrani zvedly se zástupy"
        subtitle = "Píseň z polského povstání z r. 1831"
        composer = "autor neznámý"
        poet = "český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 176. Tisk je dvojhlasý,
% zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Bojovně" 4=108
        \autoBeamOff
  \partial 8 d8 |
  g4 g8. a16 b4 g8. fis16 | e4 a8. a16 a4 g8. e16 |
  d4 d'8. d'16 d'4 c'8. a16 | g2 g4 r8 d8 |
  g4 g8. a16 b4 g8. fis16 | e4 a8. a16 a4 g8. e16 |
  d4 d'8. d'16 d'4 c'8. a16 | g2 g4 r8 g8^\markup { \italic "Refrén" } \bar "||"
  c'4 c'8. c'16 c'4 b8. ais16 | b2 g4 r8 g8 |
  c'4 c'8. d'16 e'4 b8. ais16 | d'2 b4 r8 d8 |
  g4 g8. a16 b4 g8. fis16 | e4 a8. a16 a4 g8. e16 |
  d4 d'8. d'16 d'4 c'8. a16 | g2 g4 r8 \bar "|."
}

text = \lyricmode {
  Když ve zbra -- ni zved -- ly se zás -- tu -- py ná -- ro -- da,
  pá -- ni se u ví -- na smá -- li.
  Když lid zvo -- lal zou -- fa -- le: „Smrt ne -- bo svo -- bo -- da,“
  pá -- ni o de -- sát -- ky hrá -- li.
  Vám dě -- ku -- jem, pá -- ni mag -- ná -- ti,
  za ot -- roc -- tví na -- še a pou -- ta,
  vám dě -- ku -- jem, hra -- ba -- ta, pá -- ni pre -- lá -- ti,
  že zem na -- še v~kr -- vi se kou -- pá.
}

accompaniment = \chordmode {
  \partial 8 s8 |
  g1 | a2:m a | d1:7 | g1 |
  g1 | a2:m a | d1 | g1 |
  c1 | g1 | c1 | g1 |
  g1 | a2:m a | d1 | g1 |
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
