\version "2.24.0"
\header {
        title = "Stateční letci"
        composer = "Mircea Alexe"
        poet = "C. Ghiban, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 336–337.
% V tisku převážně dvojhlas (tercie, sexty), zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Pochodem" 4=112
        \autoBeamOff
  \partial 4 c8. f16 |
  \repeat volta 2 {
    a8 a g a | bes4 d8 e | f8 g f r |
    r4 e8 a | c'8 c' b! c' | d'4 a8 b! | c'8 d' c' r |
    r4 bes8 c' | d'8 d' g a | bes4 a8 bes | c'4 a |
    f'8 r f e | d8 d e f | g4 f8 g | a4 b!4 |
    c'8 r a8.^\markup { \italic "Refrén" } c'16 \bar "||" g2~ | g8 r bes8. d'16 | a2~ |
    a8 r c'8. f'16 | e'4 c'8. e'16 | d'4 bes8 d' | c'2~ |
    c'8 r c'8. c'16 | cis'4 cis'8. cis'16 | d'4 d'8. d'16 | e'4 e'8. e'16 |
    f'4 e'8. d'16 | e'4 c'8. g16 | d'4 b!8. g16 | c'2~ |
    c'8 r a8. c'16 | g2~ | g8 r bes8. d'16 | a2~ |
    a8 r c'8. f'16 | e'4 c'8. e'16 | d'4 bes8. d'16 | c'2~ |
    c'8 r c'8. c'16 | f'4 f'8. f'16 | es'4 es'8. es'16 | des'4 aes8. bes16 |
    c'4 a!8. f16 | d'4 bes8. g16 | c'4 d8. e16 |
  }
  \alternative {
    { f2~ | f8 r c8. f16 | }
    { f2~ | f8 r r4 \bar "|." }
  }
}

text = \lyricmode {
  Od sou -- stru -- hu, od plu -- hu při -- šel kaž -- dý z~nás
  chrá -- nit prá -- ci sou -- dru -- hů, brá -- nit dra -- hou vlast.
  Kov se v~slun -- ci za -- bly -- ští, du -- ní mo -- to -- ry,
  vzo -- rem jsou nám sta -- lin -- ští slav -- ní so -- ko -- li.
  Sta -- teč -- ní __ let -- ci jsou __ pá -- ny svých stří -- br -- ných le -- ta -- del. __
  Ja -- ko ne -- zdol -- ná hráz chrá -- ní -- me rod -- nou vlast
  pro -- ti všem ná -- po -- rům ne -- přá -- tel. __
  Sta -- teč -- ní __ let -- ci jsou __ zá -- bra -- nou pro -- ti všem ú -- to -- kům, __
  ví -- těz -- ný hr -- di -- na ze ze -- mě Sta -- li -- na
  le -- tí vždy s~ná -- mi bok po bo -- ku. __ Lé -- tá
  ku. __
}

textB = \lyricmode {
  \skip 8 \skip 16
  me až ke hvěz -- dám, nad hře -- be -- ny skal,
  nej -- lep -- ší náš bra -- tr nám ces -- tu u -- ká -- zal.
  Po -- šle -- me mu za le -- tu po -- zdrav bo -- jo -- vý,
  le -- tec ze -- mě So -- vě -- tů stej -- ně od -- po -- ví.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 2 {
    f2 | c2:7 | f2 |
    f2 | a2:m | d4:m g4:7 | c2 |
    c4 c4:7 | c2:7 | c2:7 | f2 |
    f2 | d2:m | g2:7 | g2:7 |
    c2:7 | c2:7 | c2:7 | f2 |
    f2 | c2:7 | c2:7 | f2 |
    f2 | a2:7 | bes2 | a2:7 |
    g2:7 | c2 | d4:m g4:7 | c2 |
    c2 | c2:7 | c2:7 | f2 |
    f2 | c2:7 | c2:7 | f2 |
    f2 | f2 | f2:7 | bes2:m |
    f2 | bes4 c4:7 | c2:7 |
  }
  \alternative {
    { f2 | f2 | }
    { f2 | f2 | }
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
          \new Lyrics \lyricsto "one" \textB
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
