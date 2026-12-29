\version "2.24.0"
\header {
        title = "Kupředu, soudruzi dělníci"
        subtitle = "albánská"
        poet = "Kolë Jakova, český text Kamil Bednář"
        composer = "autor hudby neznámý"
}

melody = {
        \clef treble
        \time 3/4 \key e \minor \tempo "Pochodem" 4=112
        e'8. b16 e'4 g' | fis'2 b4 | fis'8. b16 fis'4 a' | g'2 e'4 |
        e''4 e'' e'' | d''2 b'4 | c''4 c''8[( b']) a'4 | b'2. |
        \repeat volta 2 {
                e''4 e'' e'' | d''2 g'4 | f''!4 e''8 f'' e'' d'' | a'4. e'8 a' c'' |
                e''8 d'' d''4 c'' | b'2 g'4 | a'8 c'' b'4 a' | e'2.\fermata |
        }
}

text = \lyricmode {
        Sou -- dru -- zi, vpřed k~prá -- ci,
        zem al -- bán -- ská nás zve,
        jař -- mo se ztrá -- cí,
        svo -- bod -- ni jsme.
        Svo -- bo -- du má -- me,
        dnes my jsme při mo -- ci,
        do dí -- la hned se s~lás -- kou dá -- me,
        vzhů -- ru děl -- ní -- ci.
}

accompaniment = \chordmode {
        e2.:m | b2.:7 | b2.:7 | e2.:m |
        c2. | g2. | d2. | g2. |
        \repeat volta 2 {
                c2. | g2. | e2.:7 | a2.:m |
                a2.:m | e2.:m | a2:m b4:7 | e2.:m |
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
