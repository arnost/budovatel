\version "2.24.0"
\header {
        title = "Pomsta"
        composer = "Dhora Leka"
        poet = "Fatmir Gjata, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 414–415. Tečkovaný oblouček
% v t. 6 (ligatura pro další sloky) vynechán, noty odpovídají 1. sloce.

melody = {
        \clef treble
        \time 2/4 \key f \major \tempo "Pevně" 4=100
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        \partial 8 a'8 |
        a'4 g'8. f'16 | a'4~ a'8 r16 e'16 | g'4 f'8. e'16 |
        d'4 c'8 r16 d'16 | d''4 c''8. bes'16 | a'4 a'8 r16 g'16 |
        f'4 g'8. g'16 | a'4~ a'8 r16 a'16 | a'4 a'8. a'16 |
        d''4 a'8. a'16 | g'4 f'8. g'16 | a'4 a'8. a'16 |
        a'4 cis''8. d''16 | e''4 a'8. a'16 | g'4 f'8. e'16 | d'4 r8 a8 |
        \repeat volta 2 {
          a'4 g'8. f'16 | a'4~ a'8 r16 a'16 | g'4 e'8. e'16 |
          g'4~ g'8 r16 g'16 | g'4 a'8. bes'16 | c''4~ c''8 r16 bes'16 |
          a'8 g'8 f'8 e'8 |
        }
        \alternative {
          { d'4 r8 a'8 | }
          { d'4 r4 \bar "|." }
        }
}

text = \lyricmode {
Již zve -- dá se hlas a zní z~hlou -- bi hro -- bů
a moc -- ně jak slun -- ce teď za -- lé -- vá svět;
svým ty -- ra -- nům po -- msti se v~pří -- hod -- nou do -- bu,
ty li -- de náš, k~ú -- to -- ku, k~od -- ve -- tě vpřed!
Chce po -- mstěn již být, kdo hr -- din -- sky kles
za ná -- rod a lid, když svo -- bo -- du mu nes.
Chce nes.
}

accompaniment = \chordmode {
        \partial 8 s8 |
        d2:m | d2:m | g2:m |
        g4:m c4 | g2:m | d2:m |
        d2:m | a2:7 | d2:m |
        d2:m | g2:m | d2:m |
        a2 | a2 | a2 | d2:m |
        \repeat volta 2 {
          d2:m | d2:m | g2:m |
          g2:m | g2:m | c2 |
          f4. a8:7 |
        }
        \alternative {
          { d2:m | }
          { d2:m | }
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
