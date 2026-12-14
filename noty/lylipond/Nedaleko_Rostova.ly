\version "2.24.0"
\header {
        title = "Nedaleko Rostova"
        subtitle = "Ruská lidová"
        composer = "úprava Anatolij Novikov"
        poet = "český text Miroslav Kroh"
}

melody =  \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Volně" 4=72
        \slurDotted
r2. fis8.^"1. solo" e16 |
\repeat volta 5 {
  d4 b, a4. g8 | fis4 b, r b8. b16 | a4 a, b4 a8( g) | fis2 r4 e8^"2. soli" fis |
  d'4 cis' b a | \slurSolid g8[( a]) b2 a8 g | fis4. e8 g4 fis | b2. e8^"Všichni" fis |
  d'4 cis' b a | g8[( a]) b2 a8 g | fis4. e8 g4 fis | b2. fis8^"1. solo" e |
}
}

text = \lyricmode {
\set stanza = "1."
Tam na Don -- ci v_ran -- ní pá -- ře, tam kde le -- ží Ros --
\set ignoreMelismata = ##t tov bí -- \unset ignoreMelismata lý,
tam mla -- dé -- ho par -- ty -- zá -- na zrád -- ní vra -- zi za -- bi -- li.
Tam mla -- dé -- ho par -- ty -- zá -- na zrád -- ní vra -- zi za -- bi -- li!
\set stanza = "2." Na "ste-"
}

textB = \lyricmode {
\repeat unfold 2 { \skip 1 }
pi, kde ro -- sa le -- ží, kde je ml -- ha tesk -- li -- vá,
ra -- ně -- ný bo -- jov -- ník pa -- dá, ve smr -- ti se us -- mí -- vá.
Ra -- ně -- ný bo -- jov -- ník pa -- dá, ve smr -- ti se us -- mí -- vá.
\set stanza = "3." Na mé
}

accompaniment = \chordmode {
b2.:m b4:m |
\repeat volta 5 {
  b2:m e:m | b2.:m g4 | d2/a a:7 | d2. fis4 |
  b2:m g4 b:7 | e2.:m a4:7 | d4. e8:m fis2:7 | b2.:m fis4 |
  b4:m fis g b:7 | e2:m a:7 | d4. e8:m fis2:7 | b1:m |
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
          \new Lyrics \lyricsto "one" \textB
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
