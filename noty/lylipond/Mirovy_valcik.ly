\version "2.24.0"
\header {
        title = "Mírový valčík"
        composer = "Tichon Chrennikov"
        poet = "T. Jaščin, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 38–39. Tisk je čtyřhlasá sazba
% pro klavír; přepsán jen horní (melodický) hlas. V posledním taktu je v závorce
% nad melodií e'' (nápěv o oktávu výš).

melody = \relative c'' {
        \clef treble
        \time 3/4 \key g \major \tempo "Radostným valčíkovým tempem" 4=152
        \autoBeamOff
  b2 e4 | c b a | b2 a4 | e2. |
  d'2 g,4 | e' d c | d2 c4 | b2. |
  \repeat volta 2 {
    d2 g,4 | e' d c | e2 d4 | a2. |
    fis2 c'4 | b e, c' | b2 a4 | e2. |
  }
  d'4^"Refrén" d r | e e r | d d c | b2. |
  d4 d r | e e r | d d c | b2. |
  \repeat volta 2 {
    e,2. | b' | e4 e e | e2 c4 |
    b4 e, c' | b2 a4 | e2.~ | e2. |
  }
  \bar "|."
}

text = \lyricmode {
Ob -- zor na -- šich niv ne -- zná pout,
zvuč -- ně na -- šich řek zpí -- vá proud.
Oj, ty Ku -- ba -- ni ú -- rod -- ná,
prá -- ce kol -- cho -- zů svo -- bod -- ná!
Zá -- ří svě -- tu dál pla -- men náš,
kaž -- dým ro -- kem věr -- něj -- ší stráž.
Prav -- du na -- ši zná svět,
jen o -- na jej ve -- de vpřed!
}

accompaniment = \chordmode {
  e2.:m | a:m | b:7 | e:m |
  g | c | d:7 | d:7 |
  \repeat volta 2 {
    d2.:7 | c | e:7 | a:m |
    a:m | e2:m a4:m | e2:m b4:7 | e2.:m |
  }
  g2. | c | d:7 | d:7 |
  d:7 | c | d:7 | b:7 |
  \repeat volta 2 {
    e:m | e:m | a:m | a:m |
    e2:m a4:m | e2:m b4:7 | e2.:m | e:m |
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
