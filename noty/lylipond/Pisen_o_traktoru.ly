\version "2.24.0"
\header {
        title = "Píseň o traktoru"
        composer = "Rudolf Maros"
        poet = "Lajos Kónya, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 372–373.
% V tisku sborová úprava (dvojhlas v houslovém klíči a klavírní/basová osnova, bez akordových
% značek), zde jen horní (melodický) hlas.
% Tisk označuje slovem „Refrén“ úvodní díl ve 3/4 i díl ve 4/4 („Modo poco rubato“); podle
% rýmů (sloky 2 a 3 rýmují AABB jako díl ve 4/4) a pokynu „Refrén“ za slokami je refrénem
% úvodní díl ve 3/4 a díl ve 4/4 je sloka. Takt „jako vodu pádla“ je označen ⊕, na konci
% str. 373 je CODA (⊕) – zde repetice s 1. voltou (návrat k refrénu) a 2. voltou (CODA).

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 3/4
        \autoBeamOff
  \repeat volta 4 {
    \time 3/4 \tempo "Allegro, radostně" 4=132
    d'2^\markup { \italic "Refrén" } a4 | c'2 g4 | e'4. d'8 d' c' | a2 a4 | d'2 a4 |
    g2 d8 d | a4 g f | e2 e4 | d'2 a4 | c'2 g4 |
    f'4. e'8 d' c' | g2 c'4 | d'2 a4 | g2 d4 |
  }
  \alternative {
    {
      \mark \markup { \musicglyph "scripts.coda" }
      a8 g f4 g | d2 d4 \bar "||"
      \time 4/4 \tempo "Modo poco rubato" 4=96
      a1 | a8 b c' d' c' b a d | a2 a4 r4 |
      a8 b c' d' c' b a f | e2 e4 r4 |
      d8 e f g a a g f | e2 a,4 r4 |
      d8 e f g a d' c' b | a2 a4 r4 |
    }
    {
      \time 3/4 \mark \markup { \musicglyph "scripts.coda" }
      a8 g f4 g | d2 d4 | a8[( g] f4 g) | bes2. |
      d'8[( c'] b4 c') | f'2. | d'2.\fermata \bar "|."
    }
  }
}

text = \lyricmode {
  Jas -- ný blan -- kyt bí -- lé mráč -- ky bráz -- dí,
  krás -- ná tou -- ha nám do srd -- ce pad -- la.
  V~dál -- ce pil -- ný trak -- tor če -- ří bráz -- dy,
  krá -- jí hlí -- nu
  ja -- ko vo -- du pád -- la.
  Hej!
  Pšen -- ku u nás mo -- ře ne -- po -- jí -- dá,
  za do -- ly a ho -- ra -- mi je bí -- da.
  Bo -- ha -- tá je na tra -- kto -- ry vís -- ka,
  cha -- sa u trak -- to -- rů buj -- ně výs -- ká.
  ja -- ko vo -- du pád -- la, hej, hej, hej, hej, hej.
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
