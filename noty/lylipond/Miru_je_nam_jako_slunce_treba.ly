\version "2.24.0"
\header {
        title = "Míru je nám jako slunce třeba"
        composer = "Pál Kadosa"
        poet = "L. Benjámin, český text L. Kubišta"
}

melody = \relative c' {
        \clef treble
        \time 3/4 \key g \major \tempo "Radostně" 4=112
\repeat volta 2 {
d8. d16 g4 a | b16 b8. a8. g16 a8 e | d8 d c'4 b | a4. a8 g b | a2. |
d8 d b4 g | e'8. e16 d8 c b g |
}
\alternative {
  { e8. e16 c'4 b | a8 g b8. a16 a4 | R2. | e8. e16 c'4 b | a8 d b8. g16 g4 | }
  { e8 e c'4 b | a4 g8 g16( b) a4 | R2. | e8 e c'4 b | a4 d8 d16( b) g4 | R2. \bar "||" }
}
d8. d16 g4 a | b8 b a g a e | d8 d c'4 b | a4. g8 g b | a4 r r |
d8 d b4 g | e'8 e d8. c16 b8 g | e8. e16 c'4 b | a4 g8 b a a |
e8. e16 c'4 b | a4 d4. b8 | g'8 g\fermata r4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Mí -- ru je nám ja -- ko slun -- ce tře -- ba,
ži -- vot krá -- sní v~něm a roz -- kvé -- tá.
Zaň se bi -- jem, u -- jí -- da -- če chle -- ba
spro -- vo -- dí -- me br -- zy ze svě -- ta,
spro -- vo -- dí -- me br -- zy ze svě -- ta.
\repeat unfold 16 { \skip 1 }
\set stanza = "3."
Bit -- vu o mír ne -- ú -- stup -- ně ve -- dem,
bit -- vu be -- ze střel a roz -- va -- lin.
Se so -- vě -- ty jde -- me ja -- ko je -- den,
k~ví -- těz -- ství nás do -- ve -- de Sta -- lin,
k~ví -- těz -- ství nás do -- ve -- de Sta -- lin.
}

textB = \lyricmode {
\set stanza = "2."
Ja -- ko slun -- ce je nám tře -- ba mí -- ru,
dě -- lá -- me své dí -- lo pro ra -- dost.
Na -- ro -- bí -- me v~zá -- vo -- di -- vém ví -- ru
\repeat unfold 18 { \skip 1 }
tra -- kto -- rů i děl dost a dost.
Tra -- kto -- rů i děl dost a dost.
}

accompaniment = \chordmode {
\repeat volta 2 {
g2 d4 b4:7 e4:m a4:m d4 a4:m e4:m a4.:m d8 g4 d2.
e2:7 a4 d2 g4
}
\alternative {
  { c4 a4:m e4:m d2. s2. a2:m e4:m d4:7 g2 }
  { a2:m e4:m d4 g4 d4 s2. a2:m e4:m d2:7 g4 s2. }
}
g2 d4 b4:7 e4:m a4:m d4 a4:m e4:m a4.:m d8 g4 d2.
e2:7 a4 d2 g4 c4 a4:m e4:m d4 g4 d4
a2:m e4:m d2. g2.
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
