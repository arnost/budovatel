\version "2.24.0"
\header {
        title = "Sbratření"
        subtitle = "Infratire"
        composer = "M. Vescan"
        poet = "N. Nasta, česky L. Kubišta"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 80–81. V tisku dvojhlas, zde jen horní (melodický) hlas.

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \partial 4
  c4 | f4 c8. f16 a4 f8. a16 | d4 c r bes | a4 g8. f16 g4 f8. e16 | f2 r4 c4 |
  f4 c8. f16 a4 f8. a16 | d4 c r d | e4 d8 c b4 a8 b | c2. r8 c8 |
  bes4 a8 bes g4 a8 bes | c4 c2 r8 c8 | d4 c8 d b4 c8 d | e2. r8 c8 |
  \repeat volta 2 {
    f,4 a8 c f4 e8. f16 | g4 d2 f4 |
  }
  \alternative {
    { e4 d8. c16 bes4 a8. bes16 | c2. r8 c8 | }
    { e4 d8 c g'4 f8. e16 | f2. \bar "|." }
  }
}

text = \lyricmode {
Jdou děl -- ní -- ci z_dí -- len a hu -- tí
a sou -- druž -- ská pís -- nič -- ka zní,
jdou s_rol -- ní -- ky s_ú -- smě -- vem v_tvá -- ři,
jak ví -- těz -- ná ar -- má -- da žní.
A kom -- baj -- ny je pro -- vá -- ze -- jí,
však ví -- tá je zlát -- nou -- cí lán.
Vlá le -- nin -- ský, sta -- lin -- ský pra -- por
a k_hoj -- nos -- ti nás ve -- de plán.
Vlá k_hoj -- nos -- ti nás ve -- de plán.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  f1 | bes4 f2 c4:7 | f2 c2:7 | f1 |
  f1 | bes4 f2 d4:7 | c2 g2:7 | c1 |
  c1:7 | f1 | e1:7 | a2.:m a8:m c8:7 |
  \repeat volta 2 {
    f2 d2:m | g1:m |
  }
  \alternative {
    { c1:7 | f1 | }
    { c1:7 | f2. }
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
