\version "2.24.0"
\header {
        title = "Vpřed"
        composer = "H. Koch"
        poet = "W. Dehmel, český text F. Petřík"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 264–265.
% V tisku dvojhlas a basová osnova (předznamenání 3/4 2/4, takty se střídají); zde jen horní (melodický) hlas.
% Tisk nemá slovní označení tempa.

melody = \fixed c' {
        \clef treble
        \time 3/4 \key bes \major \tempo 4=100
        \autoBeamOff
  \partial 4 f8. f16 |
  g4 f bes8. c'16 | d'4 bes es'~ | \time 2/4 es'8 d' c' d' |
  \time 3/4 bes2 f8. f16 | g4 f bes8. c'16 | d'4 bes es'~ | \time 2/4 es'8 d' c' bes |
  \time 3/4 c'4 \breathe f'4.^\markup { \italic "Refrén" } es'8 |
  d'8 f' es' d' c' f | bes8 bes es'4 d' | c'2 f8. f16 |
  bes4 d' f'~ | \time 2/4 f'8 es' d' c' | \time 3/4 bes8 c' d'4 c' | bes2 \bar "|."
}

text = \lyricmode {
Z_těs -- né pří -- to -- mno -- sti jde -- me, vy -- ra -- zí -- me vpřed.
O -- či k_zí -- třkům o -- brá -- ce -- né, skon -- čil vče -- rej -- šek:
Ku -- pře -- du jdem od -- ho -- dlá -- ni, vstup do na -- šich řad,
no -- vý lep -- ší ži -- vot s_ná -- mi pojď -- te do -- bý -- vat.
}

accompaniment = \chordmode {
  \partial 4 bes4 |
  es4 bes4 bes8. f16 | bes2 es4 | es8 d8:m c8:m d8:m |
  bes2. | es4 bes4 bes8. f16 | bes2 es4 | es8 g8:m7 c4:m7 |
  f4 g4.:m7 f8:7 |
  bes4 f4:7 f4 | bes4 es2 | f2:7 g8.:m7 bes16 |
  bes4 g4:m c4:m7 | c8:m7 c8:m es8:maj7 c8:m | bes8 f8:7 bes4 f4:7 | bes2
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
