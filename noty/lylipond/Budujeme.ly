\version "2.24.0"
\header {
        title = "Budujeme"
        composer = "Václav Dobiáš"
        poet = "František Halas"
}

melody = \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Rázně" 4=116
\partial 4
d8 d |
g4 g d d | e e2. | fis8 g fis e fis4 fis | b4 r r d,8 d |
g4 g d d | e e2. | a8 b a gis a4 a | d4 r r2
\mark "Refrén"
\repeat volta 2 {
a4 d, d c' | b g g r | a d, d e' | d b b g |
c4 g8. g16 c4 e | a, e8. e16 a4 b | d2 c4 a |
\tag #'layout { g4 r r }
\tag #'midi { g4 r r r }
}
}

text = \lyricmode {
\set stanza = "1."
Teď, když má -- me, co jsme chtě -- li,
do ra -- cho -- ty zve -- se -- la,
ať těm, kte -- ří za nás mře -- li,
žád -- ný han -- bu ne -- dě -- lá.
Vy -- hrň -- me si ru -- ká -- vy,
když se ko -- la za -- sta -- ví,
hej, rup! ho -- la hej! hej, rup! ho -- la hej!
do prá -- ce se dej!
}

textB = \lyricmode {
\set stanza = "2."
Hu -- bu u -- tře, kdo se vá -- lí,
re -- pu -- bli -- ka prá -- ce je,
to -- mu čest, kdo ne -- za -- há -- lí,
ten je je -- jí na -- dě -- je.
}

textC = \lyricmode {
\set stanza = "3."
Ma -- kat ne -- ní o -- tro -- či -- na,
kte -- rá spad -- la na te -- be,
dnes -- ka, chlap -- ci, to je ji -- ná,
dnes dě -- lá -- me pro se -- be.
}

accompaniment = \chordmode {
\partial 4
d4:7 | g1 | e:m | fis:7 | b:m |
g1 | e:m | a | d |
\repeat volta 2 {
d1:7 | g | d:7 | g |
c1 | a:m | d:7 |
\tag #'layout { g2. }
\tag #'midi { g1 }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
