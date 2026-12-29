\version "2.24.0"
\header {
        title = "Sadaři šťastný"
        subtitle = "Z „Kantáty o Stalinovi“"
        composer = "Jean Kurt Forest"
        poet = "Kuba, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 229–231. V tisku čtyřhlasý sbor bez akordových značek a bez
% tempového označení; zde jen nápěv (soprán). Soprán má v tisku na několika místech vlastní text nad osnovou
% („hla-do-vým“, „o-plý-vat“, „tvo-ři-vá“ místo „těž-ko“, „naf-tou“, „ru-ko“; v 1. voltě „na lid-ský rod“,
% alt „na náš rod“; ve 2. voltě „ten-to je sad“, alt „tvůj je sad“); podložen je hlavní text.

melody = \fixed c' {
        \clef treble
        \time 6/8 \key c \major \tempo 4.=60
        \autoBeamOff
  \partial 8 e8 |
  \repeat volta 2 {
    a8. b16 c'8 d'8 b8 e'8 | c'8 a8 b8 f8 e8 e8 |
    a8. b16 c'8 c'8 d'8 e'8 | e'8. d'16 c'8 b4 \breathe e8 |
    a8. b16 c'8 d'8 b8 e'8 | c'8 a8 b8 f8 e8 e8 |
    a8. b16 c'8 c'8 d'8 e'8 | e'8. d'16 c'8 e'4 \breathe c'8 |
    c'8. b16 a8 a8 b8 c'8 | d'8. c'16 b8 c'8 b8 \breathe e'8 |
    e'8. d'16 c'8 c'8 b8 e8 |
    \tempo "stentato" 4.=48
    a8. g16 f8 e4 \breathe e8 |
    \tempo "a tempo" 4.=60
    a8. b16 cis'8 d'8 b8 e'8 | cis'8 a8 b8 f8 e8 e8 |
    a8 b8 c'8 c'8 d'8 e'8 |
  }
  \alternative {
    { e'8. c'16 d'8 e'4 \breathe e8 | }
    { e'8. c'16 d'8 e'4 \bar "|." }
  }
}

text = \lyricmode {
  Je hla -- do -- vým těž -- _ ko vzdě -- lá -- vat ze -- mi
  a ží -- zni -- vým před ví -- nem šu -- mi -- vým stát,
  a o -- plý -- vat naf -- _ tou, ne -- ro -- sty vše -- mi
  a při tom jak že -- brák žít, ží -- zeň mít, hlad.
  Ach, ma -- lým tě dě -- lá hlad, zlým dě -- lá nou -- ze.
  Pán sto -- le -- tí mu -- sí žít bez vlast -- ních bot.
  Ty tvo -- ři -- vá ru -- _ ko, o -- svo -- boď z~pout zem
  a bla -- ho -- byt roz -- pro -- stři na lid -- ský rod. Když
  ten -- to je sad!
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
