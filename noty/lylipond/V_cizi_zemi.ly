\version "2.24.0"
\header {
        title = "V cizí zemi"
        subtitle = "Píseň vězněných a deportovaných"
        composer = "albánský autor neznámý"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 416. Poslední takt (2. volta) má
% v tisku jen 7/8 (fis2~ fis4 r8) – zachováno.

kratky = \set Timing.measureLength = #(ly:make-moment 7/8)

melody = {
        \clef treble
        \numericTimeSignature \time 4/4 \key d \major \tempo "Volně, ale ne melancholicky" 4=76
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        \partial 4 a'8. d''16 \bar "||"
        cis''4. b'8 a'8. b'16 g'8. a'16 | fis'2~ fis'8 r8 a'8. d''16 |
        cis''4. b'8 a'8. b'16 g'8. a'16 | fis'2~ fis'8 r8 a'8. d''16 |
        \repeat volta 2 {
          fis''4. e''8 d''8. cis''16 \tuplet 3/2 { e''8[( d''8]) cis''8 } |
          b'2~ b'8 r8 cis''8. d''16 |
          cis''4. b'8 a'8. b'16 g'8. a'16 |
        }
        \alternative {
          { fis'2~ fis'8 r8 a'8. d''16 | }
          { \kratky fis'2~ fis'4 r8 \bar "|." }
        }
}

text = \lyricmode {
Vzdá -- len v~ze -- mi ci -- zí vzpo -- mí -- nám,
na svůj do -- mov, kte -- rý v~dá -- li mám.
Kde jsi Al -- bá -- ni -- e, mat -- _ ko má,
ze -- mě krás -- ná, slad -- ká, mi -- lost -- ná?
Kde jsi ná?
}

accompaniment = \chordmode {
        \partial 4 s4 |
        a1:7 | d1 |
        a1:7 | d1 |
        \repeat volta 2 {
          d1 | g1 | a1:7 |
        }
        \alternative {
          { d1 | }
          { d2.. }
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
