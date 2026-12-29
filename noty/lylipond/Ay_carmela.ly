\version "2.24.0"
\header {
        title = "Ay, Carmela"
        subtitle = "Píseň španělské republikánské armády"
        poet = "Český text J. Burghauser a M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 465.
% T. 3 má v tisku rytmus osminka, dvě šestnáctiny, tři osminy (o osminu víc, než dovoluje takt 2/4);
% druhé „rum-ba-la“ je zde shodně s prvním jako osminka a dvě šestnáctiny.

melody =  \relative c' {
        \clef treble
        \time 2/4 \key g \minor \tempo "Animato" 4=104
d8 d g fis | g bes a d, |
d8 d16 d d8 d16 d | d8 d d4 |
\repeat volta 2 {
  bes'8 bes bes bes | bes bes a([ f!]) | a4 a | g8 e! g4 |
}
\alternative {
  { g4 fis8 a ~ | a4 r | }
  { g4 fis8 d ~ | d4 r \bar "|." }
}
}

text = \lyricmode {
Od E -- bra sem voj -- sko táh -- ne,
rum -- ba -- la, rum -- ba -- la, rum -- ba -- la,
v~no -- ci ře -- ku pře -- kro -- čí __
Ay Car -- me -- la, ay
Car -- me -- la. __
Car -- me -- la. __
}

accompaniment = \chordmode {
g4:m g4:m a4:7 d4 |
g4:m e4:m7.5-/g a4:7 d4:7 |
\repeat volta 2 {
  g2:m c4:7 f4 f2 e2:m7.5-
}
\alternative {
  { e4:m7.5- d4 d2 }
  { e4:m7.5- d4 d2 }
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
