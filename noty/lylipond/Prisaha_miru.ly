\version "2.24.0"
\header {
        title = "Přísaha míru"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \tempo "V pochodovém tempu" 4=112
        \autoBeamOff
\repeat volta 2 {
\key as \major
as2.^"Baryton sólo" f4 | es'2 des'2 | c'2. as4 | des'2 c'2 |
bes2. as4 | c'2 c'2 | f1 ~ | f4 ~ f8 r8 r4 f4 |
bes2 bes2 | c'2 des'2 | es'2. es'8 des'8 | as4 r4 r4 as4 |
bes2 bes2 | c'2 des'2 | es'2. bes8 c'8 | as2 ~ as8 r8 r4 \bar "||"
\key f \major
f4.^"Sbor" a8 g8 f8 e8 d8 | c4 f16 a8. c'4 r4 | d'8 c'8 bes8 a8 g8 f4 g8 | a4 r4 r2 |
f4. a8 g8 f8 e8 d8 | c4 f8 a8 c'4 r4 | c'4 a8 c'8 bes4 f8 a8 | g4 r4 r2 |
bes2 ~ bes8 a8 bes8 c'8 | a2 a4 r4 | g4 g8 f8 e8 f8 g8 a8 | f4 r4 r4 e4 |
d4 f4 a4 c'4 | a2. c'4 | a4 f4 a4 c'4 | a2 g2 |
f4. a8 g8 f8 e8 d8 | c4 f8 a8 c'4 r4 | c'4 c'8 c'8 a4 c'4 | d'2. ~ d'8 r8 |
d'4 d'8 d'8 c'4 a4 | c'4 f'4 d'4 a4 | c'4 bes8 g8 d'4 a4 | f2 ~ f8 r8 r4 |
}
f2. a4 | g4 f4 e4 d4 | c2 f4 a4 | c'2. ~ c'8 r8 |
c'2 c'4 c'4 | a2 c'2 | d'1 ~ | d'2 c'4 r4 |
d'2^"rit." d'4 d'4 | c'2 d'2 | f'1 ~ | f'2 f'4 r4 |
\tempo "Slavnostně" 4=92
f'2 f'4 f'4 | f'2. ~ f'8 r8 | f'2 f'2 | f'1 ~ | f'4 f'4 f'4 r4 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Mír a lá -- sku pou -- tá vě -- ky do -- mov po -- ko -- jný, __
my pro -- to ze -- mi chrá -- ní -- me klid,
ať mů -- že šťa -- stně žít, v~mí -- ru žít. __
Když my po -- cho -- du -- jem, tak du -- ní zem,
pra -- cu -- jí -- ci s~vo -- já -- ky jdou,
sí -- la na -- še ro -- ste krok za kro -- kem,
jsme li -- do -- vou ar -- má -- dou.
S~ná -- mi nej -- de vál -- ka, my sa -- mi pro -- ti vál -- ce jdem.
My jde -- me sta -- vět mír a ži -- vot pro člo -- vě -- ka.
Bou -- ří po -- chod náš a sta pí -- sní zní,
svě -- tem se o -- zý -- vá, __
dát ži -- vot mí -- ru pří -- sa -- há -- me na srd -- ce po -- cti -- vá. __
Sí -- la na -- še ro -- ste jak ro -- stou dni, __
až k~slun -- ci do -- sa -- há, __ _
my u -- brá -- ní -- me mír, __ _
tak slav -- ně zní, __ na -- še pří -- sa -- ha.
}

textB = \lyricmode {
\set stanza = "2."
Dá -- lným svě -- tem jar -- ní bou -- ře mí -- rem bu -- rá -- cí, __
už ne -- za -- sta -- ví svůj prud -- ký let
a k~ží -- ti pro -- bou -- zí ce -- lý svět. __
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
        \midi { \tempo 4=112 }
}
