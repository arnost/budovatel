\version "2.24.0"
\header {
        title = "Píseň o Stalinovi"
        composer = "M. Blantěr"
        poet = "A. Surkov, česky J. Urban"
}

melody = \relative c'' {
        \clef treble
        \time 4/4 \key c \major
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \tempo "Pochodové tempo" 4=112
        \repeat volta 4 {
          g8^"Solo" c, e g b a f d | c2 g'4 r | c,8 e g c b a c a | g1 |
          c8 c c c c b a gis | a2 d,4 r | e8 g c a g e f d | c1 |
          e8 e dis8. e16 fis8 fis e8. fis16 | g2 a4 r |
          b8 g a8. b16 c8 a b8. c16 | d2.( dis4) |
          e8 e e8. e16 d8 b c8. d16 | c2 d,4 r |
          e8 g c8. e,16 f8 g a8. b16 | c1 |
          e8^"Sbor" e e8. e16 d8 b c8. d16 | c2 d,4 r |
          e8 g c8. e,16 f8 g a8. b16 | c1~ |
        }
        \alternative {
          { c4 r r2 | }
          { c2. r4 \bar "|." }
        }
}

text = \lyricmode {
Po vla -- sti, kam o -- ko jen se dí -- vá,
v~den -- ní prá -- ci ne -- bo v~bo -- ji zlém,
ná -- rod pí -- seň ra -- dost -- nou si zpí -- vá
o pří -- te -- li vel -- kém, ot -- ci svém.
Sta -- lin na -- še bo -- jo -- vá je slá -- va,
Sta -- lin mlá -- dež ve -- dl, jí vždy přál.
S~pí -- sní svou, jež ví -- těz -- ství mu dá -- vá,
ná -- rod náš za Sta -- li -- nem jde dál.
S~pí -- sní svou, jež ví -- těz -- ství mu dá -- vá,
ná -- rod náš za Sta -- li -- nem jde dál.
}

accompaniment = \chordmode {
        \repeat volta 4 {
          c2 g2:7 | c1 | c2 f2 | c2 g2:7 |
          a2:m e2:7 | a2:m d2:7 | c2. g4:7 | c1 |
          e2:m b2:7 | e2:m d2:7 | g2 d2:7 | g2. g4:7 |
          c2 e2:7 | a2:m d2:7 | c2 g2:7 | c1 |
          c2 e2:7 | a2:m d2:7 | c2 g2:7 | c1 |
        }
        \alternative {
          { c1 }
          { c1 }
        }
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } { \set chordChanges = ##t \accompaniment }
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
