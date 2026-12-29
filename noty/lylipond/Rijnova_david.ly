\version "2.24.0"
\header {
        title = "Říjnová"
        composer = "Gyula Dávid"
        poet = "Sándor Tóth, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 357.
% Od 5. taktu je tisk dvojhlasý až trojhlasý (akordy), zde jen horní hlas.
% Ve 13. taktu má spodní hlas pod půlovou notou c''/e'' pohyb c''8 h'8 a'4.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Vážným pochodem" 4=100
        \autoBeamOff
        g2 f4 g | c'4 a g8 f4. | e4 d e a8 g | e2 e4 r |
        g2 f4 g | c'4 a g8 f4. | e4 d g f8 e | c2 c4 r |
        \repeat volta 2 {
          d2^\markup { \italic "Refrén" } e | f8. g16 f8. e16 d4 e | f2 g |
          a8. b16 c'8. b16 c'4 d' | e'4 e'2 c'4 | d'4 c' b8 a4. |
          g4 d f e8[( d]) | c2 c4 r |
        }
}

text = \lyricmode {
  Svě -- tem se pís -- ně ne -- sou, ru -- dé hvěz -- dy nám zá -- ří.
  Zpí -- vej -- me, ať se tře -- sou la -- ční ban -- ké -- ři, žhá -- ři.
  Bij se za slu -- ne -- čný řád, zem zkvé -- tá
  ja -- ko~z ja -- ra sad. Hej! Čer -- ván -- ky
  Říj -- na sví -- tí všem li -- dem do všech stran.
}

accompaniment = \chordmode {
  c1 | f1 | c4 g4 c4 a4:m | e1:7 |
  c1 | f1 | c4 g2.:7 | c1 |
  \repeat volta 2 {
    g2 c2 | g2. c4 | g2:7 c2 |
    f2. g4 | c1 | f1 |
    g1:7 | c1 |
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
