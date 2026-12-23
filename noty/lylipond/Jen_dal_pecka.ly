\version "2.24.0"
\header {
        title = "Jen dál"
        poet = "Josef Boleslav Pecka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 29 („Autor nápěvu neznám“); tempo v tisku neoznačeno.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major
        \once \omit Score.MetronomeMark \tempo 4=100
  \repeat volta 2 {
    d4. d8 fis4 g | a2. a4 | b a g b | a4 r r2 |
    b4 a g d | d2 fis4 r | e g fis e | d2 r2 |
  }
  \repeat volta 2 {
    d2 fis | a1 | b4 a g b | a4 r r2 |
    b4 a g d | d2 fis | e4. g8 fis4 e | d2. r4 |
  }
}

text = \lyricmode {
\set stanza = "1."
Pří -- ro -- da nám ká -- že,
ne -- tr -- pě -- ti hlad,
hoj, též vzhů -- ru pa -- že,
slav -- me je -- ho pád.
Dál! dál! dál!
S~hes -- lem po -- kro -- ku,
nech -- ce -- me víc pá -- nů,
a -- ni o -- tro -- ků.
}

textB = \lyricmode {
Pěj -- me pí -- seň bí -- dy
sob -- cům na po -- strach,
ať se s~ces -- ty kli -- dí,
než -- li kles -- nou v~prach.
}

accompaniment = \chordmode {
  \repeat volta 2 { d1 | d | g | d | g | d | a:7 | d | }
  \repeat volta 2 { d1 | d | g | d | g | d | a:7 | d | }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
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
