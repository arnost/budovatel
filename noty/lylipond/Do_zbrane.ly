\version "2.24.0"
\header {
        title = "Do zbraně"
        subtitle = "Řecká partyzánská"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 455.

melody = {
        \clef treble
        \time 2/4 \key g \major \tempo "Pochodem" 4=112
        b'4 b'8 a'8 | g'8 fis'8 e'4 | d'4 e'8 fis'8 | g'4 d'4 |
        d'4 fis'8 g'8 | a'8 b'8 c''4 | a'4 b'8 c''8 | d''2 |
        d''8. d''16 d''4 | d''8. d''16 d''8 e''8 | d''8[( c''8]) b'8 a'8 | g'4 d'4 |
        d'4 fis'8 g'8 | a'8 b'8 c''4 | a'4 b'8 c''8 | d''2 |
        d''8. d''16 d''4 | d''8. d''16 d''8 e''8 | d''8[( c''8]) b'8 a'8 | g'4 d'4 |
        d'4 fis'8 g'8 | a'8 b'8 c''4 | a'4 d''8. fis'16 | g'2~ | g'4 r4 \bar "|."
}

text = \lyricmode {
        Hřmí vr -- chol o -- lymp -- ský, blesk ble -- sky stí -- há,
        A -- gra -- fy hu -- čí proud, zříš zem se chvít,
        do zbra -- ně, do zbra -- ně, ať ná -- rod se zdví -- há,
        vol -- nost si ne -- kou -- píš, pojď si ji vzít.
        Do zbra -- ně, do zbra -- ně, ať ná -- rod se zdví -- há,
        vol -- nost si ne -- kou -- píš, pojď si ji vzít!
}

accompaniment = \chordmode {
        g2 | c2 | g2 | g2 |
        d2:7 | d2:7 | d2:7 | g2 |
        d2 | g2 | d2:7 | g2 |
        d2:7 | d2:7 | d2:7 | g2 |
        d2:7 | d2:7 | d2:7 | g2 |
        d2:7 | d2:7 | d2:7 | g2 | g2 |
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
