\version "2.24.0"
\header {
        title = "Sad jeden znám"
        composer = "Vasilij Solovjov-Sedoj"
        poet = "Alexej Faťjanov, český text Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 2/4 \key e \minor \tempo "Volně a s přednesem" 4=72
R2 |
\repeat volta 4 {
  r2 |
  b4 e8. fis16 | b2 | c'8 b e g | b2 |
  d'8 b g b | d'4 e' | d'8 fis g a | b4 e' | a8 a4.~ |
  a8 r d'4 | g8 g4.~ | g8 r r g | fis8. fis16 g8 fis | b8. a16 fis8 g | e2~ |
  e8 r e'4 | a8 a4.~ | a8~ a\fermata d'4\fermata | g8 g4.~ | g4 r8 g |
  fis8. fis16 g8 fis | b8. a16 fis8 g | e2~ |
}
\alternative {
  \volta 1,2,3 { e4 r }
  \volta 4 { e'2\fermata \bar "|." }
}
}

text = \lyricmode {
\set stanza = "1."
Sad je -- den znám, věč -- ně roz -- kvé -- tá,
ko -- ru -- na -- mi bí -- lých mla -- dých ja -- blo -- ní,
má dra -- há, má dra -- há,
já s~ja -- rem no -- vým při -- jdu o -- pět k~ní,
má dra -- há, má dra -- há,
já s~ja -- rem no -- vým při -- jdu o -- pět k~ní.
}

textB = \lyricmode {
\set stanza = "2."
Já sl -- zu zřím na řa -- sách Tvých stát,
je Tvůj smu -- tek dív -- čí ja -- ko ti -- chá tůň,
ta sl -- za, ta sl -- za,
co v~a -- zu -- ro -- vých o -- čích Tvých se chví,
ta sl -- za, ta sl -- za,
co v~a -- zu -- ro -- vých o -- čích Tvých se chví.
}

textC = \lyricmode {
\set stanza = "3."
Ne -- truch -- li víc, ne -- ní tře -- ba lkát,
v~da -- le -- kých kon -- či -- nách tu -- ším blíz -- kost Tvou,
již při -- jdu, již při -- jdu,
Tvá lás -- ka věr -- ná o -- chra -- nou je mou,
již při -- jdu, již při -- jdu,
Tvá lás -- ka věr -- ná o -- chra -- nou je mou.
}

textD = \lyricmode {
\set stanza = "4."
Sad je -- den znám, věč -- ně roz -- kví -- tá,
ko -- ru -- na -- mi bí -- lých mla -- dých ja -- blo -- ní,
má dra -- há, má dra -- há,
já s~ja -- rem no -- vým při -- jdu o -- pět k~ní,
má dra -- há, má dra -- há,
já s~ja -- rem no -- vým při -- jdu o -- pět k~ní. _
}

accompaniment = \chordmode {
e2:m |
\repeat volta 4 {
  a4:m b:7 | e2:m | a4:m b:7 | e2:m |
  a4:7 b:7 | g2 | g4:7 c:7 | d2:7 | b4 e:7 | a2:m |
  a4:m d:7 | g2 | g2:7 | c2:7.5- | b2:7 | e4:m a:m |
  e4:m e | a2:m | a4:m d:7 | g2 | b2:7 |
  c2:7.5- | b2:7 | e4:m a:m |
}
\alternative {
  \volta 1,2,3 { e2:m }
  \volta 4 { e2:m }
}
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          
          \new Voice { \melody }
        >>
        \midi { }
}
