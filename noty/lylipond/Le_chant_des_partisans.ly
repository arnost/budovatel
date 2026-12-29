\version "2.24.0"
\header {
        title = "Le chant des partisans"
        subtitle = "Píseň francouzských partyzánů"
        composer = "Anna Marly"
        poet = "Joseph Kessel a Maurice Druon, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 450–451.
% Tisk: D.S. al Coda e poi la Coda – po poslední sloce se od znaku segno zpívá po znak coda a pak coda.

partA = {
        g'4 g'8 a'8 b'4 b'8 a'8 | g'4 g'8 fis'8 e'4 d'8 fis'8 | e'4 d'2.~ | d'2. r8 d'8 |
        g'4 g'8 a'8 b'4 b'8 a'8 | g'4 g'8 fis'8 e'4 d'8 fis'8 | e'4 d'2.~ | d'2. r8 d'8 |
}

partB = {
        b'4 b'8 c''8 d''4 d''8 c''8 | b'8 a'8 b'8 c''8 g'4 fis'8 a'8 | e'4 d'2.~ | d'2. r8 d'8 |
        b'4 b'8 c''8 d''4 d''8 c''8 | b'8 a'8 b'8 c''8 g'4 fis'8 a'8 | e'4 d'2.~ | d'2. r8 d'8 |
}

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo "Marcia" 4=88
        \partial 8 d'8 |
        \tag #'layout { \mark \markup { \musicglyph "scripts.segno" } }
        \partA
        \tag #'layout { \mark \markup { \musicglyph "scripts.coda" } }
        \partB
        \tag #'layout { \textEndMark \markup \small \italic "D. S. al Coda e poi la Coda" \bar "||" \break
                        \mark \markup { \musicglyph "scripts.coda" \bold "Coda" } }
        \tag #'midi { \partA }
        b'4( b'8[ c''8] d''4 d''8[ c''8] | b'8[ a'8 b'8 c''8] d''4 b'8[ a'8] | b'1~ | b'1) \bar "|."
}

text = \lyricmode {
        Až k~nám, dru -- zi mí, za -- lé -- tá vra -- ní křik z~mrt -- vých plá -- ní.
        Až sem za -- zní -- vá spou -- ta -- né vla -- sti pláč bez u -- stá -- ní.
        Jde vpřed par -- ty -- zán, na o -- bra -- nu ze -- mě své v~boj se dá -- vá.
        Ty, kdož chtě -- li smrt, v~noč -- ním ti -- chu kru -- tá msta o -- če -- ká -- vá.
        Jdem
        Oh __
}

chordsA = \chordmode {
        g1 | c1 | d1:7 | d1:7 |
        g1 | c1 | d1:7 | d1:7 |
}

accompaniment = \chordmode {
        \partial 8 s8 |
        \chordsA
        g2 b2:m | e2:m a2:7 | d1:7 | d1:7 |
        g2 b2:m | e2:m a2:7 | d1:7 | d1:7 |
        \tag #'midi { \chordsA }
        g2 g2:7 | c2 d2:7 | g1 | g1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
