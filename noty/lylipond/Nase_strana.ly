\version "2.24.0"
\header {
        title = "Naše strana"
        composer = "Georgi Zlatev-Čerkin"
        poet = "K. Maslarski"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 128–129, smíšený sbor; zde jen soprán.
% V obou voltách drží soprán g'' celý takt, slova „naše stráž!“ / „vždy jen vpřed!“ zpívá alt
% (v zápisu spodní hlas, v MIDI jen soprán). Repetice začíná v tisku až u „stalinskou vůlí“,
% volty mají slova konců 1. a 2. sloky. Značky akordů v tisku u této písně nejsou.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Slavnostně" 4=96
        \autoBeamOff
  g4 g8. g16 c'4 b8. c'16 | d'4 c'8. d'16 e'4 c' |
  f'4 e'8. d'16 e'4 c'8. e'16 | d'2~ d'4 r |
  a4 a8. a16 d'4 cis'8. d'16 | e'4 d'8. e'16 f'4 d' |
  e'4 d'8. c'16 d'4 c'8. b16 | c'2. r4 \bar "||"
  b2 a4 b | \tuplet 3/2 { d'8 c' b } \tuplet 3/2 { a g a } b4 a |
  g4 fis8. g16 c'4 b8. d'16 | a2~ a4 r |
  \repeat volta 2 {
    b4 b8. b16 d'4 d'8. d'16 | g'4 g'8. e'16 d'4 b |
    e'4 d'8. c'16 d'4 e'8. fis'16 |
  }
  \alternative {
    {
      \tag #'layout { << { \voiceTwo g4 a8. c'16 b4( a) } \new Voice { \voiceOne g'1 } >> \oneVoice }
      \tag #'midi { g'1 }
    }
    {
      \tag #'layout { << { \voiceTwo g4 c'8. a16 b2 } \new Voice { \voiceOne g'1 } >> \oneVoice }
      \tag #'midi { g'1 }
      \bar "|."
    }
  }
}

text = \lyricmode {
  Slá -- va ti, rod -- ná ty stra -- no, ó, slá -- va,
  šťa -- sten je dnes -- ka tvůj lid.
  Výš za -- vlaj, pra -- po -- re tří -- dy, jež vstá -- vá,
  v~prá -- ci a v~bo -- ji chcem žít.
  Ty, stra -- no, ná -- ro -- du sto -- jíš vždy v~če -- le,
  kaž -- dým dnem víc sí -- ly máš,
  sta -- lin -- skou vů -- lí nás po -- bí -- zíš smě -- le,
  mí -- ru jsi po -- sel a stráž, na -- še stráž!
  vpřed, vždy jen vpřed!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
