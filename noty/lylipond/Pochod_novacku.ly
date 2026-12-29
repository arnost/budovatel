\version "2.24.0"
\header {
        title = "Pochod nováčků"
        composer = "Endre Székely"
        poet = "István Raics, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 382–383.
% Druhé „Dobrou zbraní…“ (od „Hej!“) v tisku místy dvojhlasně, zde jen horní hlas.
% Volty jsou v tisku označeny „1. 3.“ a „4.“ (zřejmě 1.–3. a 4. sloka).
% Pod slovem „honvédem“ je v tisku drobněji alternativa „vojákem“.

melody = \fixed c' {
        \clef treble
        \time 4/4 \tempo "Radostně, svižně" 4=126
        \autoBeamOff
  \repeat volta 4 {
    d4 f e8 d4. | a4 b c'8 b4. |
    a8 g4. a4. f8 | e8 d4. d4 r4 | d8 f4. e4 d |
    a8 b4. c'8 d'4. | e'4. d'8 e'4 c' | b8 a4. a4 r4 |
    d'8 e'4. d'8 c'4. | d'8 a4. a8 g4. | c'4 d' a2 |
    f'8 f'4. e'4 d' | c'8 c'4. b4 a | g4 g a a |
    b4 a g g | d'8 e'4. d'8 c'4. | d'8 a4. a4 g |
    c'4 d' a2 | d'8 a4. a4 g | a8 d4. d4 c |
    f4 g a f |
  }
  \alternative {
    { e8 d4. d4 r4 | }
    { a8 d'4. d'2 \bar "|." }
  }
}

text = \lyricmode {
  S~hr -- dým štěs -- tím, s~hr -- dým ště -- stím
  po -- hleď, má -- mo na syn -- ka.
  Vo -- já -- ku -- je, vo -- já -- ku -- je,
  ty jsi je -- ho ma -- min -- ka.
  Do -- brou zbra -- ní o -- chrá -- ní -- me rod -- nou zem,
  šťast -- ný den byl, šťast -- ný den byl,
  když jsem se stal hon -- vé -- dem. Hej!
  Do -- brou zbra -- ní o -- chrá -- ní -- me rod -- nou zem,
  šťast -- ný den byl, šťast -- ný den byl,
  když jsem se stal hon -- vé -- dem
  stře -- ží mír.
}

accompaniment = \chordmode {
  \repeat volta 4 {
    d1:m | f1 |
    bes4. a4.:7 a4:7 | d1:m | d1:m |
    a1:m | e1:7 | a1:m |
    c1:7 | f2 g2:m | c2 f2 |
    d1:m | a1:m | g1:7 |
    d2:7 g2 | c1:7 | f2 g2:m |
    c2:7 f2 | d2.:m g4:m | d2:m c2:7 |
    f2 a2:7 |
  }
  \alternative {
    { d1:m | }
    { d1:m | }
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
