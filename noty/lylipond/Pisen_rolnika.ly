\version "2.24.0"
\header {
        title = "Píseň rolníka"
        composer = "Ten Ten-Gil"
        poet = "Pak Sek-Ten, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 112. Tisk je sborová úprava (J. Kapr);
% dvoutaktová instrumentální předehra vynechána. V úvodním „Ech, eja“ (t. 1–8) nese nápěv
% spodní hlas (mf, poco marc.) – ten je zapsán; horní hlas (p) drží na „Ech, eja“ dlouhé
% dvojzvuky a je vynechán. Od t. 9 horní (melodický) hlas.
% Značka „G 6/5“ přepsána jako g:6.

melody = \fixed c' {
        \clef treble
        \time 3/4 \key g \major \tempo "Mírně, ne však zdlouhavě" 4=100
  g2.^"poco marc." | g2 a4 | g4. e8 d4 | e4 d r4 |
  a2. | a4.( g8) b4 | a4. g8 d4 | e4 d r4 \bar "||"
  b4 b b | b4. d'8 b4 | a4. g8 b4 | a4. g8 d4 |
  g4 g g | g4. a8 b4 | a4. g8 d4 | e4 d4. r8 |
  d'4 d'4. b8 | d'8 d' d'2 | d'4 d'4. b8 | d'8 d' d'2 |
  e'4 e'4. d'8 | b4. a8 b4 | a4 g4. b8 | a4. g8 d4 |
  g2. | g4. c'8 b4 | a4. g8 d4 | e4 d r4 \bar "|."
}

text = \lyricmode {
  Ech, e -- ja, ech, e -- ja di -- ja!
  Ech, e -- ja, ech e -- ja di -- ja!
  Na lu -- kách, po le -- sích vše -- chno se ze -- le -- ná.
  Pra -- po -- ry vla -- sti mé zá -- ři -- vě ru -- dé!
  Sem spěj -- te, přá -- te -- lé, do prá -- ce ve -- se -- lé!
  Sví -- tá již ví -- těz -- ně bu -- douc -- nost tou -- že -- ná,
  z_ní svo -- bo -- da vzkvé -- tat nám bu -- de!
}

accompaniment = \chordmode {
  g2.:6 | g2.:6 | g2.:6 | g2.:6 | a2.:m7 | a2.:m7 | g2.:6 | g2.:6 |
  e2.:m | b2.:m7 | e2.:m | a2:m b4:m |
  g2. | g2.:aug | e2.:m | d2. |
  b2.:m | e2.:m | b2.:m | e2.:m |
  c2. | e2.:7 | a2.:m | d2. |
  g2. | c2. | d2. | g2. |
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
