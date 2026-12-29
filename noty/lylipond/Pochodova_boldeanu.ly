\version "2.24.0"
\header {
        title = "Pochodová"
        composer = "G. Boldeanu"
        poet = "St. Gheorghiu, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 328–329.
% V refrénu tisk dvojhlasý (od „Však my se cvičíme“) a nad ním výkřiky „Hej“ (dlouhá nota),
% zde jen horní hlas. Na konci tisku „Fine“ a výkřik (nota s křížkovou hlavičkou) na 2. dobu – vynechán.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key a \major \tempo "Pochodem" 4=116
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
  \partial 4 e4 |
  \repeat volta 2 {
    cis'4 cis'8. b16 | a4 cis'8. e'16 | b2~ | b8 r e4 |
    b4 b8. a16 | gis4 b8. cis'16 | a2~ | a8 r e4 |
    fis4 fis8. gis16 | a4 a8. b16 | cis'2~ | cis'8 r cis'4 |
    b8. b16 fis8. a16 |
  }
  \alternative {
    { b4 cis' | b2~ | b8 r e4 | }
    { b4 cis' | a2~ | a8 r a4 \bar "||" }
  }
  d'8.^\markup { \italic "Refrén" } d'16 d'8. d'16 | d'8 r a4 | cis'8. cis'16 cis'8. cis'16 | cis'8 r e8. [ fis16 ] |
  gis4 b | d'8. d'16 cis'8. d'16 | e'2~ | e'8 r a4 |
  fis'8. fis'16 d'8. e'16 | fis'8 r a4 | e'8. e'16 cis'8. d'16 | e'8 r e8. [ fis16 ] |
  gis4 b | d'8. d'16 cis'8. b16 | a2~ | a8 r r4 \bar "|."
}

text = \lyricmode {
  Zem du -- ní, když po -- cho -- du -- jem, __
  jde z~to -- vár -- ních ko -- mí -- nů dým __
  a mi -- stři z~dí -- len zdra -- ví nás __
  a mi -- stři z~dí -- len zdra -- ví
  nás. __ I
  sou -- dru -- hů. __ I
  z~dí -- len, sou -- dru -- zi, i ze sa -- mot a vsí, z~va -- šich
  ví -- těz -- ství se ra -- du -- jem. __ Však
  my se cvi -- čí -- me, svou chrab -- rost tu -- ží -- me, o -- pa --
  tru -- jem po -- koj -- nou svou zem. __
}

textB = \lyricmode {
  \skip 4
  nám ú -- směv na tvá -- ři hrá, __
  i děl -- ní -- kům od sou -- stru -- hů, __
  když k~to -- vár -- ně po -- cho -- du -- jem, __
  tu zá -- ří o -- či
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 2 {
    a2 | a2 | e2:7 | e2:7 |
    e2:7 | e2:7 | a2 | a2 |
    d2 | d2 | a2 | a2 |
    b2:7 |
  }
  \alternative {
    { e4:7 b4:7 | e2:7 | e2:7 | }
    { e2:7 | a2 | a2 | }
  }
  d2 | d2 | a2 | a2 |
  e2:7 | e2:7 | a2 | a2 |
  d2 | d2 | a2 | a2 |
  e2 | e2:7 | a2 | a2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
