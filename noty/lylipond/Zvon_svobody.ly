\version "2.24.0"
\header {
        title = "Zvon svobody"
        composer = "Li Ken-U"
        poet = "Kim San-Hun, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 109. Tisk je sborová úprava (J. Kapr);
% zde jen horní (melodický) hlas, ostatní hlasy vynechány.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key e \major \tempo "Mírně" 4=92
  b,8. cis16 e2 gis4 | \tuplet 3/2 { fis8 e gis } b,2~ b,8 r8 |
  b,8. cis16 b2 gis4 | \tuplet 3/2 { fis8 e gis } fis2~ fis8 r8 |
  cis4 e2 gis4 | \tuplet 3/2 { fis8 e gis } cis2~ cis8 r8 |
  b,8. cis16 e4. b8 \tuplet 3/2 { cis'8 b cis' } | e2 r4 cis'8. cis'16 |
  e'2~ e'8 r8 cis'8. cis'16 | b2~ b8 r8 \tuplet 3/2 { cis'8 cis' cis' } |
  cis'4 gis b8. b16 b4~ | b8. cis'16 b4 cis'8. cis'16 cis'4 |
  \tuplet 3/2 { gis8 gis b } e2. \bar "|."
}

text = \lyricmode {
  Zvo -- nu pí -- seň po vla -- sti mé __
  vol -- ně le -- tí, mo -- hut -- ně zní. __
  Sla -- ví lid ví -- těz -- ství své, __
  svo -- bod -- ná vlast já -- so -- tem hřmí.
  Stá -- le dál, __ ště -- stí vstříc, __ sou -- dru -- zi,
  ště -- stí vla -- sti své __ chcem dát, svor -- ni být, svo -- bod -- ně žít.
}

accompaniment = \chordmode {
  e1 | e1 | gis1:m | a1:6 | cis1:m | fis4:m cis2.:m |
  e2.:6 b4:7 | e2. cis4:m | a2. fis4:m | e2. a4 |
  a2 gis2:m | e2 cis2:m | e1 |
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
