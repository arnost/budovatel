\version "2.24.0"
\header {
        title = "Písnička o samopalu"
        subtitle = "Piosenka o pepeszy"
        composer = "Edward Olearczyk"
        poet = "Tadeusz Urgacz, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 208–209. V tisku místy dvojhlas, zde jen horní hlas.
% V tisku má i 2. volta na konci repetiční znaménko; zde je ukončena koncovou čarou.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Svižně" 4=120
        \autoBeamOff
  \partial 4 b,8. c16 |
  \repeat volta 2 {
    d4 g8. fis16 e8 e a g | fis4 b8. a16 g8 d g b | d'4 d'8. d'16 e'4 b8 c' | d'2. b8. d'16 |
    c'4 c'8. c'16 c'8 fis a c' | b4 b8. b16 b8 a g e | d4 d8. e16 b,4 c | d2. fis8.^\markup \italic "Refrén" e16 |
    d4 fis8. a16 fis'4 e'8. c'16 | e'4 d' r b8. d'16 | e'4. e'8 d'4 c' | b2. fis8. a16 |
    g4 g r fis8. a16 | g4 g' r e'8. fis'16 | d'4. e'8 b4 c' | d'2. b8. d'16 |
    c'4 c' r fis8. c'16 | b4 b r g8. e16 |
  }
  \alternative {
    { d4. d8 e'4 d' | g2. b,8. c16 | }
    { d4. d8 e'4 d' | g'2. r4 \bar "|." }
  }
}

text = \lyricmode {
  Ať byl boj ne -- bo od -- dech, v~ú -- to -- cích, na po -- cho -- dech
  o slav -- ném ví -- těz -- ství vo -- ják snil.
  Za vol -- nost měst i cha -- lup stří -- lel ze sa -- mo -- pa -- lu,
  kte -- rý mu brat -- rem rod -- ným byl.
  Sa -- mo -- pa -- le, ty můj sa -- mo -- pa -- le, to -- mu je už řa -- da let.
  Vo -- ják, kte -- rý rád tě mí -- val, bu -- du -- je dnes no -- vý svět.
  Vo -- ják, kte -- rý rád tě mí -- val, bu -- du -- je dnes no -- vý svět. Je -- nom
  je dnes no -- vý svět.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 2 {
    g2 c | d2 g | g2 c | d2. e4:7 |
    a2:m d:7 | g2 a:7 | d1 | g1 |
    d1:7 | fis4 b:m e2:m | a2:m d4 b:7 | e1:m |
    a2.:7 d4:7 | g1 | g1 | d2. e4:7 |
    a2.:m d4:7 | g1 |
  }
  \alternative {
    { d1:7 | g1 | }
    { d1:7 | g1 | }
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
