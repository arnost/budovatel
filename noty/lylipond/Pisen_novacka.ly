\version "2.24.0"
\header {
        title = "Píseň nováčka"
        composer = "Anatol Vieru"
        poet = "A. Toma, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 332–333.
% Místy dvojhlas (tercie, akordy), zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Volným pochodem" 4=100
        \autoBeamOff
  \partial 8 c8 \bar "||"
  f8. g16 a8 f g4 f8 e | d8 c f e d4 r8 c | f8. g16 a8 bes a4 g8 f |
  g8. a16 bes8 c' a4 f | d'4 d' c'8 bes a f |
  bes4 bes8. bes16 a8 g f e | d4 e f g | a2. f4 \bar "||"
  bes2~^\markup { \italic "Refrén" } bes8. f16 d8. f16 | bes2. bes4 | a2~ a8. f16 d8. f16 |
  a2. a4 | g4 d g a | bes8. g16 d'2 bes4 | a8. f16 c'2 e4 | f2.~ f8 r8 \bar "|."
}

text = \lyricmode {
  Kéž pí -- seň vy -- ří -- dí ti můj
  po -- zdrav z~ka -- sá -- ren, ten den, kdy ru -- ko -- val jsem, byl
  nej -- šťast -- něj -- ší den. Pro vel -- kou lid -- skou prav -- du
  jsem v~srd -- ci za -- ní -- cen, jsem v~srd -- ci za -- ní -- cen.
  Bdí věr -- ně vo -- ják náš, nad mí -- rem dr -- ží stráž,
  nad mí -- rem rod -- ných měst a vsí, kde prá -- ce ví -- tě -- zí. __
}

accompaniment = \chordmode {
  \partial 8 s8 |
  f1 | bes4 f bes4. c8:7 | f1 |
  bes2 f | bes2 f |
  bes2 f | d2:m bes | a2. f4:7 |
  bes1 | bes1 | d1:m |
  d2.:m d4:7 | g1:m | g1:m | d4:m a2:m c4:7 | f1 |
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
