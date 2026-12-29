\version "2.24.0"
\header {
        title = "Vojákem jsem v armádě udatné"
        composer = "Zdenko Tamássy"
        poet = "I. Raics, český text L. Kubišta"
}

melody = \relative c'' {
        \clef treble
        \time 4/4 \key g \major \tempo "Sebevědomě, pochodem" 4=116
g4 d g a | b8 c d4 b8 a g4 | c4. b8 a g4. | d2 d4 r |
g4 d g a | b8 c d4 b8 a g4 | c4. b8 a4 g | a2 a8 r r4 |
c4 e d c | b2 g8 r r4 | c8 b c d e4 e | d2 a8 r r4 |
g4 d g a | b8 c d4 c8 b a r | b8. c16 d8 c b g a fis | g2 g8 r r4 \bar "|."
}

text = \lyricmode {
Vo -- já -- kem jsem v~ar -- má -- dě u -- dat -- né,
všem je vůd -- cem Sta -- lin.
Ště -- stí kve -- te, rod -- ná zem bo -- hat -- ne,
sil -- ní jsme jak ská -- ly.
Hvěz -- dy v~Kre -- mlu zá -- ří,
ve stra -- chu se chvě -- jí žhá -- ři,
k~slu -- neč -- né -- mu, lep -- ší -- mu bu -- dou -- cnu
pů -- jdem s~ve -- se -- lou a šťast -- nou tvá -- ří.
}

accompaniment = \chordmode {
g1 g1 a2:m c2 d1
g1 g1 a2:m a2:7 d1
d1:7 b2:7 e2:m d2 c2 d1
g4 d4 g4:7 c4:m g4 e4:7 a4:m c4:m g2. d4:7 g1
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
