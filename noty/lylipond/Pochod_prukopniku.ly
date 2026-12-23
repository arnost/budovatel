\version "2.24.0"
\header {
        title = "Pochod průkopníků"
        subtitle = "(Pochod komsomola)"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 38–39.
% Takty s křížkovými hlavičkami se v tisku jen rytmicky vyřikují (bez výšky);
% v MIDI jsou nahrazeny pomlkami.

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo 4=116
\relative c'' {
g8 g g g g g d4 | e8 e e e e e b4 |
d4 d e fis | g d g r |
g8 g g g g g d4 | e8 e e e e e b4 |
d4 d e fis | g d g r |
}
\repeat volta 3 {
  \tag #'layout { \xNotesOn \fixed c'' { c8^"3×" c c r c c c r } \xNotesOff }
  \tag #'midi { r1 }
}
\relative c' {
d4 d e fis | g d g r |
b8 b b b a4 a | g8 g g g fis4 fis |
}
\tag #'layout { \xNotesOn \fixed c'' { c8 c c c c c c c } \xNotesOff }
\tag #'midi { r1 }
\relative c' {
d4 d e fis | g2 r4 r \bar "|."
}
}

text = \lyricmode {
Sou -- struh, trak -- tor, ponk i pluh
o zá -- vod dnes splá -- cí dluh
re -- pu -- bli -- ce so -- vě -- tů.
Po sta -- le -- tí rol -- ník spal,
ko -- lek -- tiv mu chle -- ba dal
v~re -- pub -- li -- ce so -- vě -- tů.
V~zá -- vo -- dech kom -- so -- mol,
ces -- tu k~so -- ci -- a -- lis -- mu.
Hu -- rá, kom -- so -- mol -- ci
to je správ -- ná par -- ta
chla -- pík, chla -- pík, chla -- pík, chla -- pík,
chla -- pík kaž -- dý z~nás.
}

textB = \lyricmode {
\repeat unfold 42 { \skip 1 }
na po -- lích kom -- so -- mol,
}

textC = \lyricmode {
\repeat unfold 42 { \skip 1 }
bu -- du -- je kom -- so -- mol
}

accompaniment = \chordmode {
g1 | e:m | d:7 | g |
g1 | e:m | d:7 | g |
\repeat volta 3 { r1 }
d1:7 | g |
g2 d | e:m b |
r1 | d:7 | g |
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
