\version "2.24.0"
\header {
        title = "Rozleť se světem, písni práce!"
        composer = "Arnošt Košťál"
        poet = "Miloslav Zachata"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 66–67; jen melodie (1. hlas, tučně) a akordové značky.
% V refrénu jsou v tisku drobnějšími notami ozvěny 2. hlasu („zpívej lidem, lidem všem“, „vyhrajeme, my ve svých rukou“),
% ty zde vynechány; text refrénu odpovídá 1. hlasu.

melody = \fixed c {
        \clef treble
        \time 2/4 \key c \major \tempo 4=100
        \autoBeamOff
  f'4 g'8 f'8 | c'4 d'8 es'8 | f'4 g'8 f'8 | c'8 d'4. |
  f'4 g'8 f'8 | c'4 d'8 es'8 | f'4 g'8 f'8 | c'8 d'4. |
  es'4 g'8 bes'8 | a'8 g'4 f'8 | es'8 g'8 bes'4 | a'8 g'8 r4 |
  c''4 c''8 c''8 | d''4 d''8 d''8 | d''2 | e''8 d''8 c''8 bes'8 |
  a'4 g'8 e'8 | g'4 f'8 d'8 | c'8 d'8 e'4~ | e'8 r8 r4 |
  a'4 g'8 f'8 | e'8 d'8 e'8 f'8 | g'8 a'8 r4 | g'8 a'4 b'8 \bar "||"
  c''4^\markup { \bold "Refrain" } g'8. a'16 | b'8 g'8 a'8 b'8 | d''2 | c''8 r8 a'4 | g'4 b'4 |
  a'4 f'4 | e'8 r8 r4 | r4 fis'4 | g'4 fis'4 | e'4 dis'8 e'8 |
  fis'2 | b8 r8 fis'4 | g'4 e'4 | fis'4 g'4 | a'4 g'4 |
  a'8 r8 b'8 r8 | c''4 g'8 a'8 | b'8 g'8 a'8 b'8 | d''4 c''4 | g'4 a'4 |
  b'4 a'4 | d''4 dis''4 | e''2~ | e''8 r8 e'4 | a'4 b'4 |
  c''4 a'4 | f'2 | a'8 r8 c''8 d''8 | e''4 d''4 | c''4 e''4 | g''2\fermata \bar "|."
}

text = \lyricmode {
\set stanza = "1."
To -- čí se sou -- stru -- hy, bu -- cha -- ry bu -- ší,
di -- vý běh mo -- to -- rů nic ne -- pře -- ru -- ší.
Ba -- gry a je -- řá -- by stě -- hu -- jí ze -- mi,
vla -- ky se vzná -- še -- jí nad ko -- le -- je -- mi,
vše -- chno, co ros -- te a za -- ni -- ká __
hlí -- da -- jí pra -- cu -- jí -- cí ru -- ce děl -- ní -- ka.
Roz -- leť se svě -- tem, pís -- ni prá -- ce, a zpí -- vej li -- dem všem,
teď my tu jsme, li -- dé prá -- ce, my boj o ze -- mi vy -- hra -- jem!
Teď my ve svých ru -- kou sí -- lu má -- me, pod ní du -- ní ce -- lá zem, __
my ži -- vot pře -- dě -- lá -- me, boj o ze -- mi vy -- hra -- jem.
}

textB = \lyricmode {
\set stanza = "2."
Ro -- stou -- cí prá -- ce jak mo -- ře se va -- lí
a sme -- te vše -- chny, co nám v_ces -- tě stá -- li.
Bo -- ří -- me sta -- rý svět stra -- chu a bí -- dy,
sta -- ví -- me no -- vou zem pro vše -- chny li -- di.
K_zá -- pa -- su, jenž ži -- vot pro -- bou -- zí, __
ať na -- še pí -- seň tu -- to ze -- mi roz -- bou -- ří.
}

accompaniment = \chordmode {
  f2 | c2:m | f2 | c2:m | f2 | c2:m | f2 | c2:m |
  es2 | a2:7 | es2 | g2:aug | c2 | bes2 | g2:m | c2:7 |
  a2:7 | d2:m | a2:m | a2:m | bes2 | d2:m | g8 d4.:m | g2:7 |
  c2 | g2 | c2 | f2 | e2:m |
  g2:7 | c2 | b2:7 | e4:m b4:7 | e2:m |
  b2:7 | b2:7 | e2:m | b4:7 e4:m | d4:m g4 |
  d4:m g4:7 | c2 | g2 | c2 | c2 |
  g4:7 c4 | g4:7 f4:7 | e2 | e2 | a4:m e4 |
  a4:m d4:7 | f2 | d4:m f8 g8 | f2 | f2:m | c2 |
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
