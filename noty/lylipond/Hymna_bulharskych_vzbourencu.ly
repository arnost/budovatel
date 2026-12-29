\version "2.24.0"
\header {
        title = "Hymna bulharských vzbouřenců"
        composer = "Ljubomir Pipkov"
        poet = "K. Kjuljakov"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 124–125, smíšený sbor; zde jen soprán.
% Značky akordů v tisku u této písně nejsou.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pevně" 4=104
        \autoBeamOff
  c4 c8. d16 e4. f8 | e8[ d] c[ b] a4 g |
  c4 c8. d16 e4. d8 | e4 f d8. d16 d8 e |
  f4. f8 e4 d | g4 e r8 c c d |
  e4. e8 d4 c | d2 r8.^"Refrén" g,16 g8 g |
  c4. c8 d8. e16 f8. d16 | e4 d r g, |
  c4. c8 d8. e16 f8 d | e2 r8. a,16 a8 a |
  \repeat volta 2 {
    a'4. a8 e8. f16 g8 a | g4 f r8 d e f | e4. e8 d4. d8 |
  }
  \alternative {
    { c2 r8. a16 a8 a }
    { c2. r4 \bar "|." }
  }
}

text = \lyricmode {
  To ne -- hu -- čí snad bou -- ře v~le -- sích,
  ne -- hu -- čí v~ho -- rách vo -- do -- pád,
  to bul -- har -- ský lid sí -- ly sbí -- rá,
  v~roz -- hod -- ný boj se chce již dát.
  Jen vpřed a dál, ať kaž -- dý puš -- ku tří -- má,
  jen vzhů -- ru, kdo má vlast svou rád.
  Na ces -- tu ať nám svo -- bo -- da již sví -- tí,
  až bu -- dem ne -- pří -- te -- le hnát.
  Na ces -- tu hnát.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
