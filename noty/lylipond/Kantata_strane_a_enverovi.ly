\version "2.24.0"
\header {
        title = "Kantáta straně a Enverovi"
        composer = "Kostandin Trako"
        poet = "Andrea Varfi, český text Kamil Bednář"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Maestoso" 4=72
        \set melismaBusyProperties = #'()
\partial 16 g16 |
\repeat volta 4 {
  d'4 d'8. c'16 d'4 d'8. c'16 | d'4 bes8. c'16 a4 bes8 r16 bes16 |
  c'4~ c'8. bes16 c'4 c'8. d'16 | bes4 bes8. c'16 d'4 d'8 r16 d'16 |
  f'4 f'8. e'16 f'4 f'8. fis'16 | g'4 \tuplet 3/2 { ees'8[ f'8 g'8] } f'8. ees'16 d'8 r16 d'16 |
  f'4 \tuplet 3/2 { f'8[ ees'8 d'8] } c'4 \tuplet 3/2 { bes8[ a8 bes8] } |
  c'8.[ d'16] \tuplet 3/2 { bes8[ c'8 a8] } g4 g16 r16 d'8 |
  \mark \markup { Sbor }
  f'4 f'8. e'16 f'4 f'8. fis'16 | g'4 \tuplet 3/2 { ees'8([ f'8]) g'8 } f'8.([ ees'16]) d'8 r16 d'16 |
  f'4 \tuplet 3/2 { f'8[ ees'8 d'8] } c'4 \tuplet 3/2 { bes8([ a8]) bes8 } |
  }
\alternative {
  \volta 1,2,3 { c'8.([ d'16]) \tuplet 3/2 { f'8[ d'8 f'8] } g'4\fermata g'8\fermata r8 | }
  \volta 4 { c'8.([ d'16]) \tuplet 3/2 { f'8[ d'8 f'8] } g'4 g'8 r16 g'16 |
    d'4 \tuplet 3/2 { d'8[ ees'8( f'8]) } ees'8.[ c'16] d'8 r16 d'16 |
    ees'4 \tuplet 3/2 { ees'8([ f'8]) g'8 } f'8.[ d'16] ees'8 r16 f'16 |
    g'4 \tuplet 3/2 { g'8[ f'8 ees'8] } d'4 \tuplet 3/2 { ees'8[ d'8 c'8] } |
    c'8.[ d'16] \tuplet 3/2 { f'8[ d'8 f'8] } g'4 g'8 r16 g'16 |
    f'4 e'8[ ees'8] d'4~ d'8 r8 \bar "|." }
  }
}

text = \lyricmode {
Lid zná o -- nen den, lis -- to -- pa -- do -- vé rá -- no,
kdy po -- vsta -- la stra -- na v~boj s~ty -- ra -- ni -- í
a kdy Mosk -- va nám ře -- kla: Ať se _ _ jen bi -- jí,
kdy zno -- vu _ _ jsme se _ _ zro -- di -- li se svou stra -- nou.
A kdy Mosk -- va nám ře -- kla: Ať se _ jen bi -- _ jí,
kdy zno -- vu _ _ jsme se _ zro --
di -- _ li se svou stra -- nou.
di -- _ li se svou stra -- nou.
A bra -- tr -- skou _ lás -- _ kou se mi -- lu -- _ jem vděč -- _ ně,
vždyť zno -- vu _ _ jsme se _ _ zro -- _ di -- _ li se svou stra -- nou. _ _ _
}

accompaniment = \chordmode {
s16
\repeat volta 4 {
g1:m g2:m d4 g4:m d1:7 g1:m
bes1 ees2 bes2 bes2 d2:7 d2:7 g2:m
bes1 ees2 bes2 bes2 d2:7
}
\alternative {
  \volta 1,2,3 { d4:7 d4:m g2:m }
  \volta 4 { d2:7 g2 g2 c2:m c1:m ees2 g4:7 c4:m c4:m g2.:7 g1:7 }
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
