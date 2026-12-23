\version "2.24.0"
\header {
        title = "Pochod fyskulturníků"
        poet = "El-Car"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 36.

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key c \major \tempo 4=116
a4 a8 b c a4. | g4 g8 b d4 g, |
a4 a8 b c4 b8 a | g4 g8 g g4 f |
\repeat volta 2 {
  e8 e4 fis8 g4 e | d g8 a b4 g |
  d4 a'8 b c( a) fis d |
}
\alternative {
  { g4 g8 g g4 f | }
  { g4 g8 g g4 g \bar "|." }
}
}

text = \lyricmode {
Po bo -- ku ce -- lé děl -- ni -- cké tří -- dy
na ces -- tu z~o -- troc -- tví hla -- du a bí -- dy
mla -- dí a smě -- lí spor -- tov -- ci ru -- dí
s~nad -- še -- ním v~srd -- ci a s~od -- va -- hou v~hru -- di
s~od -- va -- hou v~hru -- di.
}

accompaniment = \chordmode {
a2:m a8:m d4.:7 | g1 |
a2.:m d4:7 | g1 |
\repeat volta 2 {
  c1 | g1 | d1:7 |
}
\alternative {
  { g1 }
  { g1 }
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
