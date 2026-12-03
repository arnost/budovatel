\version "2.24.0"
\header {
        title = "Píseň bitevních letců"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

% Sloku zpívají basy (takty 1–8), od „Vzhůru“ nese nápěv tenor; vše ve skutečné výšce v houslovém klíči o oktávu níž.
melody = {
        \clef "treble_8"
        \time 4/4 \key d \minor \tempo "Pochodem" 4=112
\repeat volta 2 {
d4. c8 d4 e4 | g4 f4 e4 d4 | g8. f16 g2 c'4 | a2 r2 |
c'2 a4 g4 | f4 f4 e4 d4 | e4 b,4 cis4 d4 | e2. e8. fis16 |
\key d \major
d4. a,8 d4 e4 | fis4 a4 b4 d'4 | e'8. d'16 b2 d'4 | a2. b4 |
e4 e4 e4 fis4 | a4 g4 fis4 e4 | d4. b,8 d4 b4 | a2 r4 e8. fis16 |
d4. a,8 d4 e4 | fis4 a4 b4 d'4 | e'8. d'16 b2 d'4 | e'2. d'4 |
\alternative {
  \volta 1 {
    fis'8. d'16 a2 fis4 | d'8. b16 fis2 d4 | a4 g4 e4 g4 | fis2 r4 d'4 |
    fis'8. d'16 a2 fis4 | d'8. b16 fis2 d4 | a4 g4 e4 fis4 | d2. r4 |
  }
  \volta 2 {
    fis'8 d'4. a4 fis4 | d'8 b4. fis4 d4 | a4 g4 e4 g4 | fis2 r4 d'4 |
    fis'8. d'16 a4 r4 fis4 | d'8 b4. fis4 d'4 | e'4 e'4 e'4 fis'4 | d'1~ | d'4 r4 r2\fermata \bar "|."
  }
}
}
}

textA = \lyricmode {
\set stanza = "1."
Kří -- dla stro -- jů ne -- sou nás nad na -- ši vá -- bnou zem,
v_ní bi -- je ži -- vot krá -- sný, kte -- rý mi -- lu -- jem.
Vzhů -- ru vzlé -- tá mra -- čno bi -- te -- vní -- ků brá -- nit lá -- sku všech,
kraj dá -- lný na -- še stro -- je vzbou -- ří v_pí -- sni ra -- do -- stné.
Mo -- tor zpí -- vá svo -- je mo -- cné „hu -- rá“, stá -- le stou -- pá dál,
pod ná -- mi ži -- je v_pl -- ném dí -- le ze -- mě do -- mo -- va,
a z_je -- jí prá -- ce ros -- te na -- še sí -- la bo -- jo -- vá.
}

textB = \lyricmode {
\set stanza = "2."
A -- by plod -- ná ze -- mě mo -- hla roz -- dat lá -- sku všem,
hráz vzdu -- šnou vy -- sta -- ví -- me v_ne -- bi blan -- ky -- tném.
Kdy -- by s_vál -- kou vče -- le ne -- pří -- tel do na -- ší ze -- mě vpaď,
my une -- sem o -- hněm pru -- dké pal -- by zmar do je -- ho řad.
Na -- še zbra -- ně za -- že -- nou vždy zpát -- ky, kdo chce pro -- ti nám, my
\repeat unfold 27 { _ }
ar -- má -- dy jsme vzdu -- šná pěst a sí -- la dr -- ti -- vá,
my ar -- má -- dy jsme vzdu -- šná pěst a sí -- la dr -- ti -- vá.
}

accompaniment = \chordmode {
\repeat volta 2 {
d1:m | d1:m | g2.:m7 c4 | f1 |
a1:m | d1:m7 | e1:7 | a1:7 |
d1 | d2 b2:m | g1 | d1 |
e1:m | a2 fis4:m e4:dim | b1:m | a1:7 |
d1 | d1 | g1 | g2. gis4:dim |
\alternative {
  \volta 1 { d1 | b1:m | e2:m a2:7 | d2. gis4:dim | d1 | b1:m | e2:m a2:7 | d1:m | }
  \volta 2 { d1 | b1:m | e2:m a2:7 | d2 g4 gis4:dim | d1 | b1:m | e2:m a2:7 | d4 g2.:m7 | d1 }
}
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \textA
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { \tempo 4=112 }
}
