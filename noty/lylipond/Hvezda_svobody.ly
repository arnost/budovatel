\version "2.24.0"
\header {
        title = "Hvězda svobody"
        composer = "Endre Székely"
        poet = "Zsuzsa Gál, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 358–359.
% Refrén je v tisku dvojhlasý, zapsán jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key as \major \tempo "Ne příliš rychle" 4=100
        \autoBeamOff
  es4 as8. bes16 c'4. c'8 | c'8. es'16 c'8. bes16 c'2 |
  es4 as8. bes16 c'4. c'8 | c'8 bes8 c'8. d'16 es'2 |
  f'4 es'8. des'16 c'4. f'8 | des'8 es'8 des'8 c'8 bes4 as4 |
  g4 as8. bes16 c'8. bes16 c'8. d'16 | es'2 r2 \bar "||"
  \repeat volta 2 {
    \mark \markup { \italic "Refrén" }
    c'8. des'16 es'8. c'16 as2 | g8. as16 bes8. bes16 bes8. g16 es4 |
    c'8. as16 bes4 c'4 c'8. as16 | bes2. r4 |
    c'8. des'16 es'8. c'16 as2 | g8. as16 bes8. bes16 bes8. g16 es4 |
  }
  \alternative {
    { c'8. des'16 es'4 c'8 as8 bes8. g16 | as2 r2 }
    { c'8. des'16 es'4 c'8 as8 bes8. es'16 | as'1 \bar "|." }
  }
}

text = \lyricmode {
Pojď v~bo -- ji, v~prá -- ci svo -- je srd -- ce kout,
braň šťast -- ný řád bez ú -- str -- ků a pout.
Zá -- ři -- vá hvěz -- da nad Ma -- ďar -- skem vze -- šla,
sví -- tí nám na da -- le -- kou pouť.
Té -- to ze -- mě lid hvěz -- du svou si ne -- dá vzít,
bu -- de s~ní šťast -- ně -- ji žít.
Vlaj -- ka na -- še vlá, srd -- ce na -- še hr -- dě plá,
ná -- rod náš nic už ne -- zdo -- lá.
ná -- rod náš nic už ne -- zdo -- lá.
}

accompaniment = \chordmode {
  as1 | as4 es4:7 as2 | as2 f2:m | bes2:7 es2 |
  des2 f2:7 | bes1:m | es2 bes2:7 | es1 |
  \repeat volta 2 {
    as1 | es1 | bes4:7 es4 bes2:7 | es2. es4:7 |
    as1 | es1 |
  }
  \alternative {
    { as2 bes4:7 es4 | as1 }
    { as2 bes4:7 es4 | as1 }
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
