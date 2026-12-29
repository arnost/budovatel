\version "2.24.0"
\header {
        title = "Pojď, soudruhu, nám podej ruku"
        composer = "Sigizmund Kac"
        poet = "Anatolij Sofronov, český text Jelena Holečková"
}

% NÁVRH (necommitovat bez rozhodnutí): stejná píseň jako _pisne/Dej_ruku_ty_soudruhu_z_dali (jiný český text).
% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 21–22.
% Takt 7: tisk má ais' jako čtvrťovou notu (takt by měl o osminu víc), zapsáno jako osmina (shodně s AUS VN 2).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \major \tempo "Pochodem, energicky" 4=116
        \autoBeamOff
  e4. e8 e8 cis8 d8 fis8 | e4 a8. a16 a2 |
  b4. a8 gis8 gis8 fis8 gis8 | a4 e8. e16 e2 |
  e4. e8 e8 cis8 d8 fis8 | e4 a8. a16 a2 |
  gis8. gis16 gis4~ gis8 ais8 gis8. dis16 | gis2~ gis8 r8 e4 \bar "||"
  \key c \major
  \textMark \markup \italic "Refrén"
  a4 a8. a16 a4 a8. a16 | a4 a4 r4 a4 |
  g4 g8. g16 g4 g8. a16 | e2~ e8 r8 r8 e8 |
  f4 d8. f16 g4. g8 | g4 e8. c16 a4 r8 a8 |
  b4 b4~ b8 b8 b8. b16 | b2. e4 |
  c'4 c'8. c'16 c'4 c'8. c'16 | c'4 c'4 r4 d'4 |
  e'8. e16 e4~ e8 e8 e8. e16 | a2~ a8 r8 r4 \bar "|."
}

text = \lyricmode {
Krá -- čí jed -- ním kro -- kem sou -- druž -- ský voj,
má -- me je -- den cíl i prá -- ci i boj,
mír, na věč -- né ča -- sy mír vy -- sta -- vět,
lid -- ské prá -- ce jas -- ný květ.
Pojď, sou -- dru -- hu, nám po -- dej ru -- ku,
i v~dál -- ce ty stůj ve -- dle nás!
Již nic ne -- zru -- ší, již nic ne -- zkru -- ší
náš moc -- ný a pev -- ný svaz!
Pojď, sou -- dru -- hu, nám po -- dej ru -- ku,
nic ne -- zru -- ší náš pev -- ný svaz!
}

accompaniment = \chordmode {
  a2 d2 | a1 | e1:7 | a1 |
  a2 d2 | a1 | cis2 gis2 | cis2:7 e2:7 |
  a2:m d2:m | a1:m | g1 | c1 |
  d2:m c2 | c2 f2 | d1:m | e1:7 |
  a1:m | f1 | e1:7 | a1:m |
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
