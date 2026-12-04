\version "2.24.0"
\header {
        title = "Píseň kulometných čet"
        composer = "Radim Drejsl"
        poet = "Pavel Kohout"
}

melody = \fixed c {
        \clef bass
        \time 4/4 \key f \minor \tempo "Pevným krokem" 4=112
f4 c' c' f | ees bes bes ees | des aes aes des | f g c r |
f4 c' c' f | ees' des' c' bes | aes f bes g | c'4 r r2 |
\key f \major
\repeat volta 4 {
c'2 a4 f | d bes bes g | c bes2 g4 | a c' f r |
f4 f e d | c f a d' | bes2 g | a1 |
bes4 g f d | c f a d' | bes2 g |
}
\alternative {
  {
    f2~ f8 r8 r4 |
    \key f \minor
    f4 c' c' f | ees bes bes ees | des aes aes des | f g c r |
    f4 c' c' f | ees' des' c' bes | \tag #'layout {
      << { \voiceTwo aes4 r \tuplet 3/2 { bes aes f } }
         \new Voice = "v34a" { \autoBeamOff \voiceOne \tiny aes4 f bes g } >> \oneVoice
    }
    \tag #'midi { aes4 r \tuplet 3/2 { bes aes f } } | c' c' c' r |
    f4 c' c' f | ees bes bes ees | des aes aes des | f g c r |
    f4 c' c' f | ees' des' c' bes | aes f bes g |
    \tag #'layout {
      << { \voiceTwo c'4 r r2 }
         \new Voice = "v34b" { \autoBeamOff \voiceOne \tiny c'4 c' c' r } >> \oneVoice
    }
    \tag #'midi { c'4 r r2 } |
    \key f \major
  }
  {
    f2~ f8 r8 r4 \bar "|."
  }
}
}

text = \lyricmode {
Na ta -- ča -- nu s~ku -- lo -- me -- ty Ča -- pa -- jev bral pá -- nům krev.
O -- ny psa -- ly msti -- cí vě -- ty vra -- hům na ra -- kev.
Ši -- ro -- ko roz -- le -- tí se nad lá -- ny do -- mo -- va,
ku -- lo -- met -- ná na -- še pí -- seň bo -- jo -- vá,
ku -- lo -- met -- ná na -- še pí -- seň bo -- jo -- vá.
Od sví -- tá -- ní do set -- mě -- ní u -- čí -- me se bo -- jo -- vat.
„Tu pa -- leb -- ní po -- sta -- ve -- ní, směr pro -- těj -- ší bu -- do -- va.“
Na -- bí -- jí -- me s~chu -- tí dra -- vou, ja -- ko -- by měl za -- ště -- kat.
„Na dva pr -- sty od ní vpra -- vo ci -- zí Pé -- Té -- Ká.“
vá.
}

textc = \lyricmode {
\repeat unfold 63 { \skip 1 }
Kdy -- by vra -- zi v~ran -- ní ro -- se pro -- ni -- kli k~nám na -- no -- vo,
a -- by ble -- skem o -- zva -- lo \set associatedVoice = "v34a" se: „Ku -- lo -- me -- \set associatedVoice = "one" ty _ ho -- to -- vo!
Ho -- to -- vo, tož dáv -- kou dlou -- hou, dáv -- kou dlou -- hou, dáv -- kou pal!“
„A -- by víc než nit -- ku pou -- hou ni -- kdo po \set associatedVoice = "v34b" nich ne -- se -- bral.“
}

textd = \lyricmode {
\repeat unfold 63 { \skip 1 }
Nás po -- sla -- ly do ar -- má -- dy krá -- sná ze -- mě, šťa -- stný lid.
Buď -- me je -- jich ba -- ri -- ká -- \set associatedVoice = "v34a" dy, buď -- me je -- \set associatedVoice = "one" jich _ štít. _ _
Lá -- sku k~prá -- ci, mír a kvě -- ty, sku -- teč -- ný ráj na ze -- mi,
věr -- ně stře -- ží ku -- lo -- me -- ty, kte -- ré má -- \set associatedVoice = "v34b" me v~ru -- ce my!
}

accompaniment = \chordmode {
f1:m ees des g2:7 c
f2:m f:7 bes:m f4:m bes:m des2 bes:m c4:7 f:m c2:7
\repeat volta 4 {
f2. d4:m g1:m c:7 a2:m d:m
bes2 e:7 f2. d4:m bes2 g:m a2.:7 f4:7
bes2 e:7 f1 bes2 c:7
}
\alternative {
  {
    f1
    f1:m ees des g2:7 c
    f2:m f:7 bes:m f4:m bes:m des2 bes:m c4:7 f:m c2:7
    f1:m ees des g2:7 c
    f2:m f:7 bes:m f4:m bes:m des2 bes:m c4:7 f:m c2:7
  }
  {
    f1
  }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textc
          \new Lyrics \lyricsto "one" \textd
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
