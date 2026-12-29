\version "2.24.0"
\header {
        title = "Mučedníkům národa"
        composer = "Dhora Leka"
        poet = "Andrea Varfi, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Slavnostně, ne příliš pomalu" 4=84
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\partial 4 e4 |
c'4 b4 a4 gis4 | a2~ a4 e'4 | a'4 g'4 d'8([ e'8]) f'8([ g'8]) |
f'8([ d'8]) e'2 e'4 | a4 b4 c'4 d'4 | e'2~ e'4 b4 |
c'4 b4 a4 gis4 | a16([ b8.]) a2\fermata e8. e16 | e'4 c'4 b4 e4 |
a2 a4 e'4 | f'4 e'4 d'4 cis'4 | d'2~ d'4 b4 | c'4 b4 a4 g4 |
e2~ e4 e8. e16 | c'4 b4 a4 gis4 | a2~ a4 r4 \bar "|."
}

text = \lyricmode {
Když jař -- mo o -- ko -- vů svou tí -- hou srá -- že -- lo lid,
sou -- dru -- zi, v~srd -- cích vám hned vzplá -- la tou -- ha se bít.
A přes tan -- ky a přes hrů -- zy i přes ost -- na -- tý drát,
z~vás kaž -- dý, sou -- dru -- zi, v~o -- běť ži -- vot svůj dal rád.
}

accompaniment = \chordmode {
s4
a2.:m e4:7 a1:m a4:m c4 g2 g4 c2. a1:m a2.:m e4:7
a2:m e2:7 a1:m a1:m
a1:m d2.:m a4 d2.:m e4:7 a2.:m g4
c1 a2.:m e4 a1:m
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
