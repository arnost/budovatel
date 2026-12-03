\version "2.24.0"
\header {
        title = "Ve jménu Jana Žižky"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Rázně" 4=104
\repeat volta 2 {
a4 a2. | a8 b c'4 a g | f8 f f4 r d | g4 r r2 |
c'2 c' | d'8 c'4 b8 a4 c' | b8 e e4 r c' | b4 r r2 |
e4 e8 e fis4 d | a4 e r2 |
a4. b8 cis'4 cis' | gis4 r r2 | a4. b8 cis'4 cis' | b4 gis r cis' |
a4. e8 b a gis fis | e4 r r2 | f4 f8 f c'4 c' | c'2 g |
g4 d8 e f4 g | e2 r | g4 d8 e f4 g | e4 g a c' |
d'4. a8 d' c' b a | g1 | g4 g8. g16 a4 f | c'4 g r2 |
c'4. d'8 e'4 e' | b1 | c'4. d'8 ees'4 ees' | e'4 e' d' c' |
g'4 e' d'2 | c'1 | c'4. d'8 ees'4 ees' | e'4 e' d' c' | g'4 e' d'2 |
}
\alternative {
  { c'2~ c'4 r }
  { c'2~ c'4 r \bar "|." }
}
}

text = \lyricmode {
Slav -- ná hu -- sit -- ská jíz -- da du -- ně -- la, zněl zpěv,
hrů -- zou ne -- přá -- te -- lům když za -- hří -- mal náš hněv.
Nám zpí -- vá rod -- ná ze -- mě pí -- seň sta -- le -- tí
a s~tou pí -- sní v~bo -- ji náš zá -- stup slav -- ně pro -- le -- tí.
A kdy -- by mrač -- na vál -- ky hna -- la se pro -- ti nám,
my na vě -- ky jsme pří -- sa -- ha -- li věr -- ní na -- šim dě -- ji -- nám.
Ve jmé -- nu Ja -- na Žiž -- ky k~slá -- vě vla -- sti dál,
k~slá -- vě vla -- sti, k~slá -- vě stra -- ny, ku -- pře -- du dál,
k~slá -- vě vla -- sti, k~slá -- vě stra -- ny, ku -- pře -- du dál. dál.
}

textb = \lyricmode {
Zá -- stup lu -- pi -- čů, vra -- hů u -- sly -- ší náš zpěv,
hrů -- zou ne -- přá -- te -- lům ať za -- hří -- má náš hněv.
Až k~Šu -- ma -- vě se va -- lí ví -- těz -- ný náš zpěv,
bou -- ří pí -- seň z~dá -- li a bou -- ří tan -- ky na pá -- sech.
Žiž -- ka vždy bu -- de s~ná -- mi stát věr -- nou vla -- sti stráž,
náš cho -- rál za -- zní nad ho -- ra -- mi v~boj za šťast -- ný ži -- vot náš.
}

accompaniment = \chordmode {
\repeat volta 2 {
a2:m f:7 a:m f:7 d1:m g:7 c2 a:m d2.:m dis4:dim
e2. f4 e1 a2 d a1
fis1:m cis:m fis2:m b:7 e1
fis2:m b:7 e1 d2:m f c1
g2 g:7 c1 g1:7 c2 a:m
d2 d:7 g2 g:7 c2 f c1
a1:m e:m f2 aes c1
g2:7 e:7 a1:m f2 fis:dim c2 e4 a:m g2 g:7
}
\alternative {
  { c2 e:7 }
  { c1 }
}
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
        \midi { \tempo 4=104 }
}
