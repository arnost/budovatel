\version "2.24.0"
\header {
        title = "Soustružnická"
        composer = "Kristo Kono"
        poet = "Aleks Çaçi, český text Kamil Bednář"
}

melody = {
        \clef treble
        \time 2/4 \key bes \major \tempo "Andante" 4=80
        \repeat volta 2 {
                bes'8. c''16 d''8 d'' | f''2 | es''8 d'' c'' bes' | d''2 |
        }
        \repeat volta 2 {
                es''8. d''16 c''8 es'' | g''4 d'' | c''8 d''16[( c'']) bes'8 a' | g'2 |
        }
}

text = \lyricmode {
        Skvě -- le par -- ta má
        v~prá -- ci se vy -- zná,
        na o -- bra -- nu mí -- ru
        přes čas prá -- ci dá.
}

accompaniment = \chordmode {
        \repeat volta 2 {
                bes2 | bes2 | f8 bes f:7 bes | bes2 |
        }
        \repeat volta 2 {
                c2:m | g2:m | d2:7 | g2:m |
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
