\version "2.24.0"
\header {
        title = "Pochod Dombrovského brigády"
        composer = "autor hudby neznámý"
        poet = "A. Czak, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 184. Tisk je dvojhlasý,
% zde jen horní (melodický) hlas.

melody = \fixed c {
        \clef treble
        \time 2/4 \key c \minor \tempo "Pochodem, odhodlaně" 4=116
        \autoBeamOff
  c'4 c'8. d'16 | es'4 es'8. f'16 | g'2 | g'4 r8. g'16 |
  g'4 d'8 es' | f'4 es'8 d' | c'2~ | c'4 r |
  c'4 c'8. d'16 | es'4 es'8. f'16 | g'2 | g'4 r |
  d''4 b'8 g' | d''4 es''8 d'' | c''2~ | c''4 r8. c''16 |
  c''4 g'8. g'16 | c''4 g'8. g'16 | c''2 | c''4 r8. c''16 |
  c''4 g'8. g'16 | c''4 g'8. g'16 | c''2~ | c''4 r8 c''8 |
  es''4 d''8[( c'')] | bes'8 bes' as' g' | c''2 | g'4 r |
  g'4 d'8 es' | f'4 es'8 d' | c'4( c'' | bes' as') |
  g'4 d'8 es' | f'4 es'8 d' | c'2~ | c'4 r \bar "|."
}

text = \lyricmode {
  Vpřed, vo -- já -- ci pro -- le -- tá -- ři, za Špa -- ně -- lů vol -- nost se bít.
  Mů -- žem dnes pad -- nout na strá -- ži, neb zí -- tra svo -- bo -- dni být.
  Jen ne -- že -- let ži -- vo -- ta své -- ho, když fa -- ši -- smus po -- třen být má.
  Hu -- rá, bri -- gá -- do Dom -- brov -- ské -- ho, svo -- bo -- dy pra -- por už vlá.
  Svo -- bo -- dy pra -- por už vlá.
}

accompaniment = \chordmode {
  s2 | c2:m | c2:m | c2:m |
  g2 | g2 | c2:m | c2:m |
  c2:m | c2:m | c2:m | c2:m |
  g2:7 | g2:7 | c2:m | c2:m |
  c2:m | c2:m | c2:m | c2:m |
  c2:m | c2:m | c2:m | c4.:m f8:m |
  c2:m | bes2 | c2:m | c2:m |
  g2 | g2 | c4:m f:m | f2:m |
  g2 | g2 | c2:m | c2:m |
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
