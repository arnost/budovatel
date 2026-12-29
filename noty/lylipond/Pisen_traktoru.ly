\version "2.24.0"
\header {
        title = "Píseň traktoru"
        composer = "Endre Székely"
        poet = "László Horváth, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 366–367.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key f \major \tempo "Vesele" 4=120
        \autoBeamOff
  c4 d8 e8 f4 f4 | g4 a8 g8 f4 f4 | d4 g8 a8 bes4 c'4 | d'4 e'8 d'8 c'4 c'4 |
  d'4 e'8 d'8 a4 f4 | bes4 c'8 bes8 a4 d4 | c4 d8 e8 f4 g8 a8 | g2 f4 r4 \bar "||"
  \mark \markup { \italic "Refrén" }
  c'4 c'4 c'8 d'4. | c'4 a4 f2 | g8 g4. g4 a4 | f4 d4 c2 |
  c'4 c'4 c'4 d'4 | es'4 d'4 c'2 | f'4 d'4 g4 a4 | f2. r4 \bar "|."
}

text = \lyricmode {
Brou -- ká si trak -- tor, me -- ze se tra -- tí,
má -- jo -- vé slun -- ce nám ži -- vot zla -- tí,
skon -- či -- ly vá -- dy, sou -- sed -- ské há -- dky
a už se ne -- vrá -- tí zpát -- ky.
Ma -- ďar -- ský náš rol -- ní -- ku, dá -- vej ví -- ce bo -- chní -- ků!
Děl -- ník dal ti do -- brý stroj, prá -- ce, to je boj.
}

accompaniment = \chordmode {
  c2:7 f2 | bes4 c4:7 f2 | bes1 | c2:7 f2 |
  bes4 c4:7 f2 | g2:m d2:m | c2:7 f2 | c2:7 f2 |
  f1 | f1 | bes2 c2:7 | d2:m c2:7 |
  f1:7 | f1:7 | bes2 c2:7 | f1 |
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
