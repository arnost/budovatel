\version "2.24.0"
\header {
        title = "Miluji novou Čínu"
        composer = "upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 79–81. Ve sloce dvojhlas, zde horní (melodický) hlas;
% v refrénu jen hlas 1 (S. T.), hlasy 2 a 3 (A., B.) s vlastním textem vynechány.
% Předehra (2 takty) je jen nástrojová. Číslice 5 nad značkou akordu = holá kvinta.

melody = \fixed c' {
        \clef treble
        \time 3/4 \key f \major \tempo "Allegretto" 4=100
        \autoBeamOff \set melismaBusyProperties = #'()
  R2.*2
  \repeat volta 2 {
    \time 3/4 c8 d a2 |
    \time 2/4 g8 g4 a8 | f4 d8 f | c2 | c'4 c'8 a | g4 g8 a |
    d'2 | c'4 c8 d | f4 f8 d | f2 | g4 r8 c |
    c'4 c'8 a | g8 g4 a8 | g4 d8 c | f2 |
    bes4 bes | d'4 d' | c'4 a8 c' | g4 r |
    f4 f | g4 g | a4 g8 f | d8 \breathe r16 c d8 c |
    c'4 a8 c' | d'4 d' | c'4. a8 | g8 \breathe r16 a g8 a |
    c'4. a8 | g8 g4 a8 | g4. d16( c) | f2\fermata \bar "||"
    \time 4/4 d'8 a c'2. |
    \time 2/4 c8 d f g |
    \time 4/4 a8 c' d'2. \breathe |
    \time 3/4 c'8 d' a4. g8 |
    \time 2/4 f8 g a c' |
    \time 4/4 d'8 a c'2. \breathe | c8 d a2 r4 |
    c8 c16 d f8 g a2 \breathe | c'8 a c'2. |
    d'8 c' f' d' c'2 \breathe | d'8 f' a2. |
  }
  \alternative {
    { f'8 d' c' d' c'2\fermata }
    { f'8 d' c' d' f'2\fermata \bar "|." }
  }
}

text = \lyricmode {
  Mi -- lu -- ji vel -- kou no -- vou Čí -- nu svou,
  lid je -- jí sil -- ný a pev -- ný, ve -- li -- ká je -- ho slá -- va
  zvu -- čí ze -- mí s~ne -- ko -- neč -- nou roz -- lo -- hou,
  od -- va -- hou, pra -- cí i zbra -- ní,
  kul -- tu -- ru svou lid náš chrá -- ní, ve -- de nás
  zví -- tě -- zit skvě -- lý Mao Ce -- tun a věr -- ná
  vždy stra -- na ko -- mu -- ni -- stic __ _ ká.
  Ze -- mě má, před -- ků ze -- mě vy -- rů -- stá,
  ze -- mi mé lid všech -- nu svo -- ji sí -- lu dá.
  Mi -- lu -- ji lid no -- vé Čí -- ny své.
  Čí -- ny své sil -- né, bo -- ha -- té. Ze -- mě má
  krás -- ná vy -- rů -- stá. Krás -- ná vy -- rů -- stá.
}

textII = \lyricmode {
  Mi -- lu -- ji vel -- kou no -- vou Čí -- nu svou,
  kte -- rá teď v~bo -- hat -- ství vzkvé -- tá, kte -- rá zní pís -- ní prá -- ce,
  zpí -- vá ze -- mí no -- vou lid -- skou od -- va -- hou:
  ve mě -- stech i ve ves -- ni -- cích,
  v~li -- dech, v~prá -- ci sou -- tě -- ží -- cích, všu -- de, kam
  krá -- čí lid no -- vou ces -- tou svou. Sta -- ví -- me
  zem svou pev -- nou, sil -- nou, bo -- ha -- tou.
}

accompaniment = \chordmode {
  s2.*2
  \repeat volta 2 {
    f2.:6 |
    g2:m | d2:m | a2:m | f2 | c2 |
    g2:m | c2:1.5 | d2:m | d2:m | d2:m |
    d2:m | g2:m | c2 | f2:1.5 |
    bes2 | bes2 | f2 | c2 |
    d2:m | g2:m | f2 | c2:7 |
    f2 | d2:m | f2 | c2 |
    a2:m | g2:m | c2 | f2:1.5 |
    f1:6 |
    f4:6 bes4 |
    f2:6 g2:m |
    c2.:1.5 |
    d2:m |
    f1 | f1 |
    f1 | f1 |
    f1:6 | f1:6 |
  }
  \alternative {
    { f2:6 f2:1.5 }
    { f2:6 f2:1.5 }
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
          \new Lyrics \lyricsto "one" \textII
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
