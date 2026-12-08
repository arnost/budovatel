\version "2.24.0"
\header {
        title = "Štěstí"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

% dvojhlas jen v zápisu, v MIDI jen horní (melodický) hlas
dv = #(define-music-function (ch top) (ly:music? ly:music?)
  #{ \tag #'layout { #ch } \tag #'midi { #top } #})

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Mírně" 4=80
\repeat volta 5 {
  \dv { <e g>2~ <e g>8 <e g> <dis fis> <e g> } { g2~ g8 g fis g } |
  \dv { <d f>2 <c e>4 } { f2 e4 } r4 |
  \dv { <e c'>2~ <e c'>8 <e c'> <d b> <e c'> } { c'2~ c'8 c' b c' } |
  \dv { <f d'>2~ <f d'>4. } { d'2~ d'4. } r8 |
  \dv { <f d'>2~ <f d'>8 <e c'> <f d'> <g e'> } { d'2~ d'8 c' d' e' } |
  \dv { <e c'>2 <e g> } { c'2 g } |
  \dv { <f d'>2~ <f d'>8 <e c'> <f d'> <g e'> } { d'2~ d'8 c' d' e' } |
  \dv { <e c'>2~ <e c'>8 } { c'2~ c'8 } r8 r4 |
}
}

text = \lyricmode {
\set stanza = "1."
Zdá -- lo se mně zdá -- lo, mo -- je roz -- mi -- lá,
jak jsi se mnou vče -- ra k~ne -- bi le -- tě -- la.
}

textB = \lyricmode {
\set stanza = "2."
Zdá -- lo se mně vče -- ra, a dnes ješ -- tě víc,
le -- tě -- li jsme spo -- lu jak pár ho -- lu -- bic.
}

textC = \lyricmode {
\set stanza = "3."
Hle da -- li jsme štěs -- tí až nad o -- bla -- ky,
tam prý ži -- jí sva -- tí me -- zi zá -- zra -- ky.
}

textD = \lyricmode {
\set stanza = "4."
Štěs -- tí nám ne -- mů -- že a -- ni ne -- be dát,
to si mů -- žem sa -- mi v~svě -- tě u -- dě -- lat.
}

textE = \lyricmode {
\set stanza = "5."
Když si bu -- dou li -- dé v~mí -- ru sta -- vět svět,
pak nám bu -- de ne -- be štěs -- tí zá -- vi -- dět.
}

accompaniment = \chordmode {
\repeat volta 5 {
  c1 | g2:7 c | c1 | g:7 |
  g1:7 | c | g:7 | c |
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
          \new Lyrics \lyricsto "one" \textE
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
