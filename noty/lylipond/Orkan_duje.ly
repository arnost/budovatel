\version "2.24.0"
\header {
        title = "Orkán duje"
        composer = "Gü Si-Sien"
        poet = "Ma Fong-Tou, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 91–93. V tisku bez akordových značek.
% Refrén dvojhlasně (dolní hlas s vlastním textem); přepsán jen horní hlas, akcenty vynechány.
% Takt 12 („ích“): v tisku a'8 a čtvrťová pomlka (jen 3/8); opraveno na a'4 jako v opakování (takt 21).

melody = \relative c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Tempo di marcia" 4=116
        \autoBeamOff
  \repeat volta 2 {
    \partial 4 g'4 | a2 | a4. c8 | a4 g | r8 f8 g a | c4. c8 |
    d4. a8 | c2 | c4 r | g4 d' | c4. a8 | f4 g8 g | a4 r |
    c8 c4 c8 | a4 c | d4 e8. e16 | d2 | c4 r |
    g4 d' | c4. a8 | f4 g8 g | a4 r | d,8 d4 c8 |
    c'4 c | g8 a4 a8 | g2 | f4 r | a8. a16 a4 | a4 a |
    a8. a16 f4 | d2 | g4 g8. g16 | g8. g16 g4 | f8. a16 c4 |
    c4. f,8 | f'4 e | d8 d c4 | a4. c8 | d2 |
    d4 r8 a8 | c4 c | c,8 d c4 | c'4 c~ | c4 g8([ a]) | f4 f'8.^"Refrén" e16 |
    d2 | c4. d8 | c8. bes16 a4 | g4 r |
    a4 a | a4. a8 | a8. g16 f8 d | f4 c'8. c16 |
    c4 f8. e16 | d2 | c4. d8 | c8. bes16 a4 | g4 r8 c,8 |
  }
  \alternative {
    { c'2 | c4. c,8 | a'4 g8. a16 | g2 | f2~ | f8 r8 }
    { \set Timing.measurePosition = #ZERO-MOMENT c'2 | c4. a8 | d4 c8. a16 | c2 | f2~ | f4 \bar "|." }
  }
}

text = \lyricmode {
Or -- kán du -- je v~bou -- ři,
a srd -- ce ná -- ro -- dů se bou -- ří,
po -- vsta -- ne lid v~ko -- lo -- ni -- ích
za svo -- bod -- ný, šťast -- ný, slu -- neč -- ný smích.
Po -- vsta -- ne lid v~ko -- lo -- ni -- ích
za svo -- bod -- ný, šťast -- ný, slu -- neč -- ný smích.
Řek sta -- rých vo -- du v~kr -- vi jen zříš,
o -- ko -- vy zlo -- mil lid v~hr -- din -- ském bo -- ji.
Ú -- toč -- ní -- ky tres -- tá již zká -- zou
a pra -- por ví -- těz -- ný zdví -- há zas výš.
Zdvih -- ni zbraň, dej se v~hr -- din -- ský boj.
A -- si -- e zas bu -- de pa -- třit nám,
zvih -- ni zbraň, rod -- nou zem braň a pra -- por náš
zdvih -- ni výš, smě -- le výš k~slun -- ci zítř -- ků.
výš, smě -- le výš k~slun -- ci zítř -- ků.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
