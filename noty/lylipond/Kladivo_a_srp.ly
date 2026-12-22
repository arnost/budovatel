\version "2.24.0"
\header {
        title = "Kladivo a srp"
        composer = "Alois Hába"
        poet = "Ladislav Urban"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 52; jen melodie (1. hlas), ostatní hlasy vynechány.

melody = \relative c' {
        \clef treble
        \time 2/4 \key bes \major \tempo "Pevně a živě" 4=112
        \autoBeamOff
  f4 r | bes4. a8 | bes8-> g f4 | f4 r |
  bes,4 bes8 d | ees4 f | g4 r | R2 |
  ees4 ees8 f | g4 a | bes4 f | R2 |
  g4 c8-> bes | a4 f | bes4 r | R2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Ne, rů -- že ne -- pře -- zí -- rám,
teď srp mi po -- dej však,
ač se skrá -- ně pot stí -- rám,
o ja -- su mlu -- ví zrak.
}

textII = \lyricmode {
\set stanza = "2."
Ne, lás -- ku ne -- pře -- zí -- rám,
teď kla -- di -- va však čas,
čím pev -- ně -- ji je sví -- rám,
tím lé -- pe bu -- de zas.
}

textIII = \lyricmode {
\set stanza = "3."
Bez bí -- dy, be -- ze zmat -- ku,
bez stra -- chu z_pří -- štích dní
i z_rů -- že ros -- ných plát -- ků
se ra -- dost ro -- ze -- zní.
}

textIV = \lyricmode {
\set stanza = "4."
A lás -- ce v_šťast -- né rá -- no
ne -- řek -- ne bí -- da: Trp!
Rů -- že a lás -- ka? A -- no.
Teď: kla -- di -- vo a srp!
}

accompaniment = \chordmode {
  bes2 | ees2 | bes2 | s2 |
  bes2:7 | ees4 bes | ees2 | s2 |
  c2:m | f2 | bes2 | s2 |
  ees4 c8 bes | a4:7 f:7 | bes2 | s2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
          \new Lyrics \lyricsto "one" \textIV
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
