\version "2.24.0"
\header {
        title = "Kanál v Myzeqi"
        composer = "Kristo Kono"
        poet = "Aleks Çaçi, český text Kamil Bednář"
}

melody = {
        \clef treble
        \time 2/4 \key g \minor \tempo "Andante" 4=76
        \repeat volta 2 {
                d''16^\markup { \italic "Solo" } c'' d'' c'' f''8 d''16[(c'']) | d''8 c''16[(bes']) g'4 |
                f'16 f' f' f' bes'16[(a']) bes'[(c'']) | g'4 g' |
                d''16 c'' d'' c'' f''8 d''16[(c'']) | d''8 c''16[(bes']) g'4 |
                c''16 c'' c'' d'' bes'8 a'16[(f']) | g'4 a' |
                bes'16^\markup { \italic "Sbor" } bes' c'' bes' d''8 c''16[(bes']) | f''8[(es''16 d'']) c''8.[(f'16]) |
                c''16 d'' es'' d'' es''8 d''16[(c'']) | bes'8[(a'16 g']) f'4 |
                d''16 bes' c'' bes' d''8 c''16[(bes']) | f''8[(es''16 d'']) c''4 |
                c''16 c'' c'' d'' bes'8 a'16[(f']) | g'4 g' |
                \clef bass
                c'16^\markup { \italic "Tenor" } c' c' c' c'8 c'16[(g]) | b!16[(c']) d'[(c']) es'8.[(c'16]) |
                c'16 c' c' c' c'16[(a]) a[(g]) | bes8[(bes32 c' a f]) g4 |
                c'16 c' c' c' c'8 c'16[(g]) | b!16[(c']) d'[(c']) es'8.[(c'16]) |
                c'16 c' c' d' bes8 a16[(f]) | g4 a |
                \clef treble
                bes'16 bes' c'' bes' d''8 c''16[(bes']) | f''8[(es''16 d'']) c''8.[(f'16]) |
                c''16 d'' es'' d'' es''8 d''16[(c'']) | bes'8[(a'16 g']) f'4 |
                bes'16 bes' c'' bes' d''8 c''16[(bes']) | f''8[(es''16 d'']) c''4 |
        }
        \alternative {
                { c''16 c'' c'' d'' bes'8 a'16[(f']) | g'2\fermata | }
                { c''16 c'' c'' d'' bes'8 d''16[(f'']) | g''4 g''\fermata \bar "|." }
        }
}

text = \lyricmode {
        Jdeš a jdeš a kon -- ce ne -- u -- zříš,
        ši -- rým vo -- dám na ka -- ná -- le,
        šíř -- ku a -- ni hloub -- ku ne -- změ -- říš,
        ro -- vi -- nou jde dál a dá -- le.
        Trak -- tor, jenž tu bráz -- dy zmá -- há,
        při -- jel z~Rus -- ka z~vel -- ké dá -- li,
        v~prá -- ci nám teď vy -- po -- má -- há,
        na -- še vlast jej v~pís -- ních chvá -- lí.
        Al -- bá -- ni -- e ne -- ní sa -- mot -- ná,
        v~kru -- hu přá -- tel krá -- čí k~cí -- li,
        je -- jich věr -- nou lás -- ku do -- bře zná,
        čer -- pá sí -- lu z~je -- jich sí -- ly.
        Ru -- ku svou jí Sta -- lin dá -- vá,
        je -- muž ce -- lý svět je vděč -- ný
        a jenž v~bo -- ji ne -- u -- stá -- vá
        za svo -- bo -- du, mír věč -- ný.
        za svo -- bo -- du a mír věč -- ný.
}

accompaniment = \chordmode {
        \repeat volta 2 {
                g4:m bes4 | g2:m | f4:7 bes4 | g2:m |
                g4:m bes4 | g2:m | d4:7 g8:m d8:m | g4:m f4:7 |
                bes2 | f2 | f2 | bes2 |
                bes2 | f2:7 | d4:7 g8:m d8:m | g2:m |
                c2:m | g4 c4:m | c2:m | bes4 g4:m |
                c2:m | g4:7 c4:m | c2:m | f2 |
                bes2 | f2:7 | f2:7 | bes2 |
                bes2 | f2:7 |
        }
        \alternative {
                { d4:7 g8:m d8:m | es2 | }
                { d4 g8:m d8:m | g2:m | }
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
