\version "2.24.0"
\header {
        title = "Pochod I. úderné divise"
        composer = "Dhora Leka"
        poet = "Shevqet Musaraj, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo 4=112
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\partial 4 d4 |
b4. b8 a8. a16 g8. a16 | b4 b4 \breathe r4 a4 |
g4. fis8 g4 e8. e16 | d2 d4 \breathe d4 | c'4. b8 a8. g16 fis8. e16 |
g2 fis4 e4 | d4. d8 e8. e16 d8. c16 | b,2 b,4 b,4 |
b,4. dis8 fis8. a16 g8. fis16 | g4 e4 \breathe r4 b4 |
gis4. b8 e'8. d'16 c'8. b16 | a4~ a8 r8 r4 fis'4 |
d'4. c'8 b8. a16 b8. c'16 | c'2 b4 \breathe b4 |
ais4 b4 dis'8. e'16 fis'8. dis'16 | e'2~ e'8 r8 d'4 |
\repeat volta 2 {
  d'4. b8 g8. g16 fis8. g16 | a2( d4) \breathe d'4 |
  d'4. b8 g8. g16 fis8. g16 | a2( d4) d8. d16 |
  g4 g4 a8. b16 c'8. d'16 | e'2~ e'8 r8 e'8 e'8 |
  fis'4 fis'4 fis'8. fis'16 fis'8. fis'16 |
  }
\alternative {
  { g'2~ g'8 r8 d'4 | }
  { g'2~ g'8 r8 \bar "|." }
  }
}

text = \lyricmode {
V~al -- bán -- ských ho -- rách du -- ní dě -- la,
svět hřmí a bou -- ře se blí -- ží,
ar -- má -- da svo -- bod -- ná a skvě -- lá
všem ú -- toč -- ní -- kům plá -- ny zkří -- ží.
Ty, oh -- něm, kr -- ví v~bo -- ji křtě -- ná,
nám pří -- kla -- dem jsi v~od -- va -- ze.
Vždy ví -- těz -- stvím jen o -- věn -- če -- ná,
ty slav -- ná prv -- ní di -- vi -- se.
Vpřed ú -- to -- kem a oh -- něm dál,
již pra -- por náš se ro -- ze -- vlál,
rod -- nou ze -- mi na -- vždy zbav již hrůz,
s~li -- dem hr -- din -- ným vždy krá -- čej dál.
Vpřed dál.
}

accompaniment = \chordmode {
s4
g2 d2 g2. d4 g2 a2:7 d1 d1:7
g1 d1 g1 b1:7 e1:m
e1:7 a1:m d1 d2 g2 b1:7 e2.:m d4
\repeat volta 2 {
g1 d1 g1 d1 g2 d2:7 d1:7 d1:7
}
\alternative {
  { g1 }
  { g2. }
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
