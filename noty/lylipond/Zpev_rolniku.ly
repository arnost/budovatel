\version "2.24.0"
\header {
        title = "Zpěv rolníků"
        composer = "R. Oschanitzky"
        poet = "česky L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 304–312. V tisku sbor a cappella
% (S1, S2, A, později T a B), bez akordových značek. Zde jen nejvyšší zpívající hlas:
% 1. soprán, kde pauzíruje, 2. soprán s opakovaným motivem „Zpěv se rozhlaholil venku“,
% v taktu 33 tenor (soprány a alt tam mlčí). Ostatní hlasy vynechány.

ostinato = { e8 fis fis e fis cis cis fis }

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \major \tempo "Vivo" 4=132
        \autoBeamOff
  <>^\markup { \italic "2. soprán" } <>\mf \ostinato | \ostinato |
  \repeat volta 2 {
    r8^\markup { \italic "1. soprán" } cis' e'2.~ | e'2. d'8 cis' |
    \tuplet 3/2 { b8[( cis' b]) } a2 e4 | a4 b cis' e'~ |
    e'4 d'8 cis' b4 a~ | a4 b cis' a |
    b4 a gis2 | fis1~ | fis1~ | fis2. r4 |
    <>^\markup { \italic "2. soprán" } \ostinato | \ostinato |
    r8^\markup { \italic "1. soprán" } cis' e'2.~ | e'2. d'8 cis' |
    \tuplet 3/2 { b8[( cis' b]) } a2 e4 | a4 b cis' e'~ |
    e'4 d'8 cis' b4 a~ | a4 b cis'( a) |
    b4 a g2 | fis1~ | fis2. r4 |
    gis8\f^\markup { \italic "soprán" } a d'4~ d'8 c' b a | gis4 fis a2 |
    gis8 a d'4~ d'8 c' b a | gis4 a fis2 |
    gis8 a d'4~ d'8 c' b a | gis4 fis a2 |
    gis8 a d'4~ d'8 c' b gis | gis4 a fis2~ | fis1 |
    b8^\markup { \italic "tenor" } cis' cis' a b cis' a b |
    <>^\markup { \italic "soprán" } <>\mp \ostinato | \ostinato |
  }
  r8^\markup { \italic "1. soprán" } cis' e'2.~ | e'2. d'8 cis' |
  \tuplet 3/2 { b8[( cis' b]) } a2 e4 | a4\< b cis' e'~ |
  e'4 d'8 cis' b a cis'4 | fis'1\ff\fermata \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Zpěv se roz -- hla -- ho -- lil ven -- ku,
žen -- ci ko -- sí zla -- tou pšen -- ku,
Zpěv náš za -- hla -- ho -- lí, když žen -- ci ko -- sí
v~zla -- tých po -- lích a šu -- mí bez me -- zí lán.
Zpěv se roz -- hla -- ho -- lil ven -- ku,
žen -- ci ko -- sí zla -- tou pšen -- ku,
Zem nám plo -- dy dá -- vá, však rád ji kaž -- dý
ob -- dě -- lá -- vá z~rol -- ní -- ků z~děl -- ní -- ků.
Měs -- to dá dost knih a trak -- to -- rů,
zla -- té lá -- ny bu -- dou z~ú -- ho -- rů.
Na -- de -- šel nám vy -- tou -- že -- ný čas,
sil -- ná, moud -- rá stra -- na ve -- de nás.
ve -- de nás, ta stra -- na ve -- de
Zpěv se roz -- hla -- ho -- lil ven -- ku,
žen -- ci ko -- sí zla -- tou pšen -- ku,
Zpěv náš za -- hla -- ho -- lí, když žen -- ci táh -- nou
ra -- dost -- ně do po -- lí!
}

textII = \lyricmode {
\repeat unfold 75 { \skip 1 }
\set stanza = "2."
Šťast -- ný, krás -- ný ži -- vot kve -- te nám,
pa -- tří nám dnes vše -- chno, kaž -- dý lán.
Šach -- ty, díl -- ny, hu -- tě bu -- du -- jem,
bu -- de lí -- bez -- něj -- ší rod -- ná zem.
Rod -- ná zem, ta dra -- há, rod -- ná
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
