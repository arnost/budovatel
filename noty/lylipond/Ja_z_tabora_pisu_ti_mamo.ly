\version "2.24.0"
\header {
        title = "Já z tábora píšu ti, mámo"
        composer = "St. Georgescu"
        poet = "C. Ghiban, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 334–335.
% Tisk: poslední řádek refrénu označen ⊕, na konci CODA – zde zapsáno jako repetice
% s 1. voltou (⊕, návrat k další sloce) a 2. voltou (CODA).
% Refrén t. „mám dobrou zbraň“: šestnáctina v tisku bez křížku (a1), na obdobném místě
% ve 2. polovině refrénu s křížkem a v taktu před ní platí ais1 – opraveno na ais1.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key e \major \tempo "Volně" 4=84
        \autoBeamOff
  \repeat volta 2 {
    b,8 e gis b | a8 fis e r | gis8. b16 e'8 e' |
    gis8 a b cis' | b2~ | b4~ b8 r | cis'8. b16 a8 a |
    b8 a gis r | b,8 e gis b | a8. gis16 fis8 gis |
    e2~ | e4~ e8 r | b,8 e gis b | a8 fis e r |
    gis8. b16 e'8 e' | gis8 a b cis' | b2~ | b4~ b8 r |
    cis'8 a fis gis | a8 cis' b4 | a8 gis fis e | gis2 |
    cis8 dis e fis | gis8 cis' b4\fermata | ais8 fis dis' cis' | b4\fermata r8 b8 \bar "||"
    a4^\markup { \italic "Refrén" } fis8 gis | a4 gis8. a16 | b4 gis~ | gis8 r cis'4 | b8 ais gis ais |
    cis'4 b8. ais16 | b2~ | b4 r8 b | a8. gis16 fis8 gis | a8 fis gis a |
    b8 gis a b | cis'4. cis'8 | dis'8 b cis' a | b8 gis a fis |
    e2~ | e4 r8 b | a4 fis8 gis | a4 gis8. a16 | b4 gis~ |
    gis8 r cis'4 | b8 ais gis ais | cis'4 b8. ais16 | b2~ | b4 r8 b |
    a8. gis16 fis8 gis | a8 fis gis a | b8 gis a b | cis'4\fermata r8 e'8 |
  }
  \alternative {
    { \mark \markup { \musicglyph "scripts.coda" } dis'8 cis' b gis | a8. b16 gis8 fis | e2~ | e4 r4 | }
    { \mark \markup { \bold "CODA" } dis'8 cis' b gis \breathe | a8. b16 cis'8 dis' | e'2~ | e'4 r4 \bar "|." }
  }
}

text = \lyricmode {
  Ví -- tr v~há -- ji u -- ti -- chá,
  slun -- ce už se klo -- ní k~ob -- zo -- ru __
  a náš od -- díl po -- spí -- chá
  ze cvi -- če -- ní zpát -- ky k~tá -- bo -- ru. __
  Kraj se ml -- hou o -- dí -- vá,
  tá -- bor mla -- dým zpě -- vem za -- zní -- vá __
  a já dřív než pů -- jdu spát
  do psa -- ní se dám,
  o všem bu -- du do -- mů psát,
  co na srd -- ci mám.
  Já z~tá -- bo -- ra pí -- šu ti, má -- mo, __
  já u -- čím se a mám dob -- rou zbraň. __
  Já hlí -- dám se svou puš -- kou, věr -- nou druž -- kou na -- ši zem
  a chci se stá -- ti vzor -- ným vo -- já -- kem. __
  Ty od -- po -- věz, má dra -- há má -- mo, __
  jak ve žních bra -- tři mí ved -- li si? __
  Jak se vám ho -- spo -- da -- ří, jak se da -- ří ce -- lé vsi.
  To vě -- dět chce a lí -- bá tě tvůj syn. __
  vě -- dět chce a lí -- bá tě tvůj syn. __
}

textB = \lyricmode {
  Tá -- bor náš i ti -- chý les
  zno -- vu za -- zvu -- če -- ly pí -- sně -- mi, __
  mi -- li -- o -- ny jas -- ných hvězd
  svi -- tly nad vo -- dou i nad ze -- mí. __
  V~té -- to chví -- li ve -- čer -- ní
  vzpo -- mí -- nám na ži -- vot druž -- stev -- ní, __
  na děv -- ča -- ta vzpo -- mí -- nám,
  a na je -- jich smích,
  na tu, kte -- rou v~srd -- ci mám,
  nej -- mi -- lej -- ší z~nich.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    e2 | b4:7 e | e2 |
    e2 | e2 | e2 | a4 b:7 |
    e2 | e2 | b2:7 |
    e2 | e2 | e2 | b4:7 e |
    e2 | e2 | e2 | e2 |
    fis2:m | b4:7 e | b2:7 | e2 |
    fis2 | fis4 b:7 | fis2 | b2 |
    b2 | b2 | e2 | e2 | dis2:7 |
    dis2:7 | gis2:m | gis2:m | b2:7 | b2:7 |
    e2 | a2 | b4:7 a | e4 b:7 |
    e2 | e4. b8:7 | b2:7 | b2:7 | e2 |
    e4 a | dis2 | dis2 | gis2:m | gis2:m |
    b2:7 | b2:7 | e2 | a2 |
  }
  \alternative {
    { b2:7 | b2:7 | e2 | e2 | }
    { b2:7 | b2:7 | e2 | e2 | }
  }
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
