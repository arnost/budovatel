\version "2.24.0"
\header {
        title = "Píseň strážného"
        composer = "Kim Sun-Nam"
        poet = "Pak San-Un, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 115. Tisk je sborová úprava (J. Kapr):
% text zpívá spodní hlas, horní hlasy drží vokalízu „á“ v akordech (podle poznámky pod
% písní: doprovod co nejjemněji – akordické tremolo ve vyšší poloze). Zapsán spodní hlas
% s textem; dvoutaktová instrumentální předehra vynechána. Repetice t. 1–6 podle tisku
% (bez začáteční repetiční značky, opakuje se od dvojité taktové čáry za předehrou);
% 2. sloka je v tisku jen jako text pod notami.

melody = \fixed c' {
        \clef treble
        \time 6/8 \key d \major \tempo "Volně" 4.=48
  \repeat volta 2 {
    a,4. d4 a,8 | d8 e fis fis4. | fis8 e b a4 d8 | e4( b,8) a,4. |
    a,4. d4 a,8 | d8 e fis fis4. |
    \tempo "rallent." 4.=42
    fis8 e b a4 g8 |
    \tempo "a tempo" 4.=48
    b,8( e d) fis4.\fermata |
  }
  a,8 a4~ a4 r8 | \time 9/8 fis8 d e a4.~ a4 r8 |
  \time 6/8 a,8 a4~ a4 r8 |
  \time 9/8 \tempo "rallent." 4.=40
  fis8 d e a4.~ a4.\fermata \bar "|."
}

text = \lyricmode {
  Plá hvě -- zda nad vla -- stí mou,
  o -- chra -- nu v_ní lid cí -- tí.
  Noc ze -- mi ne -- kry -- je tmou,
  ne -- be jen mod -- ře sví -- tí.
  Jak zář __ ú -- svi -- tu vzplá, __
  den nám __ ví -- těz -- ství dá! __
}

accompaniment = \chordmode {
  \repeat volta 2 {
    d2.:7 | d2.:6 | d4.:6 d4.:7 | a2.:7 |
    d2.:7 | d2.:6 | e2.:m7 | d2.:6 |
  }
  d2. | d4.*3 | d2. | d4.*3:6 |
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
