\version "2.24.0"
\header {
        title = "Hájíme mír"
        composer = "Pjetër Dungu"
        poet = "Andrea Varfi, český text Kamil Bednář"
}

melody = {
        \clef treble
        \time 2/4 \key g \minor \tempo "Marziale" 4=108
        d''4^\markup { \italic "Solo" } es''8. c''16 | d''4 d''8. c''16 | bes'8.[( c''16]) bes'8. a'16 | g'4 g'8 r8 |
        d'4 fis'8. g'16 | a'4 a'8. bes'16 | c''4 d''8. es''16 | d''4 d''8 r8 |
        f''4 f''8. es''16 | d''4 d''8. d''16 | es''4 d''8. c''16 | bes'4 bes'8 r8 |
        a'4 bes'8. c''16 | d''4 c''8. es''16 | d''4 bes'8. a'16 | g'4 g'8 r8 |
        \repeat volta 3 {
                d''4^\markup { \italic "Sbor" } d'' | f''8.[( es''16]) d''4 | es''4 d''8.[( c''16]) | bes'4 bes' |
                c''4 a'8.[( bes'16]) | c''4 c'' | bes'8.[( a'16]) g'8.[( a'16]) | bes'2 |
                a'4 d'8[( es']) | fis'8[( g']) a'4 | bes'8.[( a'16]) bes'8.[( c''16]) | d''4 d'' |
                es''4 g''8.[( es''16]) | d''4 bes' |
        }
        \alternative {
                \volta 1,2 { a'4 d'' | g'2 | }
                \volta 3 { a'4 d'' | g''2 \bar "|." }
        }
}

text = \lyricmode {
        Ne -- ná -- vist -- ná šel -- ma zlá na -- ší do -- by
        chce po -- hro -- mu vál -- ky u -- va -- lit na zem,
        chce pro -- mě -- nit ze -- mi v~tros -- ky a hro -- by.
        V~boj za mír, ná -- ro -- de, po -- vstaň již rá -- zem!
        Vzhů -- ru a vpřed za mír k~bo -- ji,
        slun -- ce zítř -- ků nad hla -- vou,
        smrt na -- ší sí -- ly se bo -- jí,
        my hlíd -- kou jsme mí -- ro -- vou.
        mí -- ro -- vou.
}

accompaniment = \chordmode {
        g4:m c4:m | g2:m | g4:m d4:7 | g2:m |
        d2 | d2 | d2 | g2:m |
        f2:7 | bes2 | d2:7 | g2:m |
        d2:7 | d2:7 | d2:7 | g2:m |
        \repeat volta 3 {
                bes2 | bes2 | c4:m d4:7 | g2:m |
                d2:7 | d2:7 | g2:m | g2:m |
                d2 | d2 | g2:m | g2:m |
                c2:m | g2:m |
        }
        \alternative {
                \volta 1,2 { d2:7 | g2:m | }
                \volta 3 { d2 | g2:m | }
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
