\version "2.24.0"
\header {
        title = "Píseň práce"
        composer = "E. Stroiński"
        poet = "český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 207.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=116
        \autoBeamOff
  g4 e8. d16 c2 | f4 f8. a16 g4 g | a4 a8 b c'4 b8[ a] | g2 e |
  d4 d8 e f4 d | e4 e8 f g2 | fis4 fis8. g16 a4. b8 | a2 g4 g |
  \repeat volta 2 {
    c'4. c'8 b4 a | g2 r | a4 a8 b c'4 d' | e'2 b |
    f'4 f'8. e'16 d'4 g | e'2 r4 r8 e' | f'4. d'8 c'4 b |
  }
  \alternative {
    { d'2 c'4 g | }
    { d'2 c'4 r \bar "|." }
  }
}

text = \lyricmode {
  V~ze -- le -- ni vsí, ve vřa -- vě fab -- rik,
  po ce -- lé ze -- mi na -- ší
  z~ú -- si -- lí chrab -- rých, z~no -- cí a dní
  ra -- dost -- ná žat -- va ra -- ší.
  Už kon -- čí do -- ba běd, k~ví -- těz -- ství li -- du jde -- me.
  My do -- bý -- vá -- me svět, že štěs -- tí dát mu chce -- me. Už
  chce -- me.
}

accompaniment = \chordmode {
  c1 | f2 c | f1 | c1 |
  g1 | c1 | b1 | b2 e:m |
  \repeat volta 2 {
    f1 | c1 | f1 | e1:7 |
    g1 | c1 | g1:7 |
  }
  \alternative {
    { c1 | }
    { c1 | }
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
