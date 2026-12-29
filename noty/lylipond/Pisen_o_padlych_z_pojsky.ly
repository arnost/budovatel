\version "2.24.0"
\header {
        title = "Píseň o padlých z Pojsky"
        subtitle = "albánská partyzánská"
        composer = "Sofokli Paparisto"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 419.
% V tisku jen na začátku „3/4 (4/4)“; takty se pravidelně střídají, zde vypsáno změnami taktu.

melody =  \relative c' {
        \clef treble
        \time 3/4 \key e \minor \tempo "Mírně, výrazně" 4=80
        \autoBeamOff
  \partial 4 e8.[( fis16]) |
  g4 e c'8. c16 | \time 4/4 b4 fis2 c'4 | \time 3/4 b4. fis8 b8. a16 |
  \time 4/4 g2~ g8 r e8.[( fis16]) | \time 3/4 g4 e c'8. c16 | \time 4/4 b4 fis2 c'4 |
  \time 3/4 b4. fis8 a8. g16 | \time 4/4 e2~ e8 r e'4 | \time 3/4 e4 b g'8. g16 |
  \time 4/4 fis4 e2 \breathe c8.[( d16]) | \time 3/4 e4. d8 g,8. a16 | \time 4/4 b2~ b8 r e4 |
  \time 3/4 e4 b g'8. g16 | \time 4/4 fis4 e2 \breathe g,8.[( a16]) | \time 3/4 b4. a8 g8. fis16 |
  e2 \bar "|."
}

text = \lyricmode {
Dým ztem -- nil ob -- zor ce -- lý a střel -- ba z~dál -- ky zní,
když re -- ků hlou -- ček smě -- lý se vr -- há v~pla -- me -- ny.
A když se v~ú -- tok da -- jí, jdou láz -- ní kr -- va -- vou,
hr -- din -- sky ži -- vot da -- jí za rod -- nou ze -- mi svou.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  e2.:m | b1 | b2. |
  e1:m | e2.:m | b1 |
  b2. | e1:m | e2.:m |
  e1:m | a4.:m e4.:m | b2.:7 e4:m |
  e2.:m | e1:m | b2.:7 |
  e2:m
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
