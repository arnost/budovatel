\version "2.24.0"
\header {
        title = "Píseň o ústavě"
        composer = "Kostandin Trako"
        poet = "Andrea Varfi, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Maestoso" 4=84
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\partial 8 e8 |
a4 a8. gis16 a4 b8. c'16 | e'4 d'8. c'16 b4 a8 c'8 |
c'8([ b8]) a8. f16 g8([ a8]) e8. d16 | c4 d8. d16 e4~ e8 d8 |
c'4 c'8. b16 c'4 d'8. dis'16 | e'4 e8. d'16 c'8([ d'8]) b8 b8 |
d'4 \tuplet 3/2 { d'8([ c'8]) b8 } c'4 b8. a16 | b4 b8. b16 b8 r8 e'8. e'16 |
\repeat volta 2 {
e'4. c'8 a8([ f8]) g8([ a8]) | c'4.( d'8) b4 d'8. d'16 |
d'4. b8 g8([ e8]) f8([ g8]) | a2~ a8 r8 e'8. e'16 |
e'4. c'8 b8([ c'8]) d'8([ e'8]) | f'4.( e'8) d'4 f'8. f'16 |
  }
\alternative {
  { e'4. e'8 f'4 d'4 | c'2~ c'8 r8 e'8. e'16 | }
  { e'4. e'8 f'4 g'4 | a'2~ a'8 r8 r4 \bar "|." }
  }
}

text = \lyricmode {
My sta let jak or -- li v~ho -- rách ži -- li bdě -- le
a ne -- pří -- te -- le bi -- li jsme v~den a noc.
Vlast o -- svo -- bo -- di -- li jsme s~En -- ve -- rem v~če -- le
a z~kr -- ve jsme stvo -- ři -- li dneš -- ní svou moc.
Ú -- sta -- vo, ty li -- du mi -- lá,
štěs -- tí na -- še zna -- me -- náš.
Z~ví -- těz -- ství ses na -- ro -- di -- la,
slav -- ných zítř -- ků slav -- ná stráž.
Ú -- sta --
zítř -- ků slav -- ná stráž.
}

accompaniment = \chordmode {
s8
a1:m a2:m e4:7 a4:m a4:m d4:m g2:7 a4:m g4 e2:7
a2.:m e4:7 e2:7 a4:m e4:m e2:7 a4:m e4:7 e1:7
\repeat volta 2 {
a2 d2 a4. e8:7 e2:7 e1:7 a1
a2 e2:7 d1
}
\alternative {
  { a2 d2 a1 }
  { a2 d4 e4:7 a1 }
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
