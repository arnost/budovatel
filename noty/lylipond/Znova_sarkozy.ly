\version "2.24.0"
\header {
        title = "Žňová"
        composer = "István Sárközy"
        poet = "Dezső Mészöly, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 370–371.
% Refrén v tisku dvojhlasně, zde jen horní (melodický) hlas.
% Tisk: na konci refrénu repetice zpět na začátek, takt „už nás“ označen ⊕, na konci CODA –
% zde zapsáno jako repetice s 1. voltou (⊕, návrat k další sloce) a 2. voltou (CODA).

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Vesele" 4=100
        \autoBeamOff
  \repeat volta 3 {
    d8. e16 fis8 g | a4 a8 r | a4 a8 r | c'8. b16 a8 b |
    g4 d8 r | g4 g8 r | c'8. b16 a8 b | g4 d |
    g4 a8 r | b8. a16 g8 fis | e4 a | d4 d8 r \bar "||"
    b4^\markup { \italic "Refrén" } c' | d'8 b4 g8 | b4 c' | d'8 b4 g8 |
    e'4 d' | c'4 b | b8[( a]) a[( gis]) | a4 r |
    a4 b | c'8 a4 d'8 | b4 a | g8 fis4 e8 |
  }
  \alternative {
    { \mark \markup { \musicglyph "scripts.coda" } a4 c' | b4 a | g2 | }
    { \mark \markup { \bold "CODA" } a4 c' | b4 a | e'2 | d'2 | g'2\fermata \bar "|." }
  }
}

text = \lyricmode {
  Zpí -- vá ko -- hout za jit -- řen -- ky,
  ví -- tr če -- še lá -- ny pšen -- ky.
  Od -- bí -- rej mi s~ko -- sy mi -- lá,
  já se ta -- ky cho -- pím dí -- la.
  Kla -- sy klo -- ní se, zr -- ní dro -- lí se,
  žen -- ci táh -- nou do po -- lí.
  Do -- šlo na smíš -- ky, sta -- ré roz -- míš -- ky
  už nás ne -- bo -- lí.
  už nás dáv -- no ne -- bo -- lí.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    d4 a:m | d4 a:m | d4 a:m | d4 a:m |
    g4 d:7 | g2 | a4:m d:7 | g4 d:7 |
    g4 a:m | b2:7 | e4:m a:7 | d2 |
    g2 | g2 | g2 | g2 |
    c4 g:7 | a4:m e:7 | a4:m e:7 | a2:m |
    d2:7 | d2:7 | g4 b:7 | e8:m b4:7 e8:m |
  }
  \alternative {
    { d4 a:m | d2:7 | g2 | }
    { d4 a:m | d2:7 | c2 | d2:7 | g2 | }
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
