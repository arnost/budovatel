\version "2.24.0"
\header {
        title = "Píseň Eponu"
        subtitle = "Řecká partyzánská"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 456–457. Tisk je trojhlasý, zde jen horní (melodický) hlas.
% Tisk má na začátku refrénu znaménko repetice bez ukončení; refrén se zde opakuje do konce.

melody = {
        \clef treble
        \time 2/4 \key bes \major \tempo "Pomalým pochodem" 4=84
        f'4 d''8. d''16 | d''8. d''16 d''8 c''8 | bes'8. c''16 d''4 | d''2 |
        f'4 d''8. d''16 | d''8. d''16 d''8. d''16 | es''8. d''16 c''4~ | c''2 |
        f'4 es''8. es''16 | es''8. es''16 es''8 d''8 | c''8. d''16 es''4 | es''2 |
        f'4 c''8. c''16 | c''8. c''16 c''8 es''8 | d''8. c''16 d''4~ | d''2 |
        f'4 d''8. d''16 | d''8. d''16 d''8 c''8 | bes'8. c''16 d''4 | d''2 |
        f'4 d''8. d''16 | d''8. d''16 d''8 d''8 | c''8. d''16 es''4~ | es''2 |
        d''4 es''8. d''16 | c''8 bes'8 a'8 g'8 | a'8. bes'16 c''4 | c''2 |
        f'4 c''8. c''16 | c''8. c''16 c''8 es''8 | d''8 c''8 bes'4~ | bes'2 |
        \repeat volta 2 {
                \tuplet 3/2 { f'8 g'8 a'8 } bes'4 | a'4 bes'8. a'16 | bes'8. c''16 d''4 | bes'2 |
                \tuplet 3/2 { f'8 bes'8 d''8 } f''4 | d''4 bes'8. bes'16 | a'8. g'16 a'4~ | a'2 |
                \tuplet 3/2 { f'8 a'8 bes'8 } c''4 | b'4 c''8. b'16 | c''8. d''16 es''4 | c''2 |
                \tuplet 3/2 { f''8 f''8 f''8 } f''4 | es''4 d''8. d''16 | c''8. c''16 bes'4~ | bes'2 |
        }
}

text = \lyricmode {
        My mlá -- dež zla -- tou zbra -- ní své -- ho mlá -- dí
        od -- váž -- ně, pev -- ně, hbi -- tě jdem se bít,
        nás na -- jde svět vždy tam, kde boj se svá -- dí,
        jdem v~zá -- pas, ná -- rod by moh' vol -- ně žít.
        Pro vol -- nost ná -- ro -- da a je -- ho ště -- stí
        hruď svo -- ji na -- sta -- ví -- me, jdem se rvát,
        své prá -- vo vy -- bo -- ju -- jem pev -- nou pě -- stí,
        náš ži -- vot svě -- tu snem se bu -- de zdát.
        Hr -- din -- ný šik náš, vý -- květ vla -- sti dě -- tí
        ra -- dost -- ně vpřed jde stá -- le dál a dál,
        vzne -- še -- ný žár nám ži -- vot, vů -- li svě -- tí,
        na po -- chod jdem, v~nás o -- heň ví -- ry vzplál.
}

accompaniment = \chordmode {
        bes2 | bes2 | g2:m | g2:m |
        bes2 | bes2 | f2:7 | f2:7 |
        f2:7 | f2:7 | f2:7 | f2:7 |
        f2:7 | f2:7 | bes2 | bes2 |
        bes2 | bes2 | g2:m | g2:m |
        bes2 | bes2 | bes4 es4 | es2 |
        bes2 | f2:7 | f2:7 | f2:7 |
        f2:7 | f2:7 | bes2 | bes2 |
        \repeat volta 2 {
                f4:7 bes4 | f2:7 | bes2 | bes2 |
                bes2 | bes2 | f2:7 | f2:7 |
                f2:7 | f2:7 | f2:7 | f2:7 |
                f2:7 | f2:7 | f4:7 bes4 | bes2 |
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
