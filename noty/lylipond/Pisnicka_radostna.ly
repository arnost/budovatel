\version "2.24.0"
\header {
        title = "Písnička radostná"
        composer = "Karel Reiner"
        poet = "Ada Kavan-Rys"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 12–13.
% Sborový refrén a sólová sloka mají stejnou melodii; repetice na konci sloky vede na začátek písně.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key g \major \tempo "Vesele" 4=112
        \autoBeamOff
  \repeat volta 5 {
    g4^"Sbor" a8 c | b4-> a-> | g-> r |
    fis4 b8 a | e4-> fis-> | d-> r |
    c'8 b a4 | b8-> g4 g8 | a8 g fis e |
    d8 d'4 c8 | g4--( a-- | b2--) |
    c8 b a4 | b8-> g4 g8 | a8 g fis e |
    d8-> d'4-> c8-> | b4-> d,-> | g-> r \bar "||"
    g4^"Solo" a8 c | b4 a | g r |
    fis4 b8 a | e4 fis | d r |
    c'8 b a4 | b8-> g4-. g8 | a8 g fis e |
    d8 d'4 c8 | g4--( a-- | b2--) |
    c8 b a4 | b8-> g4 g8 | a8 g fis e |
    d8 d'4 c8 | b4-> d,-> | g-> r |
  }
}

text = \lyricmode {
Ve jmé -- nu po -- kro -- ku dej -- me se do kro -- ku,
ať ze -- mě du -- ní do ra -- cho -- ce -- ní stro -- jů a zpí -- vá -- ní,
ku -- pře -- du, ne -- vá -- hej, prá -- ce če -- ká, u -- rá a hrrr na ni!
\set stanza = "1."
Do to -- ho, mlá -- de -- ži, na nás teď zá -- le -- ží,
zda pís -- ní ra -- dost -- nou pře -- hlu -- ší -- me bu -- bny a stří -- le -- ní,
na svě -- tě ni -- kdo než na -- še prá -- ce sta -- rý řád ne -- změ -- ní.
}

textB = \lyricmode {
\repeat unfold 44 { \skip 1 }
\set stanza = "2."
S~ná -- mi kdo ne -- dě -- lá, ztra -- tí se do -- ce -- la,
ve svě -- tě po -- rost -- lém ru -- dým kvě -- tem, no -- vé -- ho ži -- vo -- ta,
my mla -- dí mi -- lu -- jem prá -- ci svou: vždyť ne -- ní už ro -- bo -- ta.
}

textC = \lyricmode {
\repeat unfold 44 { \skip 1 }
\set stanza = "3."
Mo -- zo -- ly na dla -- ni mi -- nu -- lost za -- há -- ní,
na po -- lích, v~to -- vár -- nách, všu -- de nám zní v~ho -- rou -- cím nad -- še -- ní
svo -- bo -- da do -- by -- tá v~re -- vo -- luč -- ním bo -- ji a pla -- me -- ni.
}

textD = \lyricmode {
\repeat unfold 44 { \skip 1 }
\set stanza = "4."
Co ru -- ce vy -- tvo -- ří, ni -- kdo už ne -- zbo -- ří,
na věč -- nost sta -- ví -- me do -- mo -- vi -- nu sí -- ly a po -- kro -- ku,
do dla -- ní pliv -- nem si, vy -- kra -- ču -- jem le -- vou vpřed do kro -- ku.
}

textE = \lyricmode {
\repeat unfold 44 { \skip 1 }
\set stanza = "5."
Ra -- dost -- ně, ve -- se -- le, vše -- dní den, ne -- dě -- le,
zbu -- du -- jem, stvo -- ří -- me ze sta -- ré -- ho ra -- dost -- ný no -- vý svět,
na -- še vlast změ -- ní se do -- o -- prav -- dy v~zem -- ský ráj na po -- hled.
}

accompaniment = \chordmode {
  \repeat volta 5 {
    g2 | d | g | d | a | d |
    d2 | g | d | d | a4:m7 d | g2 |
    d2:7 | g | d | d | g4 d:7 | g2 |
    g2 | d | g | d | a | d |
    d2 | g | d | d | a4:m7 d | g2 |
    d2 | g | d | d | g4 d | g2 |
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
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
          \new Lyrics \lyricsto "one" \textE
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
