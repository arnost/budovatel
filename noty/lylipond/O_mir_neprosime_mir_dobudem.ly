\version "2.24.0"
\header {
        title = "O mír neprosíme, mír dobudem"
        composer = "Petre Filimon"
        poet = "Stefan Tita, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 318–319.
% V tisku sbor s klavírní osnovou; zde jen horní (melodický) hlas.
% Takt 7: v tisku čtvrťová c'' s vedlejší osminou (c'') v závorce pro dělení slabik; 1. sloka
% („když do“) zpívá dvě osminy, tak jsou zapsány.

melody = {
        \clef treble
        \time 2/4 \key bes \major \tempo "Pevně" 4=104
        \autoBeamOff
  f'4 d'8. g'16 | f'4. f'8 | g'8 a'8 bes'8 c''8 | d''4 bes'4 |
  d''4 d''8. d''16 | f''4 es''8.( d''16) | c''8 c''8 bes'8. c''16 | d''2 |
  f'4 f'8. f'16 | g'4. g'8 | a'8 a'8 g'8 a'8 | bes'4 f'4 |
  d''16 d''8. d''8. d''16 | f''4 d''8. bes'16 | c''4 c''8. d''16 | bes'2 \bar "|."
}

text = \lyricmode {
K_sou -- dru -- hu sou -- druh sem -- kně -- me se svor -- ně,
ať ze -- mě du -- ní, když do bo -- je jdem.
Vlast na -- še zkvé -- tá, dý -- chá -- me zas vol -- ně.
O mír ne -- pro -- sí -- me, my mír do -- bu -- dem.
}

accompaniment = \chordmode {
  bes2 | bes2 | es2 | bes2 |
  bes2 | bes2 | es2 | d2:7 |
  f2 | f2 | f2 | bes2 |
  bes2 | f4 bes4 | f2:7 | bes2 |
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
        <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
