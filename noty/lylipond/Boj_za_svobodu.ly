\version "2.24.0"
\header {
        title = "Boj za svobodu"
        composer = "Hysen Pelingu"
        poet = "Hysen Pelingu, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 410–411.

melody = {
        \clef treble
        \time 2/4 \key f \major \tempo "Energicky" 4=104
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        a4 cis'8. e'16 | g'4~ g'8 f'16 e'16 | d'4~ d'8\fermata a'8 |
        bes'4~ bes'8 g'8 | es'8 es'8 g'8 bes'8 | a'4~ a'8 \breathe a'8 |
        cis''4~ cis''8 bes'8 | a'8 g'8 a'8 bes'8 | a'2~ | a'8 r8 r8 a'8 |
        g'8. f'16 e'8. d'16 | e'4. e'8 | e'2~ | e'8 r8 a'4 \bar "||"
        \key d \major
        \repeat volta 2 {
          \mark \markup { \italic "Refrén" }
          fis'4. d'8 | a8 a8 e'8. d'16 | fis'2~ | fis'8 \breathe d'8 d'8 d'8 |
          b'4. b'8 | cis''4 cis''8. cis''16 | a'2~ | a'8 r8 r8 a'8 |
          d''4. d''8 | d''4. b'8 | b'4. a'8 | a'2~ | a'8 a8 cis'8 e'8 | g'4. fis'8 |
        }
        \alternative {
          { e'4. d'8 | d'2~ | d'8 r8 r4 | }
          { cis''4. d''8 | d''2~ | d''8 r8 r4 \bar "|." }
        }
}

text = \lyricmode {
Věc svo -- bo -- dy ve -- lí všem na plá -- ních,
v~ho -- rách v~bo -- ji stát a po -- sled -- ním dnes ú -- to -- kem
nám na Ti -- ra -- nu ká -- že hnát.
Já kru -- po -- bi -- tím ku -- lek šel,
však jed -- né z~nich jsem již ne -- u -- šel,
když za svo -- bo -- du zdvih jsem zbraň,
jak čest -- ný sou -- druh par -- ty -- zán.
Par -- ty -- zán.
}

accompaniment = \chordmode {
        a2:7 | a2:7 | d2:m |
        g2:m | c2:m | d2:7 |
        a2 | a2 | d2:m | d2:m |
        g2:m | a2:7 | a2:7 | a2:7 |
        \repeat volta 2 {
          d2 | d2 | d2 | d2 |
          g2 | a2:7 | d2 | d2 |
          d2 | g2 | d2 | d2 | a2:7 | a2:7 |
        }
        \alternative {
          { d2 | d2 | d2 | }
          { d2 | d2 | d2 | }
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
