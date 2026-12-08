\version "2.24.0"
\header {
        title = "Častuška vzorného vojáka"
        composer = "Štefan Ladižinský"
        poet = "Štefan Ladižinský"
}

melody = \fixed c' {
        \clef treble
        \key g \major \tempo "Vivo" 4=126
\repeat volta 7 {
  \time 2/4
  \tuplet 3/2 { d'4^"Sólo" cis' d' } | \tuplet 3/2 { e' d' cis' } | \tuplet 3/2 { a d' cis' } | b4 a8( fis) |
  \time 3/8 g4.~ | g4. |
  \time 2/4 a4^"Sbor" b8 c' | b8 d'4 g8 | a4 b8 c' | d'4 a8( fis) |
}
\alternative {
  \volta 1,2,3,4,5,6 { \time 3/8 g4.~ | g4. | }
  \volta 7 { \time 3/8 g4.~^"Coda" | g4. | R4. | R4. \bar "|." }
}
}

text = \lyricmode {
\set stanza = "1."
Ke -- by si Ja -- níč -- ku chceu aj ty med -- zi nás,
mu -- síš nás po -- čú -- vať, že jak z~puš -- ky biť máš.
}

textB = \lyricmode {
\set stanza = "2."
Ke -- by si pri streľ -- be mys -- leu na do -- li -- nu,
pre jej krá -- su by si od -- stre -- leu de -- si -- nu.
}

textC = \lyricmode {
\set stanza = "3."
Ke -- by si pri streľ -- be mys -- leu aj na de -- ti,
po -- tom Ti gu -- loč -- ka do stred -- ku za -- le -- tí.
}

textD = \lyricmode {
\set stanza = "4."
Keď sa Tvo -- ja guľ -- ka od ter -- ča za -- to -- čí,
kaž -- duo švár -- no diev -- ča od Te -- ba za -- bo -- čí.
}

textE = \lyricmode {
\set stanza = "5."
A keď s~kaž -- dou tra -- fíš ma -- lič -- kú de -- siat -- ku,
ve -- ľa švár -- nych bu -- de chcieť s~Te -- bou na svat -- ku.
}

textF = \lyricmode {
\set stanza = "6."
Keď tak strie -- ľať bu -- deš, vzor -- ným si vo -- ja -- kom,
blú -- zu Ti oz -- do -- bia pre -- krás -- ným od -- zna -- kom.
}

textG = \lyricmode {
\set stanza = "7."
A ta -- ki vo -- ja -- ci svo -- ju zem ne -- da -- jú,
fa -- bri -- kám i druž -- stvám mier vždy za -- cho -- va \skip 1 jú.
}

accompaniment = \chordmode {
\repeat volta 7 {
  s2 | s | s | s |
  g4. | g |
  d2:7 | g | d:7 | d:7 |
}
\alternative {
  \volta 1,2,3,4,5,6 { g4. | g | }
  \volta 7 { g4. | g | g | g | }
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
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
          \new Lyrics \lyricsto "one" \textE
          \new Lyrics \lyricsto "one" \textF
          \new Lyrics \lyricsto "one" \textG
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
