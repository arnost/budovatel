\version "2.24.0"
\header {
        title = "Píseň o Mine Peze"
        composer = "albánský autor neznámý"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 407. Tisk nemá označení tempa.

melody = {
        \clef treble
        \time 2/4 \key f \major \tempo 4=84
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        \partial 4 d'8. e'16 |
        f'4 d'4~ | d'8 r8 f'8. g'16 | a'4 a'4~ | a'8 r8 a'8. a'16 |
        d''4 c''4 | g'8. bes'16 a'4~ | a'8 r8 a'8. bes'16 |
        \repeat volta 2 {
          c''8 bes'8 a'8 g'8 | f'8.[( g'16]) a'4~ | a'8 r8 e'8. f'16 | g'4 f'4 |
        }
        \alternative {
          { e'8. f'16 d'4~ | d'8 r8 a'8. bes'16 | }
          { e'8. a'16 d'4~ | d'8 r8 r4 \bar "|." }
        }
}

text = \lyricmode {
Kde je dce -- ra? Kde můj ma -- lý?
Proč je dr -- ží v~o -- ko -- vech.
A mé rod -- né věz -- ní v~dá -- _ li
na i -- tal -- ských o -- stro -- vech.
A mé o -- stro -- vech.
}

accompaniment = \chordmode {
        \partial 4 s4 |
        d2:m | d2:m | d2:m | d2:m |
        bes4 f4 | g4:m a4:7 | a2:7 |
        \repeat volta 2 {
          c2 | f2 | f2 | f2 |
        }
        \alternative {
          { a4:7 d4:m | d2:m | }
          { a4:7 d4:m | d2:m | }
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
