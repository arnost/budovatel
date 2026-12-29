\version "2.24.0"
\header {
        title = "Hymna polských družstevníků"
        composer = "Ludomir Rogowski"
        poet = "Kazimierz Andrzej Czyżowski, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 206.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=112
        \autoBeamOff
  \partial 4 d8. d16 |
  g4 fis4 g4 \tuplet 3/2 { a8 b8 c'8 } | d'2 b4 g8. g16 |
  e'4 d'8 c'8 b4 c'8 d'8 | a2. r4 |
  c'8 b8 a8 g8 fis8 e8 d8. d16 | d'2 b4 g8 b8 |
  e'4 d'8 cis'8 b8[ a8] b8 c'!8 | d'2 r4 d8. d16 |
  \textMark \markup \italic "Refrén"
  g4 g8 fis8 e4 d8. a16 | g2 r4 d8. d16 |
  b4. b8 c'8 a8 d'8. c'16 | b2 r4 g8 g8 |
  e'4 c'8. e'16 d'4 g8. g16 | c'4 a8. c'16 b4 r4 |
  g8. g16 fis8 e8 d4 \tuplet 3/2 { d8 g8 b8 } | d'2 r4 g8 g8 |
  e'4 d'8. g16 c'4 b8. d16 | a2( g4) r4 \bar "|."
}

text = \lyricmode {
My jsme ob -- ča -- né no -- vé -- ho stá -- tu, bu -- du --
jem pra -- cí svou lep -- ší svět,
kde už ne -- o -- tro -- čí člo -- věk zla -- tu
a kde ne -- vol -- ník hla -- vu svo -- ji zved.
Zpěv náš bra -- tr -- ský nechť pro -- ni -- ká
do všech ví -- sek měs -- ta do ro -- din,
srd -- ce nechť od -- my -- ká.
Kdo je ze -- mě té syn,
v~ši -- ku druž -- stev -- ním s~ná -- mi jde
vpřed z~pra -- chu ke slun -- ci po -- zved -- nout svět.
}

textB = \lyricmode {
Ne -- ní tře -- ba nám mo -- ci ni zla -- ta, ne -- boť
duch no -- vý dnes vlád -- ne nám.
Ro -- di -- na jsme vzá -- jem -- no -- stí spja -- tá,
mi -- zí roz -- dí -- ly o -- trok ne -- bo pán.
}

textC = \lyricmode {
Ru -- ku v~ru -- ce jak ře -- tě -- zu člán -- ky o --
bep -- nem ce -- lý svět dí -- lem svým.
Lás -- ka pře -- kle -- ne svět ja -- ko blan -- kyt,
prá -- ce u -- či -- ní ži -- vot ra -- dost -- ným.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  g1 | g1 | c2 g2 | d1 |
  d1:7 | g2 e2:m | a1 | d1 |
  g2 c4 d4:7 | g1 | g2 d2:7 | g1 |
  c2 g2 | d2 g2 | e2:m d4 g4 | d2 g2 |
  c2 d2:7 | g1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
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
