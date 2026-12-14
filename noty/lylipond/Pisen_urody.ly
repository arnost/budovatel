\version "2.24.0"
\header {
        title = "Píseň úrody"
        subtitle = "Урожайная песня – z filmu Kubánští kozáci"
        composer = "Isaak Dunajevskij"
        poet = "český text Pavel Kohout"
}

melody =  \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Živě, vesele" 4=120
R1*6 |
\repeat volta 2 {
  c'4 e' b e' | a4. b8 c'4 a | d'4. c'8 b d' a d' |
  g4 g'8 f' e' g' d'4 | c'4 e' b e' | a4. b8 c'4 a |
  d'4 a b8 b a g | c'2~ c'8 r c' d' | e'4 e' d' c' |
  b4 e r e8 e | a4 a g f | e2~ e8 r c' d' |
  f'4 e' d' c' | b4 e r e8 e | a4 b c' d' |
  e'2~ e'8 r d'^"Refrén" e' | f'8 r r4 r8 f' e' d' | c'8 r r4 r8 c' b c' |
  d'4 a8 c' b4 g | c'4 c' r g8[( bes]) | a4 f' e' d' |
  c'4 e' b( a) | g4 a b g | a2 a |
  R1*2 |
}
\alternative {
  { R1*4 | }
  { g'1 | g'4 r r2 | g'1~ | g'1 | g'4 r r2 \bar "|." }
}
}

text = \lyricmode {
\set stanza = "1."
Po ře -- ce, ře -- ce Ku -- bá -- ni zpí -- va -- jí -- cí vl -- ny jdou,
ech ty vl -- ny jdou!
Ši -- ro -- ké ku -- baň -- ské plá -- ně zlát -- nou svě -- ží ú -- ro -- dou! __
Sýp -- ky ne -- pos -- ta -- čí zce -- la, ko -- lik kla -- sů bu -- de v_nich, __
však nám ří -- ká ze -- mě ce -- lá: „mist -- ři skli -- zní kol -- choz -- ních!“ __
Bo -- ha -- tá je ú -- ro -- da, teď kol -- choz -- ní při -- šla na -- še chví -- le,
ej, __ když nám ze -- mě zr -- no dá, __ bu -- dou chle -- by bí -- lé!
Slá -- va! Slá -- va!
}

textR = \lyricmode {
По ре -- ке, ре -- ке Ку -- ба -- ни за вол -- ной вол -- на бе -- жит,
ех вол -- на бе -- жит!
Зо -- ло -- тис -- ты -- ми хле -- ба -- ми степь ку -- бан -- ска -- я шу -- мит! __
Знать ре -- ши -- ли мы не -- да -- ром, хле -- бо -- ро -- бы мас -- те -- ра, __
чтоб ло -- ми -- ли -- ся ам -- ба -- ры от ку -- бан -- ско -- го до -- бра! __
У -- би -- рай, да на -- гру -- жай, да вы -- гру -- жай, на -- сту -- пи -- ли сро -- ки,
ех, __ у -- ро -- жай, наш у -- ро -- жай, __ у -- ро -- жай вы -- со -- кий!
У -- ро -- жай! __ _
}

accompaniment = \chordmode {
c1 | c | es | es | c | c |
\repeat volta 2 {
  c2 e | a1:m | d:m |
  g1:7 | c2 e | a1:m |
  d2:m g:7 | c1 | e |
  e1 | a:m | e2. d4:m |
  d1:m | e | a4:m g f2 |
  e1 | d2:m g:7 | c1 |
  d2:m g:7 | c1 | c4 d:m e:m6 g:7 |
  c1 | g4:7 d:m g2:7 | c1 |
  c1 | c |
}
\alternative {
  { es1 | es | c | c | }
  { es1 | c | c | c | c | }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textR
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
