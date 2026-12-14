\version "2.24.0"
\header {
        title = "Koreo vpřed!"
        composer = "úprava Oldřich Flosman"
        poet = "český text Miroslav Kroh"
}

melody =  \fixed c' {
        \clef treble
        \time 2/4 \key aes \major \tempo 4=108
\repeat volta 3 {
c'8. c'16 c'4~ | c'2 | bes8 aes c'4 | f8. f16 aes4 | f4 c | c8. c16 f4 |
f8. f16 aes4 | aes4 bes | aes8 bes c'4 | es'8. es'16 c'4 | es'8 f'4 es'8 | c'2 | g2 |
f4 c' | c'4 bes8 aes | c'2~ | c'4 r | f8. f16 f'4~ | f'2 | f16 f8. f'4~ | f'2 |
aes4 f'8 c' | c'4 bes8[( c']) | f2~ | f4 r |
}
}

text = \lyricmode {
\set stanza = "1."
Ko -- re -- o! __ Za -- bi -- tí na ze -- mi le -- ží,
pro -- stři jim pra -- po -- ry ru -- dé, hed -- váb -- né,
bit -- va nám na -- po -- sled vzplá -- la,
Ko -- re -- a ne -- pad -- ne! __ Ná -- rod náš, __ bdě -- lá stráž, __
nám ve -- lí Kim Ir -- sen! __
}

textB = \lyricmode {
\set stanza = "3."
Sou -- dru -- zi, __ do bo -- je za na -- še štěs -- tí,
pra -- po -- ry zved -- ně -- te ru -- dé, hed -- váb -- né,
šav -- le a sa -- mo -- pal v_pěs -- ti,
Ko -- re -- a zví -- tě -- zí! __ Ná -- rod náš, __ bdě -- lá stráž, __
nám ve -- lí Kim Ir -- sen! __
}

accompaniment = \chordmode {
\repeat volta 3 {
s2 | s | s | s | s | s |
s2 | s4 es | aes2 | es4 aes | aes2 | c:m | c:m |
s2 | s | s | s | s4 des | des2 | s4 d:m | d2:m |
s2 | s4 c:7 | s2 | s |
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
          \new Lyrics \lyricsto "one" \textB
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
