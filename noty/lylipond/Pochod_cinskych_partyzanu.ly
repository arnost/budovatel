\version "2.24.0"
\header {
        title = "Pochod čínských partyzánů"
        composer = "upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 84–85. Nápěv přechází mezi hlasy (v tisku šipky
% a tečkované čáry): t. 3–10 dolní osnova (2. A., 3. B.), t. 11–15 horní (1. S. T.), t. 16–22 dolní,
% t. 23–29 horní, t. 30–31 dolní, t. 32–33 horní. Zde jen tento nápěv; doprovodné „la, la“, „hm“
% a ozvěny „jen dál“ vynechány. Předehra (2 takty) je jen nástrojová. Číslice 8 nad značkou = jen oktáva.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Marciale" 4=112
        \autoBeamOff
  R2 | r4 r8 c8\f \bar "||"
  f4. f8 | f8. f16 c8 d16 e16 | f4 f | r8 a8 f g16 a16 |
  a4 a | a8. a16 f8. a16 | c'8. a16 g4 | f2 |
  d'4->\f c'-> | g4-> a-> | c'8 a r c' | a8 g16 a16 f4 | a4 r |
  c8.\f d16 f8 f | a8. a16 c'8 c' | g8 g16 g16 d4-- | g4-- r8 c\f |
  f4.-> f8 | a4.-> a8 | c'2-> |
  f8.\f a16 c'8 c' | d'4 c' | a8. f16 \tuplet 3/2 { c'8 c' c' } | a8 r f r |
  c4-> f-> | a8. f16 \tuplet 3/2 { c'8 c' c' } | a8 r f r |
  c4->\f f-> | c4-> f-> | c'4-> f'-> | f'2-> \bar "|."
}

text = \lyricmode {
  Jen dál, ať pís -- ně svo -- bo -- dy zved -- nou
  náš lid z~ce -- lé ze -- mě v~no -- vou, ži -- vou hrad -- bu pev -- nou.
  Ne -- pří -- te -- le sra -- zí v~par -- ty -- zán -- ském bo -- ji,
  v~ú -- to -- ku jdou na -- še srd -- ce chrá -- nit zem svo -- ji.
  Jen dál, jen dál, jen dál, s~par -- ty -- zán -- skou pí -- sní
  nám všem svo -- bo -- da vstá -- vá. Jen dál,
  nám všem svo -- bo -- da vstá -- vá.
  Jen dál, jen dál, jen dál, dál!
}

accompaniment = \chordmode {
  f2:6 | f2:6 |
  f2:6 | f2:6 | f2:6 | d2:m | a2:m | f2:6 | a2:m | g2:m |
  bes4 c | g4:m d:m | a2:m | d2:m | a2:m |
  f2:6 | f2:6 | g2:m | g2:m |
  f2:6 | a2:m | c2 |
  f2 | bes4 c | d4:m a:m | d2:m | c4:1.8 f:1.8 | d4:m a:m | d2:m |
  c4:1.8 f:1.8 | c4:1.8 f:1.8 | c4:1.8 bes | f2 |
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
