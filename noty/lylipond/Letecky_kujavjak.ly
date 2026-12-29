\version "2.24.0"
\header {
        title = "Letecký kujavjak"
        composer = "S. Wysocki"
        poet = "Krzysztof Gruszczyński, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 212–213. Refrén v tisku dvojhlasně, zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \time 3/4 \key g \major \tempo "Svižně" 4=132
        \autoBeamOff
  g4\p b8 a g d | fis8. g16 a8 b c' a | fis4 a8 g fis b, | e8. fis16 g8 a b e |
  c'4 e'8 d' c' e' | d'8. c'16 b8 c' d' b | c'8. b16 a4 c' | b4 d' r |
  c'4 e'8 d' c' e' | d'8. c'16 b8 c' d' b | a8. g16 fis4 b, | g4 e r \bar "||"
  d8.\f^\markup \italic "Refrén" d16 fis4 a | b8. ais16 b4 g | a8. b16 c'4 a | d'8. cis'16 d'4 dis' |
  e'8. dis'16 e'4. c'8 | d'8. cis'16 d'4. b8 | c'8 d' c' b a c' | e'4 d' r |
  e'8. dis'16 e'4. c'8 | d'8. cis'16 d'4. b8 | d'8 e' d' c' b a | b4 g r \bar "|."
}

text = \lyricmode {
  Mi -- nu -- lo ja -- ro, lé -- to, zim -- ní slo -- ta,
  Ha -- nič -- ka mys -- lí stá -- le na pi -- lo -- ta,
  do ne -- be oč -- ka tak se za -- hle -- dě -- la,
  že jí zblan -- kyt -- ně -- la,
  do ne -- be oč -- ka tak se za -- hle -- dě -- la,
  že jí zblan -- kyt -- ně -- la.
  Já na ze -- mi, ty ve výš -- kách, a -- le jen co při -- vřu víč -- ka,
  hned tě mám jak na ob -- ráz -- ku, v~mra -- cích vo -- zíš na -- ši lás -- ku.
  Hned tě mám jak na ob -- ráz -- ku, v~mra -- cích vo -- zíš na -- ši lás -- ku.
}

accompaniment = \chordmode {
  g2. | d2. | b2.:7 | e2.:m |
  c2. | g2. | d2.:7 | g2. |
  c2. | g2. | b2.:7 | e2.:m |
  d2. | g2. | d2. | g2 g4:aug |
  a4:m d2:7 | g2. | d2. | g2. |
  d2.:7 | g2. | d2.:7 | g2. |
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
