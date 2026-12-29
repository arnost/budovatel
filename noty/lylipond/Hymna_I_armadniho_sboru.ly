\version "2.24.0"
\header {
        title = "Hymna I. armádního sboru"
        composer = "autor hudby neznámý"
        poet = "Shevqet Musaraj, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \minor \tempo 4=100
\partial 8 a,8 |
d8. e16 f8. e16 | d4 d8 \breathe a,8 |
d8. e16 f8. g16 | a4 a8 a8 | d'8. a16 a8. bes16 |
a4 g8 \breathe f8 | e8. g16 f8. g16 | a4 a8 a,8 |
d8. e16 f8. e16 | d4 d8 \breathe a,8 | d8. e16 f8. g16 |
a4 a8 a8 | d'8. a16 a8. bes16 | g4 g8 f8 |
e8. g16 f8. e16 | d4 d8 d'8 | d'8. d'16 d'8. d'16 |
d'4 bes8 bes8 | a8. g16 f8. g16 | a4 a8 a8 |
a8. a16 a8. a16 | f'4 e'8. d'16 | cis'8. d'16 e'8. cis'16 |
d'4 d'8 d8 | d8. d16 d8. d16 | f4 f8 \breathe f8 |
g8. a16 bes8. g16 | a4~ a8 \breathe a8 | a8. a16 a8. bes16 |
a4 g8 f8 | e8. g16 f8. e16 | d4~ d8 d'8 |
\repeat volta 2 {
  d'8. d'16 d'8. d'16 | f'4 f'8 f'8 | e'8. d'16 cis'8. d'16 |
  e'4~ e'8 \breathe e'8 | e'8. f'16 g'8. f'16 | e'4 d'8. cis'16 |
  d'8. d'16 e'8. cis'16 |
  }
\alternative {
  { d'4~ d'8 \breathe d'8 | }
  { d'4~ d'8 \bar "|." }
  }
}

text = \lyricmode {
Již pra -- po -- ry výš vla -- jí,
vře pů -- da Al -- bá -- ni -- e,
lid se zbra -- ní se há -- jí
a pou -- ta od -- ha -- zu -- je.
A hro -- by pad -- lých v~bo -- ji
se štěs -- tím o -- tví -- ra -- jí,
svo -- bo -- dy hvě -- zdy v~ro -- ji
až do měst do -- pa -- da -- jí.
Se svý -- mi di -- vi -- se -- mi
nad oh -- něm me -- zi dě -- ly
jak o -- br ros -- te v~ze -- mi
ar -- má -- dní sbor náš skvě -- lý.
A ne -- bo -- jí se smr -- ti,
když za -- čne ú -- to -- čit
a ne -- pří -- te -- le zdr -- tí
a o -- svo -- bo -- dí lid.
Vpřed, ar -- mád -- ní náš sbo -- re,
ať zhy -- ne ne -- pří -- tel.
Již no -- vá Al -- bá -- ni -- e
se ro -- dí v~bou -- ři děl.
Vpřed děl.
}

accompaniment = \chordmode {
d8:m
d2:m d2:m d2:m d2:m d4..:m g16:m
d2:m g2:m a2:7 d2:m d2:m d2:m
d2:m d2:m d2:m a2:7 d2:m bes2
bes2 f2 f2 a2 d2:m a2:7
d2:m d2:m d2:m c2:7 f2 f2
d2:m a2:7 d2:m
\repeat volta 2 {
d2:m d2:m a2:7 a2:7 a2:7 a2:7 d4:m a4:7
}
\alternative {
  { d2:m }
  { d4.:m }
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
