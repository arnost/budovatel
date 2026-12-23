\version "2.24.0"
\header {
        title = "My jsme hoši"
        poet = "V. Křemen"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 35.

melody =  \relative c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Rázně" 4=116
\partial 4 d8 d |
d4 b' | r d8 c | b4 d, | r b'8 c |
b4 a | e fis | g2~ | g4 d8 d |
d4 b' | r d8 c | b4 d, | r b'8 c |
b4 a | e fis | g2~ | g4 fis8 g |
b4 a | r g8 a | g4 fis | r a8 d |
fis4 e | b cis | d2~ | d4 d,8 d |
\repeat volta 2 {
  d4 b' | r d8 c | b4 d, | r b'8 c |
  b4 a | e fis |
}
\alternative {
  { g2~ | g4 d8 d | }
  { g2~ | g4 r \bar "|." }
}
}

text = \lyricmode {
My jsme ho -- ši pev -- né vů -- le
ja -- ko dub ten sta -- le -- tý; __
svě -- žest, bys -- trost vždy -- cky bý -- vá u nás,
ho -- chů z~jed -- no -- ty. __
Ráz -- ným kro -- kem, hla -- vu vzpří -- ma,
krá -- čí -- me v~mír ži -- vo -- ta. __
Pryč s~ty -- ra -- ny hes -- lo na -- še,
jež hří -- má -- me do svě -- ta. __
Pryč s~ty -- ta. __
}

accompaniment = \chordmode {
\partial 4 r4 |
g2 g g g
d:7 d:7 g g
g g g g
d:7 d:7 g g
a:7 a:7 d d
e:m a:7 d d
\repeat volta 2 {
  g2 g g g
  d:7 d:7
}
\alternative {
  { g2 g }
  { g2 g }
}
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
