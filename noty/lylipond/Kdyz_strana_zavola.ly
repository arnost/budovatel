\version "2.24.0"
\header {
        title = "Když strana zavolá"
        composer = "István Sárközy"
        poet = "Olga Sárközy, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 354–355.
% Refrén je v tisku vícehlasý (akordy), zde jen horní hlas.
% Repetice od začátku pro pět slok; volty jsou v tisku označeny „1.“ a „2.“ (2. = po poslední sloce).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=112
        \autoBeamOff
        \repeat volta 5 {
          e4. e8 d4 e | a,2 a,4 r | e4. fis8 g4 a | e2 e4 r |
          e4 fis g a | b8 b4. g4 e | d'4. d'8 b4 a | g2 g4 r \bar "||"
          g2^\markup { \italic "Refrén" } a4. c'8 | g4. a8 g2 | e4. e8 d4 c | g1 |
          g2 a4. c'8 | g4. a8 g2 | a4. a8 c'4 d' | e'1 |
          d'2 e'4. d'8 | a4. b8 a2 | c'4. c'8 d'4 d' | e'2( bes4 a) |
          d'2 e'4. d'8 | a4. b8 a2 |
        }
        \alternative {
          \volta 1,2,3,4 { c'4. e'8 d'4 d' | c'2. r4 | }
          \volta 5 { c'4. e'8 d'4 g' | g'2\fermata r2 \bar "|." }
        }
}

text = \lyricmode {
  Vzhů -- ru, ko -- mu -- ni -- sti, za ve -- li -- kým dí -- lem!
  Bu -- ší prud -- kým te -- pem prá -- ce srd -- ce va -- šich dí -- len.
  Když stra -- na za -- vo -- lá, buď vždy při -- pra -- ven.
  Nás vál -- ka ne -- zdo -- lá, stra -- na ve -- de zem.
  Když stra -- na za -- vo -- lá, buď vždy při -- pra -- ven, __
  nás vál -- ka ne -- zdo -- lá,
  stra -- na ve -- de zem.
  stra -- na ve -- de zem.
}

accompaniment = \chordmode {
  \repeat volta 5 {
    a2:m d2 | a1:m | a2:m d2 | a1:m |
    a4:m d4 c4:m a4:m | b2:m c2 | b2:m c4 d4:7 | g1 |
    c2 f2 | c4. f8 c2 | a2.:m f4 | c2. g4:7 |
    c2 f2 | c4. f8 c2 | f1 | e1:7 |
    bes2 e2:7 | a1:m | f2 d2:m | c1:7 |
    bes2 e2:7 | f4. g8:7 d2:m |
  }
  \alternative {
    \volta 1,2,3,4 { c2 d4:m g4:7 | c1 | }
    \volta 5 { c2 g2:7 | c1 | }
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
