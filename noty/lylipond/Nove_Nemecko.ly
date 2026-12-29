\version "2.24.0"
\header {
        title = "Nové Německo"
        composer = "André Asriel"
        poet = "Kurt Barthel (KuBa), česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 238. Repetice celé písně pro 2. a 3. sloku.
% V tisku má 4. takt jen tři doby (půlová h' bez tečky a čtvrťová a'); zde doplněna tečka (b2.),
% jako v obdobném 8. taktu.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \repeat volta 3 {
    r2 r4 a4 | a4 f e g8[( bes]) | a4.( f8) d4 e |
    f4 d f g8[( a]) | bes2. a4 | g4 a8[( bes]) c'4 bes |
    a4( g) f e8[( d]) | e4. c8 f4 d | g2. a8[( g]) |
    f4^\markup { \italic "Refrén" } c f a | a4. g8 g4 a | bes4 g c'8[( d']) c'[( bes]) |
    bes4( a) r f | bes4 bes c' c' | d'4 g a bes |
    a4. f8 bes4. g8 | c'2. f4 | bes4 bes c' c' |
    d'4 g a bes | c'4 f bes g8[( a]) | f2~ f8 r r4 |
  }
}

text = \lyricmode {
  \set stanza = "1."
  Již kr -- ve te -- klo pří -- liš
  od dob, kdy Mün -- zer žil,
  nám však je ži -- vot mi -- lý,
  náš klas už vy -- ra -- šil.
  Jak ně -- žná ru -- ka mat -- či -- na
  ji o -- pat -- ro -- vat chcem,
  ať krá -- sná na -- še ot -- či -- na
  dá ště -- stí Něm -- cům všem,
  ať krá -- sná na -- še ot -- či -- na
  dá ště -- stí Něm -- cům všem. __
}

accompaniment = \chordmode {
  \repeat volta 3 {
    s1 | d2.:m a4:7 | d2.:m a4:7 |
    d1:m | g1:m | c1 |
    f4 a d:m d:7 | c2 g:7 | c1 |
    f1 | c2. d4:7 | c1 |
    f1 | bes2. f4:7 | bes1 |
    f2 c:7 | f1 | bes2. f4:7 |
    bes1 | f2 c:7 | f1 |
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
