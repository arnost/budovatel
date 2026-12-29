\version "2.24.0"
\header {
        title = "Píseň osvobození"
        composer = "Kim Sun-Nam"
        poet = "Lim-Hua, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 111. Tisk je sborová úprava (J. Kapr);
% zde jen horní (melodický) hlas. Jednořádková instrumentální předehra a instrumentální běhy
% nižšího hlasu (v t. 8 a 12) vynechány. 2. sloka je v tisku jen jako text pod notami.
% T. 12: v tisku půlová nota s tečkou, ale svázaná osmina stojí na 3. době – zapsáno e'2~ e'8.
% T. 16: za půlovou notou jen čtvrťová pauza (zapsáno r2).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \major \tempo "Pochod" 4=116
  \repeat volta 2 {
    a4 a8. a16 e2 | a4 \tuplet 3/2 { b8( cis' b) } e2 | e4 cis e fis | a2. r4 |
    cis4 cis8. cis16 cis2 | \tuplet 3/2 { cis8( b, cis) } fis8.( e16) b,2 |
    b,8.( cis16) cis8( e) fis8.( a16) a8( b) | e2. r4 |
    e4 a8. a16 a2 | fis4 b8. b16 b2 | a4 fis b e | e'2~ e'8 r8 r4 |
    cis'4 cis'8. cis'16 cis'2 | d'4 cis'8. a16 a2 | b4 e8.( cis'16) cis'4 b | a2 r2 |
  }
}

text = \lyricmode {
  Slyš, li -- de můj ko -- rej -- ský,
  slyš vše vů -- kol vřít.
  Hlas mo -- hut -- ný svo -- bod -- ný
  slyš __ svou __ ze -- mí __ znít.
  Ať moc -- ně hřmí hlas spo -- leč -- ný.
  Vpřed, jen vpřed, jen dál! __
  Boj ví -- těz -- ný, boj ko -- neč -- ný
  v_na -- ší vla -- sti vzplál.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    a1 | a1 | a2 cis4:m b4:m | a1:6 |
    a1:6 | fis1:m7 | e2 a2:6 | cis2:m a2:6 |
    a1 | d1:6 | fis2:dim b4:m e4 | e1:sus4 |
    a1:aug | eis4:dim7 a2.:aug | fis4:m e2.:7sus4 | a1 |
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
