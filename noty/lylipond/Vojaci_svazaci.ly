\version "2.24.0"
\header {
        title = "Vojáci-svazáci"
        composer = "Edward Olearczyk"
        poet = "R. Stiller, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 218–219. Zde jen nápěv (horní hlas dvojhlasu).
% V taktu 5 je v tisku jen osminová pomlka (takt by měl 3¾ doby), doplněna tečka jako v obdobném taktu 1.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Vesele" 4=116
        \autoBeamOff
  \partial 16*5 d16 g8. a16 |
  b8. c'16 b4 r8. d16 g8. a16 | b4 b4 d'4 c'8. b16 | a4 gis8. a16 c'4 b4 |
  g2 r8. d16 g8. a16 | b8. c'16 b4 r8. d16 g8. a16 | b4 b4 d'4 cis'8. b16 |
  a4 fis8. g16 a4 e'4 | d'2. r4 \bar "||"
  \mark \markup \small \italic "Refrén"
  d4 d8. e16 fis8 d8 e8 fis8 | g4 g8. a16 b4 g4 |
  e4 e8. e16 e'8 d'8 c'8 b8 | a4 a4 a4 r4 |
  c'4 c'8. b16 a4 c'8 e'8 | d'4 d'8. c'16 b4 g4 |
  e4 e8. g16 fis8 d8 e8 fis8 | e4 b4 d'4 r4 |
  c'4 c'8. b16 a4 c'8 e'8 | d'4 d'8. c'16 b4 g4 |
  e4 e8. g16 fis8 c'8 b8 a8 | g4 g4 g8 r16 \bar "|."
}

text = \lyricmode {
  Vo -- já -- ci sva -- zá -- ci jen na mír my -- slí,
  tře -- ba -- že krok je -- jich ráz -- ně hřmí.
  Vždyť vši -- chni po -- spo -- lu od -- váž -- ně vy -- šli
  za krá -- sou zít -- řej -- ších klid -- ných dní.
  A -- le když tře -- ba bu -- de, když tře -- ba bu -- de,
  když bu -- de v~ne -- bez -- pe -- čí na -- še zem,
  po -- zved -- nou bo -- jov -- ně pra -- po -- ry ru -- dé,
  do bo -- je pů -- jdou ho -- ši z~Če Es Em.
  Po -- zved -- nou bo -- jov -- ně pra -- po -- ry ru -- dé,
  do bo -- je pů -- jdou ho -- ši z~Če Es Em.
}

accompaniment = \chordmode {
  \partial 16*5 s16*5 |
  g1 | g1 | d1:7 |
  g1 | g1 | g1 |
  d2. a4:7 | d1 |
  d1 | g1 |
  e1:7 | a1:m |
  a2:m d2:7 | g4 d4:7 g2 |
  a2:m d2:7 | g1 |
  a2:m d2:7 | g4 d4:7 g2 |
  a2:m d2:7 | g4 c4 g8.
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
