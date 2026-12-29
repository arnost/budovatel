\version "2.24.0"
\header {
        title = "Vzhůru, Francie"
        subtitle = "Pokroková píseň francouzské mládeže"
        poet = "Český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 454. Předehra jen horním hlasem.

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo "Moderato" 4=92
        \partial 4 c''4\f |
        b'2( a'8.[ b'16] c''8.[ b'16] | g'4) g'4-^ g'2 \bar "||"
        g'4~\mf g'8. fis'16 g'8. a'16 b'8. c''16 | b'2 g'4 r8. d'16 |
        g'4 g'8. fis'16( g'8.) a'16 b'8. c''16 | a'2 r4 b'8. c''16 |
        e''4~ e''8. d''16-. b'4-. d''4-. | d''4~ d''8. c''16( a'8) r8 c''4 |
        b'2 a'8. b'16 c''8. b'16 | g'8 r8 g'4 g'2\fermata \bar "||"
        \mark \markup \italic "Refrén"
        d'4\< g'4 a'4.\! r16 b'16 | c''8. b'16 a'8. g'16 a'4. r16 b'16 |
        c''8. b'16 a'8. g'16 a'4 b'4 | e'4 d'4 e'2 |
        d'4 g'4 a'4. r16 b'16 | c''8. b'16 a'8. g'16 a'4. r16 d''16 |
        c''8. b'16 a'8. g'16 a'4 b'4 | d'4 e'8. fis'16( g'2) \bar "|."
}

text = \lyricmode {
        \repeat unfold 4 { \skip 1 }
        K~zí -- třkům s~ná -- mi ná -- rod vsta -- ne
        a zlo -- mí škůd -- ce po -- sled -- ní.
        Pro čest vla -- sti mi -- lo -- va -- né
        náš zpěv svor -- ně ko -- lem zní, teď zní.
        Svo -- bo -- du my věč -- ně bu -- dem ctít,
        ji chce -- me vy -- do -- být všem ná -- ro -- dům.
        Svo -- bo -- du a ni -- kdy po -- ro -- bu,
        my v~pís -- ni svo -- bo -- du chcem o -- sla -- vit.
}

accompaniment = \chordmode {
        \partial 4 s4 |
        s1 | s1 |
        g1 | g1 | g1 | d2 g2 |
        c2 g2 | d1 | g2 d2:7 | g1 |
        g1 | d1:7 | d2.:7 b4:7 | e2:m c2 |
        g1 | d1:7 | d1:7 | g4 d4 g2 |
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
