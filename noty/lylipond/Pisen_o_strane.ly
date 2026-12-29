\version "2.24.0"
\header {
        title = "Píseň o straně"
        composer = "Ion Dragomir"
        poet = "C. Ghiban, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 291–292. Tisk je dvojhlas (horní osnova
% místy dvojhlasá, spodní osnova druhý hlas); zde jen horní (melodický) hlas a akordové značky.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Pochod" 4=112
        \autoBeamOff
        \partial 8 a8 |
        \repeat volta 4 {
          d'4 a8. fis16 b4 a8. g16 | fis4 e8. d16 a4. a8 |
          b4 b8. a16 g4 fis8. a16 | e2~ e4. fis8 |
          fis4 gis8. ais16 b4 b8. cis'16 | d'4 cis'8. b16 cis'4. a8 |
          fis'4 e'8. d'16 cis'4 b8. e'16 | a2~ a4 r8 a8 |
          d'4 a8. fis16 b4 a8. g16 | fis4 e8. d16 a4. a8 |
          b4 b8. a16 g4 fis8. a16 | e2~ e4. a8 |
          g4 g8. g16 fis4 fis8. fis16 | b4 cis'8. b16 cis'4. a8 |
          fis'4 e'8. d'16 cis'4 b8. cis'16 |
        }
        \alternative {
          { d'2~ d'4 r8 a8 | }
          { d'2~ d'4 r4 \bar "|." }
        }
}

text = \lyricmode {
Nad mou ze -- mí plá vy -- so -- kých pe -- cí žár,
jen mí -- ro -- vou prá -- ci v~ní zříš,
jdem v~zá -- ři -- vou dál bo -- ha -- tých, šťast -- ných jar,
jdem ke slun -- ci a ješ -- tě výš.
U nás kaž -- dý děl -- ník má v~srd -- ci svou vlast
a nád -- he -- ru bu -- dou -- cích let,
svou krev by dal za stra -- nu, jež u -- čí nás,
jak ví -- tě -- zit na ces -- tě vpřed. \skip 1 jí.
}

accompaniment = \chordmode {
        \partial 8 s8 |
        \repeat volta 4 {
          d2 a2:7 | d1 | g2 a4:7 d4 | e2:7 a2 |
          fis2:7 b2:m | e2:7 a2 | d2 a4 e4:7 | a1 |
          d2 g2 | d4 a4 d2 | g2. d4 | e2:7 a2 |
          a2 d2 | g4 e4:7 a2 | d2 a2:7 |
        }
        \alternative {
          { d1 | }
          { d1 | }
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
