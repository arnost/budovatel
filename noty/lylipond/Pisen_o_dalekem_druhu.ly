\version "2.24.0"
\header {
        title = "Píseň o dalekém druhu"
        composer = "Isaak Dunajevskij"
        poet = "Jevgenij Dolmatovskij, český text Jelena Holečková"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 23–24.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Slavnostní pochod" 4=108
        \autoBeamOff
  r2 r4 d8 e8 |
  fis4 fis8. fis16 fis4 d8 e8 | fis4 fis4 r4 fis8 g8 |
  a8 a8 a8 a8 a8. a16 g8. fis16 | e4 r4 r4 e8 fis8 |
  g4 g8. g16 g4 g8 fis8 | fis4 e4 r4 e8 fis8 |
  g4 g8 a8 b4 a8. g16 | fis4 r4 r4 fis8 a8 |
  d'4 d'8 d'8 cis'4 cis'8. cis'16 | cis'4 b4 r4 b8 b8 |
  b4 b8 a8 g8 fis8 e8 fis8 | g2~ g8 r8 g8 g8 |
  g4 g8. g16 g4 d8. e16 | fis4 a4 r4 a8 a8 |
  b4 fis8. fis16 fis4 e8. d16 | a2~ a8 r8 \textMark \markup \italic "Refrén" a8. a16 |
  d'2. e8. d16 | b2. g8. e16 |
  a4 a8. b16 cis'4 b8. a16 | d'4 r4 r2 \bar "|."
}

text = \lyricmode {
Mi -- lý sou -- dru -- hu, my ne -- jsme zná -- mí,
ži -- ješ da -- le -- ko, náš bra -- tře, však to znáš,
že jsou přá -- tel -- ství zá -- ko -- ny dá -- ny,
ce -- lý svět že je v~přá -- tel -- ství náš.
V~Řec -- ku snad zbra -- ní svou mí -- ru slou -- žíš,
ra -- něn strá -- dáš, však o -- do -- lá -- vá duch,
ne -- bo roz -- le -- hlou Čí -- nou kdes blou -- díš,
mla -- dý hoch, par -- ty -- zá -- nů jsi druh.
Však ty víš, bra -- tře náš, po všem svě -- tě že přá -- te -- le máš!
}

accompaniment = \chordmode {
  s1 |
  d2 g2 | d1 | a1:7 | a1:7 |
  a1:7 | a1:7 | a1:7 | d1 |
  d1 | g1 | e1:m | e1:m |
  g1:m | d1 | b2:m e2:7 | a1 |
  d1 | g1 | d2 a2:7 | d1 |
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
