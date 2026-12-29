\version "2.24.0"
\header {
        title = "Milujeme svou zem"
        composer = "S. Wolpe"
        poet = "D. Ussow, česky J. Sládek"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 257–259. V tisku čtyřhlasá sazba (soprán a alt
% v houslovém, tenor a bas v basovém klíči) s akordovými značkami; zapsán jen soprán.
% Akordy v závorce (H), (e) jsou vynechány. V 6. taktu jsou „ny, jež“ (e'8. e'16) v sopránu malými notami.
% Druhý díl (alla breve) se v tisku zpívá dvakrát po sobě s jinou harmonizací (v textu dalších slok [: :]).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Mohutně, volně" 4=76
        \autoBeamOff
        \partial 4
    b,4 | e4 g8. fis16 e4 b,8 b, | fis4 a8. g16 fis4 b, | g4 c'8. b16 c'4 a8. g16 |
    fis4 a8. g16 fis4 fis | c'4 d'8. c'16 b4 fis8 fis | a4 c'8. b16 a4 e8. e16 |
    g4 b8. a16 g4 e8. g16 |
    \set Timing.measureLength = #(ly:make-moment 3/4)
    fis4 b8. b16 e'4\fermata \bar "||"
    \time 2/2 \tempo 2=48
    \partial 4 e4 |
    fis2 g4 e | fis2 g4 e | fis2 b4. b8 | b2. b4 |
    a2 b4 c' | b2 a4 g | fis2 g4 fis | e2 r4 fis |
    fis2 g4 e | fis2 g4 e | b2 c'4 e' | b2. b4 |
    a2 b4 c' | b2 a4 g | fis2 e4 d | b2. b4 |
    c'4 e'2 c'4 | a2 e | a4 g2 a4 | b2 r |
    c'4 e'2 c'4 | a2 e | g4 b2 g4 | e2. \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  Vždy mi -- lu -- jem zem, kde už ú -- rod -- né lá -- ny,
  zá -- vo -- dy, to -- vár -- ny ná -- le -- ží všem,
  kde děl -- ní -- ci, rol -- ní -- ci jsou na svém pá -- ny,
  jež ří -- dí i chrá -- ní stát a prá -- ci v~něm.
  Jsme svo -- bod -- ným před -- vo -- jem mo -- hut -- ných sil,
  my chrá -- ní -- me prá -- vo a zná -- me svůj cíl,
  jsme svo -- bod -- ným před -- vo -- jem mo -- hut -- ných sil,
  my chrá -- ní -- me prá -- vo a zná -- me svůj cíl.
  Chcem pro lid -- stvo ště -- stí a stá -- lý mír,
  pro lid -- stvo ště -- stí a stá -- lý mír.
}

accompaniment = \chordmode {
        \partial 4
    s4 | e1:m | b1 | e4:m c2 a4:m |
    b4 a:m b2 | a4:m d g d | a1:m |
    e1:m |
    \set Timing.measureLength = #(ly:make-moment 3/4)
    b2 e4:m |
    \partial 4 s4 |
    b2 e:m | b2 e:m | b1 | e1:m |
    d1 | g2 a4:m e:m | b2 e4:m b | e2.:m b4 |
    b2 e:m | b2 e:m | e2:m c | e2.:m g4 |
    d2 g4 a:m | e2:m d4 g | d2 e4:m d | g1 |
    c1 | a1:m | d4 g e:m d | g1 |
    c1 | a1:m | e2:m b | e2.:m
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
