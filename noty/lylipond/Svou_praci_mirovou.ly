\version "2.24.0"
\header {
        title = "Svou prací mírovou"
        composer = "Rudolf Maros"
        poet = "András Bajcza, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 374–375.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key g \minor \tempo "Pochodem" 4=112
        \autoBeamOff
  c'4 c'8 bes g4 g8 bes | c'4 d'8 c' bes4 es8 f |
  g4 aes g8 f es d | c2 r2 |
  c'4 c'8 bes g4 g8 bes | c'4 d'8 c' bes4 g8 a |
  bes4 c' d'8 c' bes c' | g2 r4 g4 |
  es'2 d'4 c'8 bes | d'4 c'8 bes c'4 g |
  bes4 c' g f | bes8 c' d' c' g4 r4 |
  c'4 c'8 bes g4 g8 bes | c'4 d'8 c' bes4 es8 f |
  g4 aes g8 f es d | c2 r2 \bar "|."
}

text = \lyricmode {
  Svou pra -- cí mí -- ro -- vou v~díl -- nách a druž -- stvech si
  no -- vý ži -- vot bu -- du -- jem.
  Dík ru -- kám děl -- ni -- ckým, dík mla -- dým srd -- cím je
  skut -- kem to, co by -- lo snem.
  Ať prá -- ce u nás pul -- su -- je prud -- ce,
  do krá -- sy ať kve -- te na -- še zem.
  Svým dí -- lem mí -- ro -- vým v~druž -- stvech a díl -- nách si
  no -- vý ži -- vot bu -- du -- jem.
}

accompaniment = \chordmode {
  c2:m es2 | aes2 es2 |
  c4:m aes4 g2:7 | c1:m |
  f2:m c2:m | aes2 es2 |
  es4 aes4 d2:7 | g1:m |
  c2:m g2:m | d2.:7 g4:m |
  bes2 es2 | d2:7 g2:m |
  c2:m es2 | aes2 es2 |
  c4:m aes4 g2 | c1:m |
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
