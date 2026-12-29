\version "2.24.0"
\header {
        title = "Puška – dobrá družka"
        composer = "Mircea Alexe"
        poet = "Mircea Radina, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 330–331.
% V tisku vícehlas (melodie nahoře, pod ní akordy), zde jen horní hlas.
% Akordová značka 1. taktu je v tisku „c“, zjevně tisková chyba za „e“ (e moll).

melody = \fixed c' {
        \clef treble
        \time 2/4 \key e \minor \tempo "Rychle" 4=126
        \autoBeamOff
  e8 fis g b | a4. g8 | fis8 e4.~ | e2 |
  b8 cis' d' fis' | e'4. d'8 | cis'8 b4.~ | b2 |
  a8 b c' e' | d'8 c' b a | d'8 g a a | g8 fis e d |
  g4. a8 | b8 c' d' e' | b2~ | b4. r8 |
  a8 b c' e' | d'8 c' b a | d'8 g a a | g8 fis e d |
  g4. a8 | b8 b g g | e2~ | e4 r4 \bar "|."
}

text = \lyricmode {
  S~do -- bře slou -- ží -- cí mi puš -- kou, __
  v~bo -- ji nej -- mi -- lej -- ší druž -- kou __
  stře -- žím čá -- ru na -- šich hra -- nic.
  Puš -- ka ne -- tí -- ží mě pra -- nic,
  po ho -- rách s~ní pro -- cho -- dím, __
  ať je hez -- ky ne -- bo ne -- ní,
  ať se všich -- ni čer -- ti že -- ní,
  s~puš -- kou na po -- me -- zí bdím. __
}

accompaniment = \chordmode {
  e2:m | a2:m | a4:7 e4:m | e2:m |
  b2:m | e2:m | fis4:7 b4:m | b2:m |
  a2:m | d2:7 | g4 d4 | g2 |
  g2 | e2:m | e2:m | e4.:m e8:7 |
  a2:m | d2 | g4 d4 | g2 |
  g4. d8 | b2:7 | e2:m | e2:m |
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
