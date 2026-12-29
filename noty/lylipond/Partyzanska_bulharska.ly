\version "2.24.0"
\header {
        title = "Partyzánská"
        subtitle = "bulharská lidová"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 133. Tisk je dvojhlasý; zde jen horní
% (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pevně" 4=96
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        e4. fis8 g8 fis8 e8 g8 | b2 b4 \breathe a8 b8 |
        c'4 e'4 d'4 c'4 | b2~ b4 r4 |
        \repeat volta 2 {
          d'4. e'8 d'8 c'8 b8 a8 | b4.( g8) e4 \breathe c'8 c'8 |
          b4 a4 g4 fis4 | e2~ e4 r4 |
        }
}

text = \lyricmode {
Par -- ty -- zán se puš -- ky chá -- pe, jde se
ne -- pří -- te -- li mstít:
Sbo -- hem, ro -- di -- če a ses -- tro, za váš
klid se půj -- du bít.
}

accompaniment = \chordmode {
        e1:m | e1:m | a2:m d2:7 | g1 |
        \repeat volta 2 {
          d2.:7 b4:7 | e2.:m a4:m | e4:m b4:7 e4:m b4:7 | e1:m |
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
