\version "2.24.0"
\header {
        title = "Padlý partyzán"
        subtitle = "albánská partyzánská"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 417. Albánský autor neznámý.

melody =  \relative c'' {
        \clef treble
        \time 2/4 \key g \major \tempo "Ne příliš pomalu" 4=76
        \autoBeamOff
  \partial 4 g8 b |
  \repeat volta 2 {
    d4. d8 | e8 e d d | c4 b~ |
  }
  \alternative {
    { b8 r g b | }
    { b8\repeatTie r g4 | }
  }
  \repeat volta 2 {
    e'2 | f!4 e | d4. e8 | f!8. e16 g8. f16 |
  }
  \alternative {
    { e4 d~ | d8 r g,4 | }
    { e'4 d~ | d8 r \bar "|." }
  }
}

text = \lyricmode {
Ros -- tou mrač -- na, o -- blo -- ha se chmu -- ří.
Ros -- tou ří.
A tam v~ho -- rách pad -- lý ji -- noch puš -- ku sví -- rá.
A sví -- rá.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 2 {
    g2 | g4 d | d4 g |
  }
  \alternative {
    { g2 | }
    { g2 | }
  }
  \repeat volta 2 {
    c2 | c2 | g2:7 | g2:7 |
  }
  \alternative {
    { d4 g | g2 | }
    { d4 g | g4 }
  }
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
