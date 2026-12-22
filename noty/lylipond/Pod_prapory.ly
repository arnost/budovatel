\version "2.24.0"

\header {
        title = "Pod prapory"
        composer = "Václav Dobiáš"
        poet = "František Halas"
}

PrvniHlas = {
d4 d a' a | gis a f d | g g d' d | cis d bes g |
a8 r16 bes c8 r16 b c4 a | c g r2 | f8 r16 g a8 r16 g a4 f | a4 e r2 |
d4 d a' a | gis a f d | g g d' d | cis d bes g |
a8 r16 bes c4 r a | d4 r r2 |
a4 g f e | d r4 r2
}

DruhyHlas = {
s1*4 |
f8 r16 g a8 r16 gis a4 f | e e r2 | d8 r16 e f8 r16 e f4 d | cis4 cis r2 |
d4 d a' a | gis a f d | g g bes bes | a bes g g |
f8 r16 g a4 r a | d4 r r2 |
f4 e d cis4 | d r r2
}

melody = {
        \time 4/4 \key f \major \tempo "Pochodem" 4=112
\tag #'layout { << { \voiceOne \relative c' \PrvniHlas } \new Voice { \voiceTwo \relative c' \DruhyHlas } >> \oneVoice }
\tag #'midi { \relative c' \PrvniHlas }
        \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Pod pra -- po -- ry re -- pu -- bli -- ky,
po -- zor! vle -- vo hleď -- te, ši -- ky!
při -- pra -- ve -- ně vždy -- cky k~bo -- ji,
Tá -- bor, Žiž -- ka při nás sto -- jí.
S~ne -- přá -- te -- li za -- to -- čí -- me,
na prá -- zdno my ne -- stří -- lí -- me.
Do -- bře miř a klid! Za te -- bou je lid!
}

textB = \lyricmode {
\set stanza = "2."
Pod pra -- po -- ry re -- pu -- bli -- ky,
po -- zor! vle -- vo hleď -- te, ši -- ky!
na ra -- me -- na no -- hy bra -- li,
když hu -- sit -- skou slý -- chá -- va -- li.
Za -- hu -- bit se ne -- ne -- chá -- me,
od -- kaz ot -- ců v~srd -- cích má -- me.
Do -- bře miř a klid! Za te -- bou je lid!
}

accompaniment = \chordmode {
d1:m d:m g:m g:m
f c d:m a
d:m d:m g:m g:m
f2. a4 d1:m d2.:m a4:7 d1:m
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOn \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
