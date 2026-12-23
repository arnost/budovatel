\version "2.24.0"
\header {
        title = "Pochod demokratické mládeže"
        composer = "Anatolij Novikov"
        poet = "Lev Ošanin, český text Josef Urban"
}

melody =  \relative c' {
        \clef treble
        \time 4/4 \key c \major
        \once \omit Score.MetronomeMark \tempo 4=116
e4\mf e e d8. c16 | d2 d4 b8. c16 | d4 b8. c16 d4 c8. b16 | e1 |
g4 g g f8. e16 | f2 f4 f8. g16 | a4 f8. g16 a4 g8. f16 | e1 |
c'4 c c c8. c16 | c2 b2 | b4 b b b8. b16 | b2 a |
a4 g8. f16 g4 e | f4 e8. d16 e4 c | b a'8. a16 a4 b |
e,2 r4 cis8. d16 \bar "||" \key a \major
e8. e16 e8. e16 e8. e16 a8. b16 | cis2. cis8. d16 | b2. b8. cis16 | a2. cis,8. d16 |
e8. e16 e8. e16 e8. e16 a8. b16 | cis2. cis8. d16 | b2. b8. cis16 | a2. r4 |
b2. a8. cis16 | b2. cis8. a16 | d4-> cis-> b-> a-> | gis fis e cis8. d16 |
e8. e16 e8. e16 e8. e16 a8. b16 | cis2. cis8. d16 | b2. b8. cis16 | a4 r r2
        \bar "|."
}

text = \lyricmode {
Z~ná -- ro -- dů ač jsme růz -- ných,
jed -- no přá -- ní teď v~nás bu -- de žít.
Po le -- tech vál -- ky hrůz -- ných
zno -- vu za bla -- ho všech jdem se bít.
Z~roz -- díl -- ných svě -- ta lá -- nů,
od mo -- ří, o -- ce -- á -- nů
k~nám všich -- ni spěj -- te,
nám ru -- ku dej -- te,
vpřed s~ná -- mi má -- te jít!
Pí -- seň přá -- tel -- ství ať zpí -- vá,
kdo je mlád, kdo je mlád, kdo je mlád.
Svo -- ji pí -- seň ne -- dá -- me si ni -- kým
brát, ni -- kým brát, ni -- kým brát.
Pís -- nič -- ce mlá -- de -- že od -- po -- věď dá ce -- lý svět.
Svo -- ji pí -- seň ne -- dá -- me si ni -- kým brát, ni -- kým brát,
ni -- kým brát!
}

accompaniment = \chordmode {
a1:m d1:m e1:7 a1:m
c2 a2:7 d1:m g1:7 c2 e2:7
a1:m d1:m g1:7 c1
d2:m c2:6 g2:7 a2:m b1:7 e1
a1 a2. fis4 b2.:m e4:7 a1
a1 a2. fis4 b2.:m e4:7 a1
e2. a4 e2. a4 d4 a e a e4 b4:7 e2
a1 a2. fis4 b2.:m e4:7 a1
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
        \layout {
          line-width = 18.0\cm
          % rucni tramce netvori melisma
          \context { \Score melismaBusyProperties = #'() }
        }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
