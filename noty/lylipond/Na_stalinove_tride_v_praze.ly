\version "2.24.0"
\header {
        title = "Na Stalinově třídě v Praze"
        composer = "V. Bělyj"
        poet = "G. Rublov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 29–30. Tisk je většinou dvojhlasý, zde jen horní hlas;
% v taktech „Sem ve čtyřicátém a pátém“ horní hlas pauzíruje a zpívá jen spodní, ten je zde.
% Stavba podle tisku: repetice pro 1. a 2. sloku, ve 3. sloce se od značky coda přejde na „Konec“.

partA = \fixed c' {
  f4 f8 g | a8[( d']) c' a | f4( g) | a4 r8 bes | a8[( f]) d bes | a8[( f]) g c |
  a4 r | r4 r8 c | f4 f8 g | a8[( d']) c' a |
}
partB = \fixed c' {
  d'4( c') | g4 r8 d' | c'8[( a]) f bes | a4 g8. g16 | f4 r |
  r4 r8 a, | d4 d8 a | g4 d8 g | f4.( d8) | d4 r8 g |
  a8[( f]) a c' | d'4 c'8 d' | g4 r | r4 r8 f |
  e4 e8 f | g8[( c]) f g | a4 b8. b16 | d'4 c'8 a |
  g4 c'8 e' | f'4 e'8 d' | c'4 r | r4 r8 c |
}
partC = \fixed c' {
  d'4(^\markup \italic "Konec." c') | g4 r8 d' | c'8[( f']) f bes | a4 g8. c'16 | f'2 ~ | f'8 r r4 \bar "|."
}

melody = {
        \clef treble
        \time 2/4 \key f \major \tempo 4=96
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \fixed c' { r4 r8 c }
  \tag #'layout {
    \repeat volta 2 { \partA \codaMark 1 \partB }
    \section \codaMark 1
    \partC
  }
  \tag #'midi { \partA \partB \partA \partB \partA \partC }
}

text = \lyricmode {
Na Sta -- li -- no -- vě tří -- dě v~Pra -- ze, kde šu -- mí lis -- tí kaš -- ta -- nů,
tam zpěv li -- du zní o od -- va -- ze vo -- já -- ků rus -- kých z~o -- něch dnů.
Sem ve čty -- ři -- cá -- tém a pá -- tém my hna -- li jsme se o zá -- vod
a ši -- ro -- kou a dlou -- hou tří -- dou pak ví -- těz -- ných u -- ral -- ských tan -- ků zněl hřmot.
"2. A"
sví -- tí již ra -- dost -- ných dnů no -- vý žár.
}

chA = \chordmode { f2 | f2 | f4 c4:7 | f4. g8:m | d4.:m g8:m | d4:m c4:7 | f2 | f2 | f2 | f4 a4:m | }
chB = \chordmode {
  bes4 d4 | g2:m | f4. c8:7 | f4 c4:7 | f2 |
  f2 | d2:m | g2:m | d2:m | d4.:m c8:7 |
  f2 | bes4 d4:7 | g2:m | g2:m |
  c2 | c2 | f4 e4:7 | a2:m | c2 | f4 g4:7 | c2 | c2 |
}
chC = \chordmode { bes4 d4:7 | g4.:m bes8 | f4. bes8 | f4 c4:7 | f2 | f2 | }

accompaniment = {
  \chordmode { s2 }
  \tag #'layout { \repeat volta 2 { \chA \chB } \chC }
  \tag #'midi { \chA \chB \chA \chB \chA \chC }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
