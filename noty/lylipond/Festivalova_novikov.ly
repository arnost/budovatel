\version "2.24.0"
\header {
        title = "Festivalová"
        composer = "Anatolij Novikov"
        poet = "Vladimir Charitonov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 50–51. Tisk je harmonizovaný (akordy pod melodií), zde jen horní (melodický) hlas.

melody =  \relative c' {
        \clef treble
        \time 6/8 \key es \major \tempo "Živě" 4.=104
r4 r8 r4 bes8 | es4 f8 g4 as8 | bes4 c8 bes4 as8 | g4 es8 f4 bes,8 |
es4 r8 r4 d8 | g4 a8 bes4 c8 | d4 es8 d4 c8 | bes4 g8 a4 d,8 |
g4 r8 r4 es8 | c'4 c8 c4 d8 | bes4 bes8 bes4 c8 | as4 as8 as8[( bes]) as8 |
g4 r8 r4 es8 | c'4 c8 es4 c8 | bes4 g8 c4-> bes8 | as4 g8 f4 c'8 |
bes4.~ bes8 r r \bar "||"
\mark \markup \small \italic "Refrén"
es4.-> es-> | es-> es8 d c | bes4 g8 as4 f8 | es4 g8 bes4. |
es4.-> es-> | es-> es8 d c | bes4 g8 as4 bes8 | es4.~ es8 r r \bar "|."
}

text = \lyricmode {
Jsme dě -- ti ze -- mí roz -- lič -- ných, svým zítř -- kům vlád -- ne -- me
a s~pís -- ní mí -- ru na rtech svých v~boj za mír půj -- de -- me.
Všech ú -- ze -- mí zde na ze -- mi jsme výz -- vy k~bo -- ji hlas,
kdo ni -- číš svět, slyš na -- še: „Zpět!“ jsme mí -- ru pev -- ná hráz!
Mír! Mír! Mír! Po -- žá -- ru vál -- ky u -- chrá -- ní -- me svět!
Mír! Mír! Mír! Ve jmé -- nu li -- du dá -- le vpřed!
}

accompaniment = \chordmode {
s4. s4 es8 | es4. es4 as8 | es4 es8 c4:7 f8:m | es4. bes4.:7 |
es4. es4 d8:7 | g2.:m | g4.:m g4:m d8 | g4.:m d4.:7 |
g2.:m | as2. | es4. es4 c8:7 | f4.:m bes4. |
es2. | as2. | es4. c4.:7 | f2.:m |
bes2. |
es4. as4. | es4. as4.:7 | es4. g4.:7 | c4.:m bes4. |
es2. | as2. | es4. bes4.:7 | es2. |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" {
             \autoBeamOff
             \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
             \melody }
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
