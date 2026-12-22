\version "2.24.0"
\header {
        title = "Národ muzikantů"
        composer = "Václav Dobiáš"
        poet = "František Halas"
}

melody = \relative c'' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
\partial 4
a8 bes |
c4 a f d' | c4 a2 g8 r16 g | c,2 r4 c'8 r16 c | a4 r r a8 bes |
c4 a f d' | c a r g8 g | g4 f e g | c r r bes8 r16 c |
d4 d r c8 bes | a4 a r f8 g | a4 a g f | g2 ( c8 ) r a r16 bes |
c4 a f d' | c a r g8 r16 g | c,2 r8 c c' r16 c |
a4 \tuplet 3/2 { c8 c c } f4 a,8 r16 bes | c4 a f d' | c a r g8 r16 g | c,2 r8 c c' r16 c |
f,4 r r2 \bar "|."
}

text = \lyricmode {
Že jsme ná -- rod mu -- zi -- kan -- tů
za -- hra -- jem zve -- se -- la,
kaž -- dé -- mu z~těch kal -- ku -- lan -- tů,
co sá -- ze -- jí na dě -- la.
Za -- hra -- jem jim od po -- dla -- hy,
bez hou -- slí u na -- šich vrat,
au -- to -- ma -- ty bez ná -- ma -- hy
na -- u -- čí je tan -- co -- vat,
"(ta" -- ra -- ra -- "dá)"
au -- to -- ma -- ty bez ná -- ma -- hy
na -- u -- čí je tan -- co -- vat.
}

accompaniment = \chordmode {
s4 | f2 bes | f2. c4 | c1:7 | f |
f2 bes | f2. c4 | c4 g c g:7 |
c2. bes4 | bes2. f4 | f1 | f2 bes |
c2. f4 | f2 bes | f2. c4 | c1:7 |
f1 | f2 bes | f2. c4 | c1:7 | f1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOn \melody }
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
