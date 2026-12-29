\version "2.24.0"
\header {
        title = "Píseň jednoty"
        composer = "André Asriel"
        poet = "Herbert Keller, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 266–267.
% V tisku sólo, pak sbor v akordech; střední díl („Nikdo nikdy…“) pro soprán a alt (alt s vlastním textem)
% s tenory a basy. Zde jen melodie (sólo a horní hlas sboru / soprán).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=116
        \autoBeamOff
  a4^"Solo" e c'8. b16 a8 gis | a4 e r2 |
  a4 c' b8. a16 g8 fis | g2 r2 |
  bes4. bes8 a g f e | a4 f e d |
  e4 g a4. b8 | g4 g^"Sbor" a b |
  c'4-> g r2 | c'4-> g r2 |
  c'4 g a8. g16 a8 b | c'4 g c' d' |
  e'4 c' d' d' | c'2 r2 |
  c'4 g a8. g16 a8 b | c'4 g e' d'8 c' |
  b4 g a a | g2 r2 \bar "||"
  bes4 bes bes a8 g | a4 c' c' a |
  g4 g g f8 e | f4 c r2 |
  a4 c' c' b!8 a | b4 d' d' b |
  a4 d e fis | g4 g a b |
  c'4-> g r2 | c'4-> g r2 |
  c'4 g a8. g16 a8 b | c'4 g c' d' |
  e'4 c' d' d' | c'4 r r2 \bar "|."
}

text = \lyricmode {
Ná -- ro -- dy nechť přá -- te -- lí se,
ce -- lým svě -- tem hla -- ho -- lí;
přá -- tel -- ství chce kaž -- dý do -- brý člo -- věk,
ať je kde -- ko -- li.
Přá -- tel -- ství ze -- mí, stá -- tů,
po -- da -- ří se vy -- bo -- jo -- vat, když se pev -- ně se -- mkne -- me.
Zpí -- vej, vla -- sti na -- še no -- vá, pra -- po -- ry mí -- ru zved -- ně -- me!
Ni -- kdo ni -- kdy už dět -- ský spá -- nek ne -- smí bom -- ba -- mi pla -- šit.
Na přá -- tel -- ství dnes pří -- sa -- há -- me, ať nám stme -- lí ze -- mi na -- ši.
Mů -- žem, pů -- jdem
přá -- tel -- ství si vy -- bo -- jo -- vat, když se pev -- ně sem -- kne -- me.
}

accompaniment = \chordmode {
  a2:m b4 e4:7 | a1:m |
  a2:m d2:7 | g1 |
  g2:m a2:7 | d1:m |
  a2:m d2:7 | g1 |
  c1 | c1 |
  c2 f4 g4:7 | c2 a4:m d4:dim |
  c4 a4:m d4:m g4 | c1 |
  c2 f4 g4:7 | c2. f4:7 |
  g2 a4:m d4 | g1 |
  bes1 | f1 |
  g2:m c2:7 | f1 |
  a2:m d2:7 | g1 |
  a4:m d2.:7 | g4 g2.:7 |
  c1 | c1 |
  c2 f4 g4:7 | c2 a4:m d4:dim |
  c4 a4:m d4:m g4 | c1 |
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
