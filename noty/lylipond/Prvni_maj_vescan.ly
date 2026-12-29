\version "2.24.0"
\header {
        title = "První máj"
        composer = "M. Vescan"
        poet = "T. Brudiu, česky L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 297–299. V tisku dvojhlas, zde jen horní (melodický) hlas.

melody = \relative c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochod" 4=116
        \partial 8*3
  e8\p e f |
  g4 g f8. e16 d8. c16 | e4 c r8 e\mf e f |
  g4 g a8. g16 f8. a16 | g4 e r8 g g a |
  b4 b a8.\cresc fis16 g8. a16 | b4 b r8 a a b |
  c4 c c8 a b c | d4 d r4 \bar "||" g,8\f^"Refrén" g |
  e'4 e8. e16 e8 d c b | c4 g r4 g8 g |
  e'4 e f8 e d cis | d4 a r8 d\mf d c |
  b4 g a8 b c d | e4 c r8 e e e |
  d4 a a8 b c a | d4 d r4 g,8\f g |
  e'4 e e8 d c b | c4 g r4 g8 g |
  e'4 e f8 e d cis | d4 a r8 d d c |
  b4 g a8 b c d | c2. d8. e16 |
  f2. c8. d16 | e2 r8 d d c |
  b4 g a8 b c d | c2.\ff f8. e16 |
  \once \omit Score.MetronomeMark \tempo 4=96
  d2^\markup { \italic "rit." } a4 b | c2 r8 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Pra -- po -- ry ru -- dé v~mla -- dém vě -- tru vla -- jí,
děl -- nic -- ká pí -- seň do -- li -- na -- mi le -- tí.
Když slav -- ně sla -- ví -- me tě, prv -- ní má -- ji,
dří -- věj -- ších má -- jů kte -- rak ne -- vzpo -- mně -- ti.
By -- la dlou -- há a těž -- ká na -- še ces -- ta,
je náš ú -- děl hod -- ný zá -- vi -- dě -- ní,
vždyť dnes -- ka ča -- sy k~lep -- ší -- mu se mě -- ní,
dý -- cha -- jí vol -- ně dě -- di -- ny a měs -- ta.
Díl -- ny hu -- čí, z~ko -- mí -- nů to dý -- má,
ros -- tou hu -- tě, ros -- tou nám i li -- dé.
Ru -- ka -- ma svý -- ma pře -- dě -- lá -- me zem,
rod -- nou zem, šťast -- nou zem.
Ru -- ka -- ma svý -- ma pře -- dě -- lá -- me zem,
rod -- nou zem, šťast -- nou zem.
}

textII = \lyricmode {
\set stanza = "2."
Stra -- na nás k~vel -- ké prav -- dě vy -- cho -- vá -- vá,
je na -- ším ští -- tem, je i na -- ší pěs -- tí.
Ji -- tra jsou u nás jas -- ná, u -- smě -- va -- vá
a pro -- stí li -- dé zro -- ze -- ni jsou k~štěs -- tí.
}

textIII = \lyricmode {
\set stanza = "3."
Má -- jo -- vým zpě -- vem za -- zní -- va -- jí lá -- ny,
trak -- to -- ry ši -- rá po -- le ob -- dě -- la -- jí.
Po -- chmur -- ným ča -- sům od -- zvo -- ni -- ly hra -- ny,
pís -- nič -- kou zdra -- ví -- me tě, prv -- ní má -- ji.
}

accompaniment = \chordmode {
  \partial 8*3 s4. |
  c2 g2:7 | c1 | c2 f4 g4:7 | c2. b4:7 |
  e2:m b2:7 | e2:m e8:m d4. | d1 | g1 |
  c2 g2:7 | c1 | c2 f4 a4:7 | d1:m |
  g1 | c1 | d1 | g1 |
  c2 g2 | c1 | c2 f2 | d1:m |
  g1 | c2. c4:7 | f2. f4:m | c1 |
  g1 | c1 | g1:7 | c2 s8
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
