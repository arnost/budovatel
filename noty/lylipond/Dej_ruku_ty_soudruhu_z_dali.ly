\version "2.24.0"
\header {
        title = "Dej ruku, ty soudruhu z dáli"
        composer = "Sigizmund Kac"
        poet = "Anatolij Sofronov, český text Josef Urban a Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key bes \major \tempo "Marciale energico" 4=116
\bar ".|:" \repeat volta 3 {
  f4. f8 f d es g | f4 bes8. bes16 bes2 |
  c'4. bes8 a a g a | bes4 f8. f16 f2 |
  f4. f8 f d es g | f4 bes8. bes16 bes2 |
  a8. a16 a4~ a8 b a8. e16 | a2~ a8 r f4\mf \bar "||"
  \key bes \minor
  bes4^"Refrén" bes8. bes16 bes4 bes8. bes16 | bes4 bes r bes |
  aes4 aes8. aes16 aes4 aes8. bes16 | f2~ f8 r r f |
  ges4 es8. ges16 aes4. aes8 | aes4 f8. des16 bes4 r8 bes |
  c'4 c'~ c'8 c' c'8. c'16 | c'2. f4 |
  des'4 des'8. des'16 des'4 des'8. des'16 | des'4 des' r es' |
  f'8. f16 f4~ f8 f f8. f16 | bes2~ bes8 r r4 |
}
}

text = \lyricmode {
Dá -- le v~jed -- nom ši -- ku náš pů -- jde voj,
cí -- lem spo -- le -- čným je prá -- ce a boj;
mír chcem vy -- bo -- jo -- vat, mír vě -- čně mít,
v~svě -- tě prá -- ce v~mí -- ru žít.
Dej ru -- ku, ty sou -- dru -- hu z~dá -- li,
v~nás přá -- te -- le věr -- né vždy máš;
my chcem svor -- ně žít i v~boj svor -- ně jít,
to moc -- ný je sva -- zek náš!
Dej ru -- ku, ty sou -- dru -- hu z~dá -- li,
to ví -- těz -- ný je sva -- zek náš.
}

accompaniment = \chordmode {
\repeat volta 3 {
  bes2. es4 | bes1 | f:7 | bes |
  bes2. es4 | bes1 | d2. a4:7 | d2 f:7 |
  bes2:m es:m | bes1:m | aes | des |
  aes:7 | des2 ges | es1:m | f:7 |
  bes:m | ges | f:7 | bes:m |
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
