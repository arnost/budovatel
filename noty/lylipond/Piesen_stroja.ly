\version "2.24.0"
\header {
        title = "Pieseň stroja"
        composer = "Alex. Dominik"
        poet = "Aug. Petrik"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 55; jen melodie (1. hlas), ostatní hlasy vynechány.

melody = \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
        \autoBeamOff \set melismaBusyProperties = #'()
        \partial 4
  b4 | e4 e8. e16 e4 fis8. g16 | e4 e8. e16 e4 b |
  e4 e8. e16 e4 fis8. g16 | a2 r4 a |
  c4 c8. c16 c4 b8. a16 | b4 g8. fis16 e4 e |
  a4 a8. a16 a4 g8. b,16 | e2 r4 b |
  e4 e8. e16 e4 \tuplet 3/2 { fis8[ fis g] } | e4 \tuplet 3/2 { e8[ e e] } e4 b |
  e4 e8. e16 e4 fis8. g16 | a2 r4 a |
  c4 c8. c16 c4 d8. c16 | b4 b8. g16 e4 e |
  a4 a8. a16 a4 \tuplet 3/2 { b8[ b b] } | e2. \tuplet 3/2 { b8[ b b] } | e2. r4 \bar "|."
}

text = \lyricmode {
Ho -- la, ho -- la, hoj, spie -- va stroj, spie -- va stroj,
len be -- dli -- vo pri ňom vždy stoj,
veď tá pie -- seň stro -- ja je pie -- seň mo -- ja
a chod stro -- ja je aj náš boj.
Ho -- la, stroj je náš, si -- lu mu dáš, mla -- dosť mu dáš,
na zrád -- nú po -- zor sa -- bo -- táž,
my ži -- je -- me len z_prá -- ce tých tvr -- dých rúk
a prá -- ca ce -- lý ži -- vot je náš, ži -- vot je náš.
}

accompaniment = \chordmode {
  \partial 4 b4:7 |
  e2:m a4:m7 b:7 | e2.:m b4:7 | e1:m | b1:7 |
  a2:m b:7 | e1:m | a2:m b:7 | e2.:m b4:7 |
  e4:m a2:m7 b4:7 | e2.:m b4:7 | e1:m | d1:7 |
  d2.:7 b4:7 | e2:m c | a4:m7 d2:7 b4:7 | e2.:m b4:7 | e1:m |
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
