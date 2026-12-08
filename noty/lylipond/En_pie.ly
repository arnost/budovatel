\version "2.24.0"
\header {
        title = "En pie"
        subtitle = "Španělská revoluční píseň"
        poet = "Český překlad Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 3/8 \key a \minor \tempo "Allegro con brio" 4. = 60
  \repeat volta 3 {
    R4.*2 |
    a8 a c' | e gis b | a4.~ | a4. |
    g4 g8 | f f f | e e4~ | e4. |
    c'8 c' c' | b a8. gis16 | a4.~ | a4. |
    g8 g g | f f f | e4.~ | e8 r r |
    \tempo "sostenuto" 4. = 50
    a8 a a | a b8. a16 | g4.~ | g4. |
    \tempo "acceller." 4. = 55
    f8 f f | f g f |
    \tempo "Tempo I" 4. = 60
    e4.~ | e8 r r |
  }
  \mark \markup \bold "Coda"
  f4.~ | f4. | e4.~ | e4 r8 |
  f4.~ |
  \tempo "rit." 4. = 50
  f4 d8 |
  \tempo "a tempo" 4. = 60
  e4.~ | e4.~^\markup \italic "dimin." | e4.~ |
  e4.~ | e4.~ | e4.~ | e4.~ | e4.~ | e8 r4\fermata \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Jak zpí -- vat o svo -- bo -- dě __
v_kru -- tém ža -- lá -- ři tma -- vém? __
Hrů -- _ za rdou -- sí náš hlas, __
ná -- si -- lí spou -- tá -- vá nás, __
hrů -- _ za rdou -- sí náš hlas, __
ná -- si -- lí spou -- tá -- vá nás. __
}

textB = \lyricmode {
\set stanza = "2."
Pa -- ssio -- _ na -- ri -- a nám __
k_bo -- ji po -- sí -- lu dá -- vá. __
Lé -- pe je ve sto -- je mřít, __
než -- _ li v_o -- troc -- tví žít, __
lé -- pe je ve sto -- je mřít, __
než -- _ li v_o -- troc -- tví žít. __
}

textC = \lyricmode {
\set stanza = "3."
Li -- de můj, hla -- vu vzhů -- ru, __
pro -- sit ne -- bu -- dem vra -- ha. __
}

accompaniment = \chordmode {
  \repeat volta 3 {
    e4. e |
    a4.:m e a:m a:m g f e e |
    c4./d e a:m a:m g:m bes e e |
    f4.:maj7 f:7 g:7 g:7 d:m d:m e e |
  }
  f4. d:m e e f d:m
  e4. e e e e e e e e
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          
          \new Voice { \melody }
        >>
        \midi { }
}
