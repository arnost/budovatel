\version "2.24.0"
\header {
        title = "Píseň bojovníků za mír"
        composer = "I. D. Chirescu"
        poet = "Gonciu D. Emil, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 338–339.
% V tisku čtyřhlasá úprava (dvě osnovy s akordovými značkami), zde jen horní hlas.
% Tisk: 𝄋 a repetice na začátku (sloky), uvnitř refrénu repetice s 1. a 2. voltou,
% na konci „Finale (ad libitum)“ od 𝄋 (opakování posledního verše). V závěrečném akordu
% je nad e2 v závorce ještě kosočtverečná nota (ad lib.), zde vynechána.
% T. 9 bez akordové značky (předchozí G), harmonicky C – doplněno C.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Marcia le moderato (Energico)" 4=104
        \autoBeamOff
  \partial 4
  \repeat volta 3 {
    c8. c16 |
    g4 g8. g16 d'4 c'8. b16 | c'4 g r4 a8. a16 |
    d4 d8. d16 g4 g8. g16 | e4~ e8 r r4 e8. g16 | c'4 c'8. c'16 a4 a8. a16 |
    d'2 b4 e'8. c'16 | d'4 e'8. c'16 d'4 e'8. c'16 | g'2. g'8.^\markup { \italic "Refrén" } f'16 |
    e'4^\markup { \italic "Risoluto" } e'8 e' c'4 b8 c' | a4 a r4 f'8. e'16 |
    d'4 d'8 c' b4 a8 b | g4~ g8 r r4 e8 f |
    \repeat volta 2 {
      g4 a8 b c'4 e'8 f' | e'8( g') g'2 g'8 g' |
    }
    \alternative {
      { g'4 f'8 e' d'4 c'8. c'16 | e'2~ e'8 r e8 f | }
      { g'4 f'8 e' d'4 e'8. d'16 | c'2~ c'8 r }
    }
  }
  \tag #'midi { \tempo 4=96 }
  c'8^\markup { \italic "Finale (ad libitum)" } c' |
  \tag #'midi { \tempo 4=88 }
  c'4^\markup { \italic "rall. e cresc." } c'8 c' d'4 d'8. d'16 |
  \tag #'midi { \tempo 4=72 }
  e'1\fermata \bar "|."
}

text = \lyricmode {
  Vši -- ku svor -- ně jde lid vše -- ho svě -- ta
  za svůj řád, za svou prav -- du se bít. __
  K~slun -- ci já -- sa -- vá pís -- ni -- čka vzlé -- tá,
  bu -- dem lé -- pe a krás -- ně -- ji žít. __
  Na svých lá -- nech jsme pá -- ny, jsme vol -- ni,
  ne -- vrá -- tí se nám tí -- ži -- vý čas. __
  Jsme my děl -- ní -- ci s~rol -- ní -- ky svor -- ní,
  pou -- to
  přá -- tel -- ství svá -- za -- lo nás. __ Jsme my
  přá -- tel -- ství svá -- za -- lo nás. __
  pou -- to přá -- tel -- ství svá -- za -- lo nás.
}

textB = \lyricmode {
  Do -- bře, chlap -- ci, se nám prá -- ce da -- ří,
  do -- ká -- žem a -- le, sou -- dru -- zi, víc __
  má -- me proč ce -- lí zá -- řit a smát se,
  tep -- lé přá -- tel -- ské slův -- ko si říct. __
}

textC = \lyricmode {
  Prav -- dě děl -- nic -- ké nás u -- čí Sta -- lin,
  bu -- du -- jem lep -- ší, krá -- sněj -- ší řád. __
  Ja -- ko ú -- te -- sy v~bou -- ři jsme stá -- li,
  ja -- ko val bu -- dem, sou -- dru -- zi, stát. __
}

accompaniment = \chordmode {
  \partial 4
  \repeat volta 3 {
    s4 |
    c2 g2 | c2. f4 |
    g1 | c1 | c2 f2 |
    d2:7 g4 c4 | g4 c4 g4 c4 | g1 |
    c2 f2 | f1 |
    g1 | c1 |
    \repeat volta 2 {
      c2 f4 g4:7 | c2. g4 |
    }
    \alternative {
      { c2 d2:m | e1:7 | }
      { c2 g2:7 | c2. }
    }
  }
  c4 | f1 | c1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
