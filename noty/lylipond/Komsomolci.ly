\version "2.24.0"
\header {
        title = "Komsomolci"
        composer = "Arkadij Ostrovskij"
        poet = "Lev Ošanin, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 44–45.
% Sloku zpívá sólo, refrén sbor (v tisku dvojhlasně); přepsán jen horní hlas.
% 1. volta, 2. takt: v tisku h'2 bez tečky (jen 3 doby), doplněno na h'2. jako v taktu 8.

melody = \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Rychlý pochod" 4=126
        \autoBeamOff
  d4\mp^"Sólo" g8. a16 b4 g8. b16 | d4 a2 b4 |
  g4 g8. a16 g4 fis8 e8 | a2. b4 |
  c4 e,8. e16 c'4 b8. a16 | d,2 b'4 g4 |
  fis4 a8. g16 fis4 e8. fis16 | b2. b8.^"Sbor" a16 |
  \repeat volta 2 {
    c4\f^"Refrén" b2 g8 fis8 | a8. g16 g8 fis8 g4 e8. dis16 |
    fis4 e2 b8 cis8 | dis8. e16 fis8 b,8 g'4 a4 |
    g4 e'4 d4 f,4 | e4 d'4 c4 e,8. fis16 |
  }
  \alternative {
    { g8. a16 b8. c16 d4 c4 | b2. b8. a16 }
    { g8. a16 b8. c16 d4 b4 | e2. r4 \bar "|." }
  }
}

text = \lyricmode {
Vstříc vět -- ru, jas -- né -- mu slun -- ci,
vždy do prá -- ce jak do bo -- je,
hruď vy -- pja -- tou, s~nad -- še -- ním v~srd -- ci,
šik kom -- so -- mol -- ců hr -- dě jde.
Kom -- so -- mol -- ci ve všem hou -- žev -- na -- tí jsou.
Kom -- so -- mol -- ci všech -- no k~cí -- li při -- ve -- dou.
Jen smě -- le vpřed! Nás vo -- lá svět,
na -- še rod -- ná zem je sa -- mý květ!
Kom -- so --
rod -- ná zem je sa -- mý květ!
}

accompaniment = \chordmode {
  g1 | d2.:7 b4 | e2:m a:7 | d2. e4:7 |
  a2:m d:7 | g1 | a:m | b:7 |
  \repeat volta 2 {
    e1:m | b2:7 e:m | e1:m | b2:7 e:m |
    c2 g:7 | e:7 a:m |
  }
  \alternative {
    { e:m a:m | b1:7 | }
    { e2:m~ e4:m b:7 | e1:m | }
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
