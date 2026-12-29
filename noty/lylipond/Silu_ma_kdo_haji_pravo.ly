\version "2.24.0"
\header {
        title = "Sílu má, kdo hájí právo"
        composer = "Vladimir Zacharov"
        poet = "Sergej Michalkov, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 18–20.
% Zpívá se: refrén, ženský sbor, refrén, mužský sbor, refrén (MIDI hraje celé pořadí).
% Dvojhlas v refrénu a trojhlas ženského sboru: zapsán jen horní hlas.
% Mužský sbor je v tisku v houslovém klíči pod osnovou; zapsán ve stejné (psané) výšce.
% Mužský sbor, takt 15: tisk má c4 c8 r8 r4 a8 + triola (o osminu víc), zapsáno r8 místo r4;
% takt 7: třetí nota (c16) má v tisku jen jeden praporek.

refrainM = \fixed c' {
  \textMark \markup \italic "Refrén"
  g4. g8 a8. a16 a8 a8 | g4 g8 r8 r4 r8. g16 |
  g4 g8. g16 a4 a4 | g4 g8 r8 r2 |
  a4 a8. a16 g4 g8. g16 | f2 e4 e8. e16 |
  d4 d8. d16 d4 d8. d16 | g8 g8 r4 r4 g8. a16 |
  b4. b8 a4 a4 | g8 r8 r4 r4 g8. a16 |
  b4 b8. b16 a4 a4 | g8 g8 r4 r2 |
  c'4 c'8. c'16 c'4 c'4 | c'8 a8 r4 r2 |
  b8 g8 r8 g8 b8 g8 r8 g8 | c'8 c8 r4 r2 |
  c'4 c'8. c'16 c'4 c'4 | d'8 a8 r4 r2 |
  b8 g8 r8 g8 b8 g8 r8 g8 | c'8 c8 r4 r2 |
}

womenM = \fixed c' {
  \textMark \markup \italic "Ženský sbor"
  b2. a4 | g1 | g2. fis4 | e1 |
  d4 d8. d16 b,4 d4 | e4 e4 r4 e4 |
  fis4 fis8 fis8 g4 g8 g8 | a4 a4 r2 |
  d'2. d'4 | b1 | b2. b4 | e1 |
  e4 e8. e16 f4 e4 | a2 e4 a4 | b2 b4. b8 | g1 |
}

menM = \fixed c' {
  \textMark \markup \italic "Mužský sbor"
  a,2 f,4 a,8. bes,16 | c1 |
  bes,4 c8. bes,16 a,4 bes,8. a,16 | g,1 |
  bes,2 g,4 bes,8. c16 | d1 |
  c4 d8. c16 b,4 c8. b,16 | a,2 r8. c16 c8. c16 |
  f4 f8 r8 r8. f16 f8. f16 | f4 f8 r8 r8. f16 f8. f16 |
  f4 e8 r8 r8. e16 e8. e16 | e4 e8 r8 r8. e16 e8. e16 |
  e4 d8 r8 r8. d16 d8. d16 | d4 d8 r8 r8. d16 d8. d16 |
  c4 c8 r8 r8 a,8 \tuplet 3/2 { a,8 bes, b, } | c8 r8 r4 r8. c16 c8. c16 |
  g4 f4~ f8. g16 f8. d16 |
  c4 bes,4~ \tuplet 3/2 { bes,4 bes,8 } \tuplet 3/2 { bes,8 c d } |
  f4 e4~ e8. f16 e8. c16 |
  b,4( a,4~ \tuplet 3/2 { a,4) a,8 } \tuplet 3/2 { a,8 b, c } |
  e4 d4~ d8. e16 d8. bes,16 |
  a,4 g,4~ \tuplet 3/2 { g,4 g,8 } \tuplet 3/2 { g,8 a, bes, } |
  c4 c4~ c4 c4 | f4 r4 r2 |
}

melody = {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=116
        \autoBeamOff
        \refrainM
        \tag #'layout { \bar "|." \textEndMark \markup \italic "Fine" }
        \tag #'midi { \bar "||" }
        \womenM \bar "||"
        \tag #'midi { \refrainM }
        \menM
        \tag #'midi { \refrainM }
        \bar "|."
}

refrainT = \lyricmode {
Sí -- lu má, kdo há -- jí prá -- vo! Buď So -- vě -- tům čest a slá -- va!
Zem na -- še hrad -- bou je mí -- ru, je -- ho jas ná -- ro -- dům svě -- ta dá -- vá.
Zno -- vu dě -- ti za -- bí -- jet chtě -- jí teď vra -- zi pl -- ní zlo -- by.
Ti, kdo nám vál -- kou hro -- zí, ko -- pou si sa -- mi své hro -- by.
Ti, kdo nám vál -- kou hro -- zí, ko -- pou si sa -- mi své hro -- by.
}

womenT = \lyricmode {
V~hrů -- zy čas, bí -- dy čas, za stra -- nou ze -- mě stá -- la,
s~ní ví -- těz -- nou ces -- tou se da -- la.
V~hrů -- zy čas, bí -- dy čas, v~srd -- ci náš vel -- ký Sta -- lin měl kaž -- dé -- ho z~nás.
}

menT = \lyricmode {
Zná dob -- ře náš lid šťast -- né -- ho ži -- vo -- ta cíl.
Má v~jed -- no -- tě štít, kr -- ví ji boj po -- svě -- til.
Jdou s~li -- dem rus -- kým smě -- lí Gru -- zín -- ci i U -- kra -- jin -- ci i O -- se -- tín -- ci.
Jdou s~ním Es -- ton -- ci, A -- zer -- baj -- džan -- ci, i Bě -- lo -- ru -- si, jde ná -- ro -- dů řad.
A v~ryt -- mu prá -- ce zem vi -- díš smát se, vše kve -- te jak bá -- seň, jak rů -- ží sad.
Blíž vel -- ké -- mu cí -- li jde vpřed a sí -- lí náš ví -- těz -- ný so -- vět -- ský řad.
}

text = \lyricmode { \refrainT \womenT \menT }

refrainC = \chordmode {
  c2 a2:m | c1 | c2 a2:m | c1 | f2 c2 | g2:7 c2 | d2:m d2:7 | g1 |
  g2 d2:7 | g1 | g2 d2:7 | g1 | c1 | f1 | g1:7 | c1 | f1 | d1:m | g1:7 | c1 |
}

womenC = \chordmode {
  g2. b4:m | e1:m | g2. b4 | c1 | g2 g2:7 | a1 | d2 a2:7 | d1 |
  g2. b4:m | e1:m | g2. b4 | c1 | g2 g2:7 | a1:m | g2 b2:m | g1 |
}

menC = \chordmode {
  f1 | c1 | c2:7 f2 | c1 | g1:m | d1 | d2:7 g2 | d2 c2:7 |
  f1 | bes1 | bes4 c2. | e1:m | g1 | g1:7 | c1 | c1 |
  f1 | bes1 | c1:7 | f1 | d1:m | g1:m | f2. c4 | f1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \refrainC \womenC \menC
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\markup \small \italic "Zpívá se v pořadí: refrén, ženský sbor, refrén, mužský sbor, refrén."

\score {
        \unfoldRepeats <<
          \new ChordNames { \refrainC \womenC \refrainC \menC \refrainC }
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
