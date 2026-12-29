\version "2.24.0"
\header {
        title = "To jsi ty, vlasti má"
        composer = "Aram Chačaturjan"
        poet = "Grigorij Gridov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 40–41.
% V tisku začíná opakovaná část znakem segno a 1.–2. volta jím končí (= repetice).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Slavnostně, zpěvně" 4=70
        \autoBeamOff
  \partial 4 a,8\f a,8 |
  \repeat volta 3 {
    \segnoMark 1
    fis4 d8 d8 a4 fis8 d8 | e4 e4~ e8 r8 a,8 a,8 |
    g4 g8 g8 g8[( e8]) fis8 g8 | a2~ a8 r8 d8 d8 |
    b4 b8 b8 cis'4 b8 cis'8 | b4 a4~ a8 r8 d8 e8 |
    fis4 fis8 fis8 fis4 e8 d8 | e2~ e8 r8 a,8 a,8 |
    fis4 d8 d8 a4 fis8 d8 | e4 e4~ e8 r8 a,8 a,8 |
    g4 g8 g8 g4 a8 b8 | a2~ a8 r8 d8 d8 |
    b4 b8. b16 cis'4 b8. cis'16 | b4 a4~ a8 r8 fis8 gis8 |
    a4 b8 cis'8 d'4 cis'8 b8 | cis'2~ cis'8 r8 eis8 fis8 |
    b4 b8. b16 cis'4 b8. cis'16 | b4 a4~ a8 r8 d8 e8 |
  }
  \alternative {
    { f4 f8 f8 g4 a8 a8 | d2~ d8 r8 a,8 a,8 | }
    { f4 f8 f8 g4 es8 f8 | g4 g8 g8 a2 | a4 a4 d'2\f~ | d'1\fermata \bar "|." }
  }
}

text = \lyricmode {
V~pro -- sto -- rách da -- le -- kých ji -- tra krás -- ná,
květ a lán a lu -- ka ze -- le -- ná,
ši -- ro -- ká, da -- le -- ká ra -- dost jas -- ná,
to jsi ty, vlas -- ti má lí -- bez -- ná!
To je zem, kte -- rá ú -- ro -- du dá -- vá,
zla -- ti -- stým o -- vo -- cem zbar -- ve -- ná,
to je mla -- dost a smích, my -- sl zdra -- vá,
to jsi ty, vla -- sti má lí -- bez -- ná!
To je mla -- dost a smích, my -- sl zdra -- vá,
to jsi ty, vla -- sti má lí -- bez -- ná!
To je
ty, ot -- či -- no, to jsi ty, vla -- sti má lí -- bez -- ná!
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 3 {
    d1 | a:7 | a:7 | d |
    g2 e:7 | e4:7 a2. | d2 e:7 | a1 |
    d1 | a:7 | a:7 | d |
    g2 e:7 | e4:7 a2 e4:7 | a2 e:7 | a1 |
    e1:7 | e4:7 a2. |
  }
  \alternative {
    { bes2 es4 a:7 | d1 | }
    { bes2 es | es a:7 | a:7 d | d1 | }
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
