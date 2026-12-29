\version "2.24.0"
\header {
        title = "Tkalcovská údernice"
        composer = "Simon Gjoni"
        poet = "Dhimitër Shuteriqi, český text Kamil Bednář"
}

melody = {
        \clef treble
        \time 7/8 \key g \minor \tempo "Allegro" 8=240
        \repeat volta 4 {
                g'4 d''8 c''8[( d'']) bes'[( a']) | c''4 d''8 bes'[( a']) g'[( f']) |
                d''4 es''8 f''4 d'' | d''8[( c'']) bes' c''2 |
                \repeat volta 2 {
                        d''4 f''8 d''[( es'']) c''4 | bes'4 c''8 d''[( bes']) c''4 |
                        bes'4( a'8) bes'8[( c'' a' f']) |
                }
                \alternative {
                        { g'2.. }
                        { g'2.. }
                }
                \key g \major
                b'4^\markup { \italic "Refrén" } ( a'8) b'4( c'') | d''4.~ d''4 e'' | fis''4( e''8) d''8[( e'' d'' c'']) | b'4.~ b'4 a' |
                b'4( a'8) b'4( c'') | d''4.~ d''4 e'' | fis''4( e''8) d''8[( e'' d'' c'']) | b'4.~ b'4 c'' |
                es''4( g''8) f''8[( es'' d'' c'']) | d''4.~ d''4( b') | d''4( c''8) c''8[( d'' c'' a']) | b'4. b'4( c'') |
                es''4( g''8) f''8[( es'' d'' c'']) | d''4.~ d''4 b' |
        }
        \alternative {
                \volta 1,2,3 { d''4( c''8) c''8[( d'' c'' a']) | b'4. b'2 | }
                \volta 4 { d''4 c''8 c''8[( d'' c'' d'']) | g''4.\fermata r4 r4 \textEndMark "Fine" \bar "|." }
        }
}

text = \lyricmode {
        V~mří -- žích do -- mů v~krás -- ném zro -- du
        svo -- bod -- ný již vzpla -- nul den.
        Šťast -- na vy -- šla do prů -- vo -- du
        před -- ní z~žen. _
        Řád -- ku let svých mla -- dou, krás -- nou,
        pro -- dluž v~prá -- ci jed -- nou do -- sta.
        S~ves -- nou kéž člen -- kou stra -- ny
        bu -- deš šťast -- nou, dív -- ko pros -- tá.
        dív -- ko pros -- tá.
}

accompaniment = \chordmode {
        \repeat volta 4 {
                g4.:m es2 | c4.:m g2:m | bes2.. | f2.. |
                \repeat volta 2 {
                        bes8*5 d4:7 | g8*5:m d4:7 | d2..:7 |
                }
                \alternative {
                        { g2..:m }
                        { g2..:m }
                }
                g8*5 d4 | g2.. | d2..:7 | g2.. |
                g8*5 d4 | g2.. | d2.. | g2.. |
                c2..:m | g2.. | d2.. | g2.. |
                c2..:m | g2.. |
        }
        \alternative {
                \volta 1,2,3 { d2.. | g2.. | }
                \volta 4 { d2.. | g2.. | }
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
