\version "2.24.0"
\header {
        title = "Píseň vojáka"
        composer = "Vasile Popovici"
        poet = "Radu Boureanu, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 325–327.
% V tisku dvojhlas, v refrénu s basovou osnovou; zde jen horní (melodický) hlas.
% T. 8: horní hlas drží „náš“ (d''), opakované „prapor“ z textu pod notami zpívá jen spodní hlas.

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 4 d''4 |
  g'4 b'4 a'4. c''8 | b'8. a'16 g'8 fis'8 g'4 d''4 |
  b'8 b'8 a'8 b'8 c''8 a'8 d''8 c''8 | b'4 c''8. c''16 d''8 r8 d''4 |
  g''4 f''4 e''4. d''8 | e''8. d''16 c''8 b'8 a'4 e''4 |
  d''8 d''8 d''8 b'8 a'8 a'8 b'8 cis''8 | d''2~ d''8 r8 d''4 |
  g''4 f''4 e''4. d''8 | e''8. d''16 c''8 b'8 a'4 e''4 |
  d''8 d''8 d''8 g'8 a'8. a'16 g'8 fis'8 | e'2~ e'8 r8 d'4^\markup { \italic "Refrén" } |
  b'4 a'4 g'4 b'4 | d''4 c''4 b'8. a'16 b'8 e'8 |
  g'4 fis'4 e'4 g'4 | b'4 a'4 g'8. fis'16 g'8 g'8 |
  a'8. a'16 a'8 a'8 a'8 d'8 d''8. c''16 | b'2~ b'8 r8 b'4 |
  cis''8. cis''16 cis''8 cis''8 cis''8 fis'8 fis''8. e''16 | d''2~ d''8 r8 b'4 |
  e''8. b'16 b'8 c''8 b'8. a'16 g'8 fis'8 | g'4 a'8.~ a'16 b'4 b'4 |
  e''8. b'16 b'8 c''8 b'8. a'16 g'8 b'8 | e''2~ e''8 r8 \bar "|."
}

text = \lyricmode {
Svou puš -- ku sví -- rám, věr -- ně dr -- žím stráž
a před ci -- zá -- ky chrá -- ním rod -- nou zem, rod -- nou zem.
Jak ptá -- ci vzlét -- ly pís -- ně nad kra -- jem,
jak pozd -- rav mí -- ru za -- vlál pra -- por, náš. __
Jak ptá -- ci vzlét -- ly pís -- ně nad kra -- jem,
jak pozd -- rav mí -- ru za -- vlál pra -- por náš. __
Své rod -- né stra -- ny my jsme vo -- já -- ci,
je na -- ším ští -- tem, pěs -- tí ú -- der -- nou,
my dob -- ře o -- chra -- ňu -- jem ze -- mi svou, __
my dob -- ře o -- chra -- ňu -- jem ze -- mi svou. __
Nám da -- la svo -- bo -- du a prá -- vo na prá -- ci,
svo -- bo -- du da -- la, prá -- vo na prá -- ci. __
}

accompaniment = \chordmode {
  \partial 4 s4 |
  g2 d2:7 | g2. d4 |
  g2 d2:7 | g4 d4 g4 d4:7 |
  g2 c4. g8 | c4. e8:7 a2:m |
  g2 a2:7 | d1 |
  g2 c4. g8:7 | c4. e8:7 a2:m |
  g2 b2:7 | e2.:m d4 |
  g1 | g1 | c1 | g4 b4:7 e2:m |
  d1:7 | g1 | fis2.:7 b4 | e2.:m b4:7 |
  e2:m b2:7 | e4:m d4:7 g4 b4:7 |
  e2:m b2:7 | e2.:m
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
