\version "2.24.0"
\header {
        title = "Pozdrav Číně"
        composer = "Arkadij Ostrovskij"
        poet = "Alexandr Žarov, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 25–26.
% Refrén (sbor) je v tisku dvojhlasý, zapsán horní hlas (i ve 3. voltě, kde končí na f'').

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Mírně" 4=92
        \autoBeamOff
  \repeat volta 3 {
    r8 c'8 a8 f8 | bes8 c'8 a8 g8 | f4 e8 f8 | d4 g8 r8 |
    a4 c'4 | d'8 c'16[( bes16]) a8 g8 | f2~ | f4 r4 |
    r8 c'8 a8 f8 | bes8 c'8 a8 g8 | f4 e8 f8 | d4 g8 r8 |
    a4 c'4 | d'8 c'16[( bes16]) a8 g8 | d2~ | d8 r8 \textMark \markup \italic "Refrén" e8 f8 |
    g4 f16[( g16]) d8 | c4 g8 a8 | bes4 a8 g8 | d4 d8 r8 |
    d'4 c'4 | bes8 a8 g8 f8 | e4 d4 | c2 |
    r8 f8 f'8\fermata es'8 | d'8 f'8 c'8 bes8 | a4 d'8 c'8 | g4 bes8 r8 |
    a4 c'4 |
  }
  \alternative {
    \volta 1,2 { d'8 c'16[( bes16]) a8 g8 | f2~ | f4 r4 | }
    \volta 3 { \textMark \markup \italic "Konec" d'8 c'16[( bes16]) a8 c'8 | f'2~ | f'4 r4 \bar "|." }
  }
}

text = \lyricmode {
Ta zprá -- va při -- lét -- la do kol -- cho -- zu v~říj -- nu,
s~lás -- kou u -- ví -- tal ji lid.
Vždyť ru -- dé slun -- ce ob -- ja -- lo vol -- nou Čí -- nu,
v~dál se ší -- ří je -- ho svit!
Vy -- leť, stí -- hač -- ko, výš, nad rod -- nou do -- mo -- vi -- nu,
po -- slyš na -- še hla -- sy, nes je v~dál!
Tam po -- zdrav svo -- bod -- nou a ví -- těz -- nou Čí -- nu, kde se
lid svým pá -- nem stal!
lid svým pá -- nem stal!
}

accompaniment = \chordmode {
  \repeat volta 3 {
    f2 | c2:7 | d2:m | g4:m c4:7 | f2 | c2:7 | f2 | f2 |
    f2 | c2:7 | d2:m | g4:m c4:7 | f2 | c2:7 | d2:m | d2:m |
    c4 g4:7 | c2 | a2:7 | d2:m | bes4 f4 | g2:m | c2:7 | c2:7 |
    f2:7 | bes2 | d2:7 | g4:m c4:7 | f2 |
  }
  \alternative {
    \volta 1,2 { g4:m c4:7 | f2 | f2 | }
    \volta 3 { g4:m c4:7 | f2 | f2 | }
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
