\version "2.24.0"
\header {
        title = "Blahopřání Stalinovi"
        composer = "Kostandin Trako"
        poet = "Kolë Jakova, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \minor \tempo "Moderato" 4=80
d8. e16 f8 g8 | a8.[ g16] f8[ e8] | f8. g16 f8 e8 |
f8.[ e16] d4 | e8. f16 g8 a8 | bes8.[ a16] g4 |
g16[ a16] bes8 d'8 c'16[ bes16] | a4~ a8 r8 |
\repeat volta 2 {
  d'8 c'16 bes16 c'8 d'8 | e'8.[ d'16] c'8[ b8] |
  d'8 c'16 b16 c'8 d'8 | a8.[ g16] f8[ e8] | f8. g16 a8 bes8 |
  c'8.[ d'16] a4 | g8. a16 f'8 e'8 | d'4~ d'8 r8 |
  }
}

text = \lyricmode {
Ho -- ry ne -- ko -- neč -- _ né, _
za -- sně -- že -- né věč -- _ ně
na -- ši ze -- mi stře -- _ ží
ja -- _ ko ob -- rů _ stráž.
A jak ty ho -- ry vel -- _ ká _
a ja -- ko ten sníh čis -- _ tá _
je ta lás -- ka na -- _ še,
Sta -- li -- ne ty náš!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
