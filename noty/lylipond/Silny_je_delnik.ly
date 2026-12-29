\version "2.24.0"
\header {
        title = "Silný je dělník"
        composer = "Ma-Ko"
        poet = "Ma-Ko, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 96–97. V tisku bez akordových značek.
% Takt 7 („Dí-vá“): v tisku c''8 c''4. d''8, tj. pět osmin v taktu 2/4; ponecháno jako takt 5/8.

melody = \relative c' {
        \clef treble
        \time 2/4 \key bes \major \tempo "Allegro" 4=126
        \autoBeamOff
  f8 f4 d8 | bes'4 bes | f4. g16([ f]) | d4 r |
  f8 d bes' bes | f8 g16([ f]) d4 |
  \time 5/8 c'8 c4.( d8) | \time 2/4 g,8([ f]) g4 |
  bes4. d,8 | f4 r | c'8 d f, g | bes8 d, f4 |
  g8 g4 f8 | bes8. g16 f8 g | c8 c4 bes8 | d8. c16 bes8 c |
  d8 d4 f8 | d8 c d4 | d8 c16 d f,8 g | bes4 r8 f8 | d'4.( c8) |
  \repeat volta 2 {
    d8 d16 c d8 c | bes16 bes bes d, f4 |
    d'8 d16 c d8 c | bes8 bes16([ d,]) f4 |
  }
  bes8. g16 bes8 bes | r8 bes d,4 | d8 d16 d bes'8 bes | f8 g f4 |
  d8 d16 d bes'8 bes | f8 g f4 |
  d'8 g, bes bes16 bes | d8 g, bes4 | d8 g, bes bes16 bes | d8 g, bes4 |
  d8 r g, r | d'8 r g, r |
  d'8 d4 f8 | d8 c d4 | d8 c16([ d]) f,8([ g]) | bes2 \bar "|."
}

text = \lyricmode {
Sil -- ný je děl -- ník, sta -- ví svět,
mla -- dou pra -- cí sta -- ví svět.
Dí -- vá se vpřed, stá -- le vpřed,
ve -- se -- le se dí -- vá vpřed.
To -- vár -- ny, do -- ly, měs -- ta,
ros -- tou pod je -- ho ru -- kou pros -- tou,
vždyť ne -- ní sám. Vlast no -- vou sta -- ví nám.
Hej, hej,
Roz -- to -- čí stro -- je, do prá -- ce se dá,
na -- vždy již pá -- nům sbo -- hem dá.
E -- ja, e -- ja ó hé.
Kla -- di -- vo zvo -- ní, má svou řeč,
ko -- vář ti ku -- je no -- vý meč,
a -- by lid mo -- hl vol -- ně žít,
v~svo -- bod -- né ze -- mi vol -- ně žít,
ej, ej, ej, ej,
hr -- din -- ský čín -- ský lid svo -- bod -- ně žít!
}

textB = \lyricmode {
\repeat unfold 57 { _ }
Šťas -- ten je děl -- ník, tvo -- ří bu -- dou -- cnost,
k~slu -- neč -- ným zítř -- kům sta -- ví most.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
