\version "2.24.0"
\header {
        title = "Jarní"
        composer = "Al. Manole"
        poet = "G. Talaz, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 320–321.
% V tisku sbor s klavírní osnovou. Text nese střídavě horní a spodní osnova:
% t. 1–2 („Vzchází jaro v našem kraji“) a t. 11–13 („zpěv hlaholí, když jdem do polí
% svou úrodu sít, lán“) zpívají muži (spodní osnova, horní hlas, v t. 11 spodní hlas),
% jinde horní hlas horní osnovy. Vynechány doprovodné hlasy („Hej!“, „Ó hej, lán“,
% „My vzhůru jdeme, vzhůru jdeme se zpěvem“).
% T. 17: na 1. době zpívá text („bráz-“) jen spodní ženský hlas (e'), horní nastupuje na 2. době.

melody = {
        \clef bass
        \time 4/4 \key g \major \tempo "Allegro" 4=126
        \autoBeamOff
  d'8 r8 d'8 r8 d'8 r8 cis'8 r8 | d'8( e') f'4 e'8( d') c'8( b) |
  \clef treble
  b'4. d''8 c''4 b'8( a') | g'4 a'8( b') a'8( g') d'4 |
  b'4. d''8 c''8( b') a'4 | g'4 a'8( b') a'4 d''4 |
  d''4. f''8 e''4 d''8( c'') | b'8( a') b'8( c'') d''2 |
  d''4. f''8 e''4 d''8( c'') | b'8( g') a'8( fis') g'4 r8 fis'8 |
  \clef bass
  g4 e8. e16 b4. b8 | a4 b8. c'16 b4. b8 | d'4 c'8. b16 a4. c'8 |
  \clef treble
  b'4 b'8 b'8 e'4 r4 | e''4. e''8 d''8( c'') b'8( a') | g'4 a'4 b'8 b'4. |
  e'4 c''4~ c''8 e''8 d''8( c'') | b'4 dis''4 e''8 e''4.\fermata \bar "|."
}

text = \lyricmode {
Vzchá -- zí ja -- ro v_na -- šem kra -- ji,
vzchá -- zí ja -- ro v_na -- šem kra -- ji,
há -- je, po -- le pro -- ci -- ta -- jí.
Vzhů -- ru jde -- me se zpě -- vem,
svor -- ně ob -- dě -- lá -- vat zem.
Náš zpěv hla -- ho -- lí, když jdem do po -- lí
svou ú -- ro -- du sít, lán pšen -- ky a žit.
Bráz -- du k_bráz -- dě trak -- tor o -- rá,
bráz -- du k_bráz -- dě trak -- tor o -- rá.
}

accompaniment = \chordmode {
  g2. a4:7 | g1:7 |
  g2 d2:7 | g4 d2:7 g4 | g2 d2:7 | g4 a4:7 d2 |
  g2 c2 | g1 | g2 c2 | g4 d4:7 c4 c8 b8:7 |
  e1:m | e1:m | e1:m |
  b2:7 e2:m | c2 d2:7 | g4 d4 g2 |
  c2 d2:7 | g4 b4:7 b8:7 e4.:m |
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
