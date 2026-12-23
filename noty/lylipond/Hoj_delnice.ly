\version "2.24.0"
\header {
        title = "Hoj, dělníče"
        poet = "Běta K."
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 28–29.

melody =  \relative c' {
        \clef treble
        \time 3/4 \key f \major \tempo 4=120
\partial 4 c4 |
a'2 a4 | a2 a4 | a2. | f2 f4 |
a4( g) f | a( g) f | e2.~ | e4 r c |
a'2 a4 | a2 a4 | a2. | f2 f4 |
a4( g) f | a( g) f | e2.~ | e4 r f |
d4. d8 e f | d2 e8 f | d4. f8 a4 | a2. |
f4 r f8 f | g4 g f8 e | d2 f8 f | d2 f8 f |
a2 f4 | d2 r4 | f4. f8 f4 | a2 a4 |
c2. | c4. c8 c4 | c2 c4 | c2. |
a4 a2 | c4 c2 | bes4. bes8 bes4 | d2 c4 |
a2.~ | a4 r r \bar "|."
}

text = \lyricmode {
Hoj, děl -- ní -- če ty švar -- ný,
jen pí -- seň svo -- ji pěj, __
ať stá -- le zní a šu -- mí
v~ten di -- vý svě -- ta rej. __
Nechť le -- tí ja -- ko ptá -- ček,
jak ptá -- ček, jak ptá -- ček,
nechť se ne -- se jak o -- blá -- ček,
o -- blá -- ček, ať lé -- tat zná.
Ku -- pře -- du pís -- ni spěj,
stá -- le jen dál, jen dál!
Hu -- rá, hu -- rá,
stá -- le jen dál, jen dál. __
}

accompaniment = \chordmode {
\partial 4 r4 |
f2. f f f
f f c:7 c:7
f f f f
d:m d:m a:7 a2:7 d4:m
bes2. bes d:m d:m
d:m g:m d:m d:m
d:m d:m f f
f f f f
f f bes c:7
f f
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } {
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
