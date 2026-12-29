\version "2.24.0"
\header {
        title = "Armáda míru"
        composer = "Júlia Majláth"
        poet = "S. Szabó, český text L. Kubišta"
}

melody = \relative c'' {
        \clef treble
        \time 4/4 \key as \major \tempo "Pochodem" 4=112
c4\f^"Solo" c8 bes as f f8. des16 | f4 r r8 g as8. g16 |
f4 r r8 es des8. es16 | f4 r r2 |
c'4 c8 bes as f f8. des16 | f4 r r8 g as8. bes16 |
as4 r r8 c g8. bes16 | as4 r r2 |
c4.^\markup { \italic "Refrén" " Sbor" } g8 c4. g8 | c8. des16 es8. des16 c2 | g4. c,8 g'4. c,8 |
g'8. c16 g8. f16 g4 c,8 c \bar "||" \key f \major
c4 c' bes a8 g | f8 g f d c2 | f4 f8 g a g f d' |
c2. r8 c | f4 f d8 c bes d |
c8. c16 d8. e16 f8. c16 bes8. d16 | c2 r8. f16 es8. g16 | f2 r2 \bar "|."
}

text = \lyricmode {
Hří -- ma -- vou ra -- nou per -- lí -- ku
kov ztvár -- ňu -- jí
sta děl -- ní -- ků.
Dě -- la -- jí pro své sou -- dru -- hy
i sou -- stru -- hy
i o -- stru -- hy.
Z~měst i ví -- sek děl -- ný člo -- věk náš
nad svou krás -- nou ze -- mí dr -- ží stráž.
Ro -- ste ar -- má -- da mí -- ru
ve všech kon -- či -- nách.
Věc na -- ši spra -- ve -- dli -- vou
braň, jen prá -- ce ú -- si -- lov -- ná
u stro -- jů a všu -- de na stav -- bách
je na -- še zbraň.
}

accompaniment = \chordmode {
f2:m bes2:m f2.:m bes4:m
f2.:m bes4:m f1:m
f2:m bes2:m f2.:m es4:7
as2. es4:7 as1
c2 f2 c4:7 f4:m c2 c1
c1:7
f2 bes4 c4:7 f4 g4:7 c2 f4 g4:m a4:7 g4:7
c1 f2 bes4 c4:7
f4 e8.:7 a16:7 d4:m bes4 f2. c4:m f1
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
