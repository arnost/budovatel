\version "2.24.0"
\header {
        title = "Srdce generála"
        composer = "Henryk Swolkień"
        poet = "R. Stiller, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 182–183. Tisk je převážně dvojhlasý,
% zde jen horní (melodický) hlas.

melody = \fixed c {
        \clef treble
        \time 4/4 \key e \minor \tempo "Slavnostním pochodem" 4=104
        \autoBeamOff
  g'4\p g' fis' fis'8. g'16 | e'4 e' r e'8 g' | b'4 b'8 b' d''4 cis'' | b'2 r |
  b'4 b' a' a'8. b'16 | g'2 fis'4 e'8 fis' | g'4 e'8 e' g'4 a' | fis'2 r |
  g'4 g' fis' fis'8. g'16 | e'4 e' r e'8 g' | b'4 b'8 b' d''4 cis'' | b'2 r4 b'8. b'16 |
  e''2 d''4 c'' | b'4 g' r e'8 fis' | g'4 e'8 e' g'4 a' | b'2 r4 b'8. b'16 |
  e''2 d''4 c'' | b'4 g' r e'8 fis' | g'4 e'8 e' g'4 a' | b'2 r \bar "||"
  \key e \major
  b'4. b'8 b'4 b'8 b' | e''4 e'' r e''8. e''16 | e''2 dis''4 cis'' |
  dis''2 gis'4 gis'8. gis'16 | cis''2 b'4 a' | b'4 gis' r e'8. fis'16 |
  gis'2 fis'4 e' | b'4 b' r b'8. b'16 | e''2 dis''4 cis'' |
  dis''4 gis' r gis'8. a'16 | b'2 a'4 fis' | b'4 e' r2 \bar "|."
}

text = \lyricmode {
  Tě -- lo ze -- mě už kry -- je, kví -- tí za -- čí -- ná na něm kvést,
  srd -- ce však dá -- le ži -- je na před -- měs -- tích špa -- něl -- ských měst.
  To srd -- ce táh -- lo s~voj -- skem s~plá -- ní so -- vět -- ských dá -- le vpřed.
  Ke svo -- bo -- dě šlo Pol -- skem a do Pol -- ska přes ce -- lý svět.
  Ke svo -- bo -- dě šlo Pol -- skem a do Pol -- ska přes ce -- lý svět.
  Do -- ved -- lo se jak gra -- nát roz -- bít na srd -- ce ste -- rá.
  Ta -- ko -- vé by -- lo srd -- ce ge -- ne -- rá -- la Wal -- te -- ra.
  Ta -- ko -- vé by -- lo srd -- ce ge -- ne -- rá -- la Wał -- te -- ra.
}

accompaniment = \chordmode {
  e2:m b:7 | e1:m | e2:m fis:7 | b1:m |
  e2.:m b4:7 | e1:m | e2.:m a4 | b1:7 |
  e2:m b:7 | e1:m | e2:m fis:7 | b2.:m b4:7 |
  e2:m d:7 | e2.:m c4 | e2.:m a4:m | b1:7 |
  e2:m d:7 | e2.:m c4 | e2.:m a4:m | b1:7 |
  e2. b4:7 | e2. a4 | a1 |
  b2 e | a2 b:7 | e1 |
  e1 | b1:7 | e2. a4 |
  b4 e2. | e2 a4 b | e1 |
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
