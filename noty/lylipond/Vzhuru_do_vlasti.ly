\version "2.24.0"
\header {
        title = "Vzhůru do vlasti"
        composer = "Aleksander Barchacz"
        poet = "Leon Pasternak, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 194–195 (skladatel vytištěn jako „A. Bachacz“).
% Tisk je dvojhlasý, zapsán horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 8 a,8 |
  d4 d8. cis16 b,8[( cis8]) d8 e8 | fis4 fis8. e16 d8[( e8]) fis8 g8 |
  a4 a8. a16 b8 a8 g8 fis8 | e4 b,4 r4 b,4 |
  g4 g8. fis16 e4 fis8. g16 | a4 fis8. e16 d4 cis8. b,16 |
  e4 e8. e16 e4 fis8. gis16 | a2 a4 r8 a8 |
  c'4 c'8. bes16 a4 g8. f16 | g4 a8. g16 f4 r8 f8 |
  a4 a8. g16 f4 e8. d16 | e2 r4 r8 a,8 |
  d4 e8. fis16 g4 fis8. e16 | a4 b8. cis'16 d'4.. b16 |
  e'4 cis'8. a16 b4 cis'8. b16 | a2 r4 r8 a8^\markup \italic "Refrén" |
  a4. fis8 d4 b4 | fis2 a4 a4 | a4. fis8 d4 e4 | fis4 d4 r4 fis4 |
  e4. fis8 g8 a8 b8 cis'8 | d'2 a4 d'4 | cis'4 b4 e4 b4 | a2~ a8 r8 a4 |
  d'4. d'8 d'4 c'4 | b4( cis'!4) d'4 b4 | a4 d'4 a4 g4 | fis2~ fis8 r8 a4 |
  b4. b8 cis'4. cis'8 | d'4 a4 r4 b8 g8 | fis4 a4 g4 e4 | a2~ a8 r8 a4 |
  b4. b8 cis'4. cis'8 | d'4 a4 r4 b8 g8 | fis4 a4 g4 e4 | d2~ d4 r8 \bar "|."
}

text = \lyricmode {
Jak leh -- ká dnes ú -- tra -- pa kaž -- dá nám zdá se, už
ne -- my -- slíš na vá -- leč -- né hrů -- zy. Vždyť
do Pol -- ska, vo -- já -- ku, vra -- cíš se za -- se a
při -- ná -- šíš svo -- bo -- dy rů -- ži. Už
vě -- tru van v~ko -- ru -- nách zná -- mý má tón a
srd -- ce ti bi -- je jak zvon. Už
blíz -- ký je vlas -- ti tvé pos -- vát -- ný práh, v~boj,
ku -- pře -- du, ať zhy -- ne vrah! My
táh -- ne -- me sou -- ší, my plu -- jem o -- ce -- á -- nem a
blíž jsme vlas -- ti s~kaž -- dým rá -- nem, ať v~ces -- tě co -- ko --
liv. Už zá -- hy u -- cí -- tí -- me dech
na -- šich měst a niv, neb Pol -- sko ne -- za -- hy -- ne,
je -- li pol -- ský vo -- ják živ. Neb Pol -- sko ne -- za -- hy -- ne,
je -- li pol -- ský vo -- ják živ.
}

accompaniment = \chordmode {
  \partial 8 s8 |
  d4 fis4 b2:m | fis2 b2:m | d2 b2:7 | e1:m |
  e2:m a2 | d2 g2 | e2:m a4 e4:7 | a1 |
  f4 c4:7 f2 | g4 c4:7 f2 | d2:m g2:7 | a1 |
  d2 g4 e4:7 | a2 d2 | e4 a4 e2:7 | a1 |
  d2. g4 | d2. a4:aug | d2. a4 | d1 |
  a1 | d1 | a4 b4:7 e2 | a1 |
  d1 | g4 a4 d4 g4 | d4 cis4:7 fis4:m a4:7 | d1 |
  e2:m a2 | d2. g4 | d2 e2:m | a1:7 |
  e2:m a2:7 | d2. g4 | d4 e4:m a2 | d2..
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
