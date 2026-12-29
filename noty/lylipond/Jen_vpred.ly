\version "2.24.0"
\header {
        title = "Jen vpřed"
        composer = "K. Gaebel"
        poet = "německý text z r. 1848, český text J. Sládek"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 263.
% Tisk nemá slovní označení tempa.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo 4=112
        \autoBeamOff
  \partial 2 g4 d \bar "||"
  g8 d g a b g a b | c'4 g c' d' |
  b2 r2 \bar "||" \time 2/4 a4 d \bar "||" \time 4/4
  a8 d a b c' a b c' | b4 d' e' c' | d'2 r2 |
  b4 fis d8 e fis g \bar "||" \time 2/4 a4 d \bar "||" \time 4/4
  b4 fis d8 e fis g \bar "||" \time 2/4 a4 r \bar "||" \time 4/4
  g4 d g8 e g a | b4 d' fis' e' | d'4 b a d | g4 r r2 \bar "|."
}

text = \lyricmode {
Jen vpřed! To je na -- še he -- slo na pra -- po -- ru svo -- bo -- dy.
Jen vpřed pro -- ti o -- tro -- kář -- ství, kte -- ré tí -- ží ná -- ro -- dy.
Jen vpřed, a -- by v_té -- to ze -- mi kaž -- dý svo -- bod -- ným se stal,
jen vpřed, a -- by na -- de vše -- mi čest -- ný pra -- por hr -- dě vlál!
}

accompaniment = \chordmode {
  \partial 2 g2 |
  g1 | c2. d4 |
  g1 | d2 |
  d1 | g2 c2 | g1 |
  b1:m | d2 |
  b1:m | d2 |
  g1 | b2:m d4 c4 | g2 d2 | g1 |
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
