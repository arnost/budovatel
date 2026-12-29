\version "2.24.0"
\header {
        title = "Partyzáni z Teďudo"
        composer = "Kim Sun-Nam"
        poet = "Pak Čan-Mo, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 107. Tisk je klavírní úprava; zde jen horní
% (melodický) hlas. Instrumentální úvod (2 takty), spodní hlas „la la la“ a ostinato vynechány.
% První volta platí pro 1. a 2. sloku, druhá („rudý je prapor náš“) pro 3. sloku.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Mírně rychle" 4=100
        \repeat volta 3 {
          bes2 c4. bes8 | f4 g8. g16 d4 r | g4 f8. g16 bes4 f | d'2. r4 |
          bes2 c4. bes8 | f4 g8. g16 d2 | g4 f8. g16 bes4 f | bes2. r4 |
          g'1 | bes,2 r4 bes8 c | d2 bes4 f' | d2. r4 |
          g1 | bes,2. bes8 c |
        }
        \alternative {
          { d8 d4 c8 f4 d | g,4 r r2 | }
          { d'8 d4 c8 f4 d | g1 | }
        }
        \bar "|."
}

text = \lyricmode {
Pří -- krý kde vý -- mol a sráz,
tam náš lid zná se bít.
Žár ví -- ry plá ve všech nás,
má -- me v~něm pev -- ný štít.
Slá -- vu par -- ty -- zán všu -- de má,
náš ná -- rod již
z~Te -- ďu -- do re -- ky zná.
ru -- dý je pra -- por náš.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          s1*8 |
          g1:m | es2. g4:m | bes1:7 | bes1 |
          g1:m | es1 |
        }
        \alternative {
          { d2:7 d:m | g1:m | }
          { d2:7 d4:m d | g1 | }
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
