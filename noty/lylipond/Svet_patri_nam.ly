\version "2.24.0"
\header {
        title = "Svět patří nám"
        composer = "Jaroslav Ježek"
        poet = "Jiří Voskovec a Jan Werich"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 8–9.

melody = \relative c' {
        \clef treble
        \time 4/4 \key c \minor \tempo "Pochodem" 4=116
        \autoBeamOff
  c4 es8 g c4 g | as8 g f bes g4 r |
  f8 es d g es4 c | d8 c b c d4 r |
  c4 es8 g c4 g | as8 g f bes g4 r |
  f8 es d g es4 c | d8 d e fis g4 r \bar "||"
  \key c \major
  g4 e8 c a'4. g8 | f8 f a c e4 d |
  c4 bes8 as g4. g8 | a8 g e c d4 r |
  g4 e8 c a'4. g8 | f8 f a c e r d4 |
  c4 bes8 as g a b c | c4 d c r |
  b4 g8 e a g fis4 | g8 e b' g e4 r |
  d'4 b8 g c b4 a8 | b8 g a d d r \tuplet 3/2 { g,8 g g } |
  g4 e8 c a'4. g8 | f8 f a c e4 d |
  c4 bes8 as g a b c | c4 d c r \bar "|."
}

text = \lyricmode {
Prav -- da je s~ná -- mi, to si po -- čká -- te,
ni -- kdy se ne -- bu -- dem ka -- zi -- mí -- rů bát.
Prav -- da je s~ná -- mi, však se do -- čká -- te,
že se na ko -- nec my bu -- dem nej -- líp smát.
Svět pa -- tří nám, pro všech -- ny do -- sti mí -- sta,
jen za to vzít a pli -- vnout do dla -- ní.
Svět pa -- tří nám a kdo je op -- ti -- mi -- sta,
bez ře -- či pů -- jde s~ná -- mi, bez pta -- ní.
Svůj ži -- vot u -- trá -- cí, kdo se bo -- jí snad,
jít s~ná -- mi za prá -- ci, za mír bo -- jo -- vat, pro -- to -- že
svět pa -- tří nám, pro všech -- ny do -- sti mí -- sta,
jen za to vzít a pli -- vnout do dla -- ní!
}

accompaniment = \chordmode {
  c1:m | f4:m bes:7 es2 |
  f4:m g:7 c2:m | d2:7 g:7 |
  c1:m | f4:m bes es2:7 |
  f4:m g:7 c2:m | d2:7 g:7 |
  c4 c:7 a2 | d2:m g:7 |
  c4 as:7 c2 | c4 d:7 g2:7 |
  c4 c:7 a2:7 | d2:m g:7 |
  c4 as c2 | d4:7 g:7 c2 |
  e2:m b:7 | e1:m |
  g4 e:m a4.:m d8:7 | g4 d:7 g2:7 |
  c4 c:7 a2:7 | d2:m g:7 |
  a4:m as:7 c2 | d4:7 g:7 c2 |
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
