\version "2.24.0"
\header {
        title = "Letní cvičení"
        composer = "Béla Tardos"
        poet = "Tibor Méray, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 381.
% Refrén v tisku dvojhlasně (tercie, sexty), zde jen horní hlas.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key g \major \tempo "Veselým pochodem" 4=120
        \autoBeamOff
  \partial 4 d4 |
  g4 a b a8. b16 | g2 d4 r8 d |
  e4. e8 fis g a a | d4 r4 r4 d | g4 a b g |
  a4 g d r8 d | e4 e8 g c' c' b a | g4 r4 r2 \bar "||"
  d'4^\markup { \italic "Refrén" } d' b4. b8 | e'4. d'8 c' b a4 |
  g4 g a8 a g a | b4 r4 r4 b | c'4. c'8 b a4. |
  b4 c' d'4. d'8 | e'4 d' c'4. a8 | g8 g4.~ g4 \bar "|."
}

text = \lyricmode {
  Ať pe -- če má -- jo -- vé slun -- ce,
  ať fou -- ká ví -- tr stu -- de -- ný,
  náš vo -- ják dá se na po -- chod
  přes pou -- ště a hor -- ské hře -- be -- ny.
  Svo -- ji sí -- lu v~lé -- tě, sou -- dru -- zi,
  tu -- ží -- me na cvi -- če -- ní.
  Tak chraň -- me rod -- nou ze -- mi svou,
  ať v~srd -- ci báz -- ně ne -- ní. __
}

accompaniment = \chordmode {
  \partial 4 g4 |
  g1 | g1 |
  c4. d8:7 d2:7 | g1 | g1 |
  a2:7 d2 | c2 d2:7 | g1 |
  g1 | c2 d2:7 |
  e2:m b2:7 | e1:m | c2 d2:7 |
  g1 | c2 d2:7 | g2.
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
