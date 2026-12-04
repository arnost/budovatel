\version "2.24.0"
\header {
        title = "Častuška o nejmilejších"
        composer = "Radim Drejsl"
        poet = "Pavel Kohout"
}

melody =  \relative c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Svižně" 4=132
        \repeat volta 9 {
          \mark \markup { \musicglyph "scripts.segno" }
          d8 g g g | a g fis e | d b' b b | d c a4 |
          e8 a a a | d c b a | g d e fis | a g g4 |
          d8 g g g | a g fis e | d b' b b | d c a4 |
          e8 a a a |
          \mark \markup { \musicglyph "scripts.coda" }
          d8 c b a | g d e fis | a g g4 \bar "||"
          \key c \major
          g2 | f'2 | e8 d c b |
        }
        \alternative {
          { a4 b | c8 r8 r4 | R2 }
          { a4 d | g,2 | r4 g8 a | b4. b8 | b4 b | b2 | r4 gis8 a |
            b4. b8 | b4 fis | e2 | R2 | R2 | R2_\markup { \italic "D. S. al Coda" } \bar "||" }
        }
        \key g \major
        \mark \markup { \musicglyph "scripts.coda" }
        d'8 c b a\fermata |
        \tempo "poco meno" 4=112
        a b c d | e8 fis,4. |
        \tempo "a tempo" 4=132
        g2 | R2 \bar "|."
}

text = \lyricmode {
Har -- mo -- ni -- ka dne -- ska mar -- ně
do tan -- ce nás do -- stat chce,
my dnes, ka -- ma -- rád -- ky švar -- né,
vzpo -- me -- nem si na chlap -- ce.
Do tan -- ce zve har -- mo -- ni -- ka
vá -- bnič -- ka -- mi tó -- nů svých,
a -- le ať si kdo co ří -- ká,
my chcem zpí -- vat o mi -- lých.
Hej, hej, o mi -- lém si za -- zpí -- vej.
za -- zpí -- vej, o mi -- lém si za -- zpí -- vej,
o mi -- lém si za -- zpí -- vej.
mo -- hli na ně v_kaž -- dé do -- bě hr -- dé být.
}

textb = \lyricmode {
\set stanza = "1."
Ka -- ma -- rád -- ko mo -- je mi -- lá,
na -- pad -- nout snad mo -- hlo tě,
že bych s_tím svým ne -- cho -- di -- la,
kdy -- by ne -- byl v_pě -- cho -- tě.
Pě -- šák, to ti mu -- sím ří -- ci,
ne -- za -- pře se ni -- kdy v_něm,
s_ním doj -- du až na rad -- ni -- ci
u -- si -- lov -- ným po -- cho -- dem.
}

accompaniment = \chordmode {
        \repeat volta 9 {
          g2 | c2 | g2 | e4:7 a:m | a2:m | d2:7 | g4 d:7 | g2 |
          g2 | c2 | g2 | e4:7 a:m | a2:m | d2:7 | g4 d:7 | g2 |
          g2:7 | g2:7 | g2:7 |
        }
        \alternative {
          { g2:7 | c4 f | c4 d:7 }
          { g2:7 | c2 | c2 | e2 | b2:7 | e2 | b2:7 | e2 | b2:7 | e2 | b2:7 | e2:7 | s4 d:7 }
        }
        d2:7 | c2 | d2:7 | g4 c | g2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textb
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
