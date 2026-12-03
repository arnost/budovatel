\version "2.24.0"
\header {
        title = "Jdem a jdem"
        subtitle = "píseň z melodramatického pásma „Pětiletka“"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

melody =  \relative c' {
        \clef treble
        \time 4/4 \key c \minor \tempo "Pochodem" 4=112
es4 es8. es16 d4 f | es4 es8. es16 d4 f | es g c es | c4 r r2 |
es,4 g c es | d c b c | d2 d | g,2 r |
es4 es8. es16 d4 f | es4 es8. es16 d4 f | es g c es | c4 r r2 |
es,4 g bes c | d c b c | d2 bes4 r | g2 r |
\key c \major
g4 r8 g gis4 r8 g | a4 c d8 c b a | g8 g a b c4 d | c4 r r2 |
g4 r8 g gis4 r8 g | a4 c d8 c b a | b8 b c d c d b d | c4 r r2 |
d4 g,8 bes d4 cis | d4 g,8 bes d4 cis | d4 g,8 bes d4 c8 bes | g4 r r2 |
d'4 g,8 bes d4 cis | d16 d8. g,8 bes d4 cis | d4 c8 bes c4 d | bes4 f bes a |
g4 r8 g gis4 r8 g | a4 b c8 b a b | c4 a c2 | d4 a d2 |
c4 b8 a g4 a | g4 r r2 | c4 a c2 | d4 a d2 | f4 d c b | c4 r r2 \bar "|."
}

text = \lyricmode {
Na po -- chod vo -- lá, do bo -- je vo -- lá
příš -- tích vě -- ků hlas,
dá -- me kro -- kům všech -- nu sí -- lu,
jež je v~nás.
Na po -- chod vzhů -- ru, do bo -- je vzhů -- ru,
ať se zved -- ne lid,
mír je nut -- no vy -- bo -- jo -- vat,
vál -- ku bít.
Jdem a jdem a nic nás ne -- za -- sta -- ví
na po -- cho -- du za slun -- cem.
Jdem a jdem a nic nás ne -- za -- sta -- ví
ú -- čto -- vat se sta -- rým ži -- vo -- tem.
Do slun -- ných ví -- sek zrak na -- pří -- mí se
pro čis -- tý kři -- šťál -- ný jas.
Znít bu -- de věč -- ně ži -- vá vrou -- cí pí -- seň,
i v~srd -- cích, kte -- rá zně -- jí v~nás. My
jdem a jdem a nic nás ne -- za -- sta -- ví,
s~ná -- mi jde ce -- lá zem
za štěs -- tím, za slun -- cem,
s~ná -- mi jde ce -- lý svět
do slu -- neč -- ných let.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { \tempo 4=112 }
}
