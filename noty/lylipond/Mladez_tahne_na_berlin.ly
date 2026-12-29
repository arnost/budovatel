\version "2.24.0"
\header {
        title = "Mládež táhne na Berlín"
        composer = "André Asriel"
        poet = "KuBa, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 262.
% Předtakt (5/16) a poslední takt (9/16) jsou nesouměrné přesně podle tisku.
% Takt 6: v tisku pod 3. a 4. dobou druhý hlas (d', c'), takt 7 pod 1. dobou b; zde jen melodie.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Radostným pochodem" 4=112
        \autoBeamOff
  \partial 16*5 c16 f8. a16 |
  d'4 c' bes8. a16 bes8. g16 | a4 c' r8. c16 f8. a16 |
  bes4 a g8. fis16 g8. e16 | c2 r8. f16 e8. es16 |
  d4 f bes8. bes16 c'8. d'16 | c'4 a f8. e16 f8. fis16 |
  g4 d e f | g4 a bes b |
  d'8. c'16 bes8. a16 c'8. bes16 g8. a16 | f4 r8 r8. \bar "|."
}

text = \lyricmode {
Jde šváb -- ské děv -- če, Mni -- cho -- van -- ka mla -- dá,
jde chla -- pec z_kra -- je, kte -- rým te -- če Rýn.
A ne -- za -- sta -- ví na hra -- ni -- ci žád -- ná stráž
ten svo -- bod -- ný a druž -- ný po -- chod náš:
to mlá -- dež na -- še tá -- hne na Ber -- lín.
}

accompaniment = \chordmode {
  \partial 16*5 s16*5 |
  f2 c2:7 | f1 |
  g2:m c2:7 | c2:7 f2 |
  bes1 | f2 d2:m |
  g1:m | c1 |
  f2 c2:7 | f4 s8 s8.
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
        <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
