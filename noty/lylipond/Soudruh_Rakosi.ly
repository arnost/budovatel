\version "2.24.0"
\header {
        title = "Soudruh Rákosi"
        composer = "Ferenc Szabó"
        poet = "István Raics, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 350–351.
% Refrén je v tisku dvojhlasý (tercie, sexty), zde jen horní hlas.
% Repetice od začátku platí pro tři sloky, refrén se zpívá po každé sloce.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Rozhodně" 4=96
        \autoBeamOff
        \repeat volta 3 {
          d4 d8. d16 d g4.. | a4 a8. a16 a b4.. | c'4 b a16 g4.. | d2 c4 r |
          d4 d8. d16 d g4.. | a4 a8. a16 a b4.. | c'4 b a16 g4.. | a2 a4 r |
          d'2^\markup { \italic "Refrén" } e'4 d' | g2 a | b4 c'8. b16 a g4.. |
          a2 b4 c' | d'2 e'4 d' | g2 a | b4 c'8. b16 a b4.. |
          g'1~ | g'4 r r2 |
        }
}

text = \lyricmode {
  Dnes ve všech kra -- jích ví -- těz -- ně vla -- jí
  vlaj -- ky na -- še ru -- dé.
  Pís -- ni -- čky no -- vé zní jed -- ním slo -- vem:
  S~Rá -- ko -- sim jdem všu -- de.
  Rá -- ko -- si v~bo -- ji sje -- dno -- til vše -- chen lid.
  Ví -- těz -- nou ces -- tou tvo -- jí jdem se za ště -- stí bít. __
}

accompaniment = \chordmode {
  \repeat volta 3 {
    g1 | d2 d16 g4.. | c1 | d1:7 |
    g1 | d2:7 d16:7 g4.. | c2:m g2 | d1 |
    b2:m e4:m b4:m | ees2:7 a2 | e4:m c8. e16:m b16:7 e4..:m |
    a2 b4 a4:m | b2:m e4:m b4:m | ees2:7 a2 | e4:m c4 d2:7 |
    g1 | g1 |
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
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
