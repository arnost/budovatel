\version "2.24.0"
\header {
        title = "Náš zpěv"
        composer = "Dmitrij Šostakovič"
        poet = "Konstantin Simonov, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 31–33. Refrén (sbor) je v tisku dvoj- až trojhlasý,
% zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Slavnostně" 4=84
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  r2 r4 a,4^"Solo" |
  d4 e8 fis g([ fis]) e b | a4.( fis8) e4 a, |
  d4 e8 fis g([ fis]) e d | fis2 ~ fis8 r a,4 |
  d4 e8 fis g([ fis]) e b | a4.( fis8) a4 a8([ b]) |
  cis'4 a8 e fis([ b]) fis gis | a2 ~ a8 r a,4 |
  d4 e8 fis g([ fis]) e b | a4.( fis8) e4 a, |
  d8([ e]) fis g a([ fis]) g a | b2 ~ b8 r b4 |
  b4 g8 fis e([ fis]) g b | a2 fis4 d |
  e4 e8 fis g([ e]) g b | d'1 ~ |
  d'8 r r4 r d^"Sbor" |
  \mark \markup \italic "Refrén"
  e2 d4 e | fis4.( g8) a4 d |
  e2 d4 e | fis4.( g8) a4 d |
  e4( fis) g b | a4( fis) a b |
  cis'2 ais4 gis | cis'2 ~ cis'8 r fis4 |
  gis2 fis4 gis | ais4( b) cis' fis |
  dis'2 cis'4 b | cis'2 fis4 fis |
  b2 e4 fis | g4( b) d' e' |
  fis'2 e'4. d'8 | d'2 ~ d'8 r r4 \bar "|."
}

text = \lyricmode {
Od a -- zov -- ských, od step -- ních plá -- ní až k~ú -- te -- sům, k~po -- lár -- ním krám,
od bří -- zek a mos -- kev -- ských strá -- ní až k~dý -- ma -- jí -- cím Ku -- ril -- lám
má ze -- mě mí -- ru šťast -- ně vzkvé -- tá, zem hr -- dá, ze -- mě ví -- těz -- ná,
jež v~mí -- ro -- vá i v~bouř -- ná lé -- ta si slá -- vu a čest do -- bý -- vá.
Zde dál člo -- věk vi -- dí i vol -- ně -- ji dý -- chá na vý -- slu -- ní sta -- lin -- ských skut -- ků a snů.
Ta lí -- bez -- ná zem je má lás -- ka a pý -- cha, všem ná -- ro -- dům zá -- ří do krás -- něj -- ších dnů!
}

accompaniment = \chordmode {
  s1 |
  d2 e4:m a4:7 | d2 a2:7 |
  d2. g4 | d1 |
  d2 e4:m a4:7 | d1 |
  a2 e2:7 | a1 |
  d2 e4:m a4:7 | d2 a2 |
  d1 | g2. b4:7 |
  e2:m g2 | d2 b2:m |
  e2:m g2 | d1 |
  d1 |
  g1 | d1 |
  g1 | d1 |
  e2:m g2 | d2. b4:7 |
  fis2 cis2:7 | fis1 |
  cis1:7 | fis1 |
  b2 fis2 | fis1 |
  g1 | g2. e4:7 |
  d2 a2 | d1 |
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
