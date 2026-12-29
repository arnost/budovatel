\version "2.24.0"
\header {
        title = "Si me quieres escribir"
        subtitle = "Píseň ze španělské občanské války"
        composer = "Na lidový nápěv"
        poet = "Český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 463. Tisk neuvádí tempo.

melody =  \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo 4=104
\partial 4 d8 d |
d'8 d d c d4. c8 | d4. c8 bes a g fis |
g4 d2. ~ | d2. d8 d |
d'8 d d c d4. c8 | d4. c8 bes a g fis |
g8 g g a bes g a f! | g g g g f4. g8 |
es4. es8 d4 d | \time 2/4 r2 |
\time 4/4 g4 g g8 bes a g | f4 f es es |
es8 g f es d4 es( | d2) r2 \bar "|."
}

text = \lyricmode {
Psa -- ní -- čko mně mi -- lá pí -- še,
na poš -- tu s~ním ry -- chle bě -- ží,
psa -- ní -- čko mně mi -- lá pí -- še,
na poš -- tu s~ním ry -- chle bě -- ží.
Do -- sta -- nu je v~o -- hni bo -- jů,
v~prv -- ních řa -- dách u Gan -- de -- sy,
do -- sta -- nu je v~o -- hni bo -- jů,
v~prv -- ních řa -- dách u Gan -- de -- sy.
}

accompaniment = \chordmode {
s4
g1:m g2.:m d4:7
g1:m g1:m
g1:m g2.:m d4:7
g2.:m d4:m g2:m bes2
c2:m d2:7 s2
g1:m bes2 c2:m
c2:m d2:7 d1:7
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
