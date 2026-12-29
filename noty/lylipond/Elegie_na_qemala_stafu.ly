\version "2.24.0"
\header {
        title = "Elegie na Qemala Stafu"
        subtitle = "albánská partyzánská"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 418. Autor neznámý.
% 1. volta má v tisku jen tři doby (d2 r4), zde skrytou změnou taktu.

melody =  \relative c' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Ne příliš pomalu" 4=76
        \autoBeamOff
  \partial 4 g'8. a16 |
  bes4 bes8. bes16 c4 bes8. a16 | g2 d2 |
  c'4 es d c | d8[( c] bes2) r4 |
  \repeat volta 2 {
    d4-> c-> d8 c bes bes | a8 g a4 d,4\fermata bes' |
    a4 g f8[( es]) g4 |
  }
  \alternative {
    { \once \omit Staff.TimeSignature \time 3/4 d2 r4 \once \omit Staff.TimeSignature \time 4/4 }
    { d2( d'8) r \bar "|." }
  }
}

text = \lyricmode {
Ru -- kou žold -- né -- řů fa -- šis -- mu sko -- nal
sou -- druh náš Qe -- mal,
kte -- rý ži -- vot li -- du o -- bě -- to -- val,
do kon -- ce v~bo -- ji stál.
tvou.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  g2:m c4:m d4:7 | g1:m |
  c2:m d2:7 | g1:m |
  \repeat volta 2 {
    bes4 f d4:7 g4:m | d2.:7 g4:m |
    d4:m g4:m d4:m a4:7 |
  }
  \alternative {
    { d2.:m | }
    { d2.:m }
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
