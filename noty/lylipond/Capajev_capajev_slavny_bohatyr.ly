\version "2.24.0"
\header {
        title = "Čapajev, Čapajev slavný bohatýr"
        poet = "český text Michal Sedloň"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 56. Místy dvojhlas, zde jen horní (melodický) hlas;
% drobné noty pro ruský text vynechány.

melody = \relative c' {
        \clef treble
        \time 2/4 \key bes \major \tempo "Pochodem" 4=108
        \autoBeamOff
r4 r8
\repeat volta 3 {
f8 | bes4 bes8 a | g4 g8 f | es4 es8 g | c4. bes8 |
a4 f8 g | a8[( f]) g a | bes4 bes8 f | bes4. f8 |
d'4 d8 c | bes4 bes8 a | g4 g8 g | c4. bes8 |
a4 f8 g | a8[( f]) g a | bes4 bes8 f | bes4.
}
}

text = \lyricmode {
Ča -- pa -- jev, Ča -- pa -- jev, sla -- vný bo -- ha -- týr,
když táh’ přes U -- ral, po -- stra -- chem vra -- hů byl.
Ča -- pa -- jev, Ča -- pa -- jev, sla -- vný bo -- ha -- týr,
když táh’ přes U -- ral, po -- stra -- chem vra -- hů byl.
}

accompaniment = \chordmode {
s4.
\repeat volta 3 {
s8 | bes2 | es2 | c2:m | c2:m |
f2 | f2 | bes2 | bes4. s8 |
bes2 | es2 | c2:m | c2:m |
f2:7 | f2:7 | bes2 | bes4.
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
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
