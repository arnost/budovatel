\version "2.24.0"
\header {
        title = "Píseň o snu jednoho šoféra"
        composer = "Radim Drejsl"
        poet = "Ivo Štuka a Miroslav Kroh"
}

melody =  \relative c'' {
        \clef treble
        \time 2/4 \key bes \major \tempo "Žertovně" 4=108
\repeat volta 2 {
bes8 a bes f | c' b c f, | d' d c bes | a4 d, |
g8 fis g bes | c ees ees c | d d f, d' | c4 bes |
bes8 a bes f | c' b c f, | d' d c bes | a8 d,4\fermata r8 |
g8 fis g bes | c ees ees c | d d f, d' | c4 bes | \break
\key fis \major
fis8 fis ais fis | gis gis b gis | ais ais c ais | b8 gis r4 |
fis8 fis ais fis | gis gis b gis | ais ais ais b | cis a r4 |
\key c \major
a8 a d a | bes bes d bes | b b d b | dis4 b |
c8 c ees c | c c e c | cis cis e cis | f4 des |
}
\key bes \major
bes8 a bes f | c' b c f, | d' d c bes | a8 d4. |
\key g \major
g,8 a b g | a b c a | c c a c | e4 d |
b8 a b g | c b c a | c b c a | d b r4 |
e8 e d c | d d c b | c4 a | d8 c b a |
b8 a b g | c b c a | c b c a | e'4 d |
e8 e d c | d d g e | d\fermata d e fis | g g, r4 \bar "|."
}

text = \lyricmode {
Švar -- ný šo -- fér ve vo -- jen -- ském z~hos -- pů -- dky si krá -- čí,
od chod -- níč -- ku na chod -- ní -- ček ce -- sta sot -- va sta -- čí.
Pod ja -- bloň -- kou pod ze -- le -- nou v~pří -- ko -- pě se sva -- lil
a jak u -- snul, to -- mu chlap -- ci stra -- šné sny se zdá -- ly.
S~ru -- mem v~no -- hách, s~ru -- mem v~hla -- vě po sil -- ni -- ci je -- de,
pro -- ti ně -- mu sta -- rá bab -- ka kra -- vič -- ku si ve -- de.
Au -- to hr -- kne, krá -- vu trk -- ne, krá -- va se -- bou plá -- cne,
ba -- bka vzte -- klá, ja -- ko z~pe -- kla, ka -- me -- nem ho bá -- cne.
Pro -- bu -- dil se, šel se na -- pít vo -- dy pra -- me -- ni -- té, __
pří -- sa -- hu pak so -- bě slo -- žil, ja -- kou a -- si ví -- te:
Řek si, že jak chla -- dič v~au -- tě vo -- du bu -- de lo -- kat,
ne -- chce za -- jet ko -- stel -- ní -- ka, vle -- tět do po -- to -- ka.
A teď ma -- že je -- nom au -- to, ne -- je -- zdí jak blá -- zen,
še -- tří ša -- ty, vůz i li -- di a tak ži -- je bla -- ze.
}

textb = \lyricmode {
Po -- tom za -- jel čty -- ři ko -- čky, sle -- pi -- ci a bý -- ka,
při -- jel do vsi, při -- plác ke zdi pa -- na ko -- stel -- ní -- ka.
Za ním ce -- sta po -- ru -- ba -- ná, jak by jel tank tě -- žký,
au -- to hví -- zdá, to je jí -- zda, ra -- děj cho -- dit pě -- šky.
Po -- tom mi -- nul ma -- lý mů -- stek, vle -- _ těl _ do~po -- to~ka,
pro -- lít o -- knem, na dně le -- ží, kal -- nou vo -- du lo -- ká;
z~au -- ta zby -- lo je -- dno ko -- lo, dru -- hé že -- rou ra -- ci,
kul -- há šo -- fér ke ka -- sár -- nům, pě -- šky se teď vra -- cí.
}

accompaniment = \chordmode {
\repeat volta 2 {
bes2 f:7 bes d4:aug7 d:7
g2:m c:m d:m f4:7 bes
bes2 f:7 bes d:aug7
g2:m c:m d:m f4:7 bes
fis2 b fis b
fis2 b fis a:7
d2:m g:m g aes:m
aes2 a:m a bes:m
}
bes2 f:7 bes d4 d:7
g2 a:m a:m e4:m g
g2 a:m a:m g
a4:m d:7 g2 a:m d:7
g2 a:m a4:m d e:m g
c4 g8 a:m g4 c g4. d8:7 g2
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textb
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { \tempo 4=108 }
}
