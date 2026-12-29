\version "2.24.0"
\header {
        title = "Veselá píseň"
        composer = "Iván Patachich"
        poet = "Olga Sárközy, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 368–369.
% Sbor je v tisku dvoj- až trojhlasý, zapsán jen horní hlas.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key c \major \tempo "Ne příliš rychle" 4=100
        \autoBeamOff
  \repeat volta 3 {
    a8 c'8 a8 g8 a4 r4 | a8 c'8 a8 g8 a4 r4 |
    a8 c'8 d'8 c'8 a8 c'8 a8 g8 | f8 g8 a8 g8 d4 r4 |
    a8 c'8 a8 g8 a4 r4 | a8 c'8 a8 g8 a4 r4 |
    a8 c'8 d'8 c'8 a8 c'8 a8 g8 | f8 g8 a8 g8 d4 r4 \bar "||"
    \mark \markup { "Sbor" }
    d'2 e'2 | f'8. g'16 f'8. e'16 d'2 | c'2 a2 | g8. f16 e8. f16 g4( a4) |
    d'2 e'2 | f'8. g'16 f'8. e'16 d'2 | c'2 a2 |
  }
  \alternative {
    { g8 a8 c'8 c'8 d'2 }
    { d'8 e'8 d'8 e'8 fis'2\fermata \bar "|." }
  }
}

text = \lyricmode {
Jas -- né slun -- ko žhne, my si zpí -- vá -- me,
ve ško -- le i v~díl -- nách svo -- ji nor -- mu zmá -- há -- me.
Pšen -- ka na pšen -- ce če -- ká na žen -- ce,
ja -- ko v~bo -- ji na -- brou -- še -- nou ko -- sou o -- žeň se!
Hej, hej, pí -- seň hla -- ho -- lí, s~vět -- rem le -- tí do po -- lí.
Sou -- dru -- hu i ty k~nám přijď, o štěs --
tí se ne -- o -- šiď.
tí se ne -- o -- šiď.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    d1:m | d1:m | d1:m | g4 a4:7 d2:m |
    d1:m | d1:m | d1:m | g4 a4:7 d2:m |
    g2:m c2 | f2 bes2 | c2 d2:m | g2:m c4 f4 |
    g2:m c2 | f2 bes2 | c2 f2 |
  }
  \alternative {
    { bes4. a8:m d2:m }
    { g2:m d2 }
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
