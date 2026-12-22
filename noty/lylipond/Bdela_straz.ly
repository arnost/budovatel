\version "2.24.0"
\header {
        title = "Bdělá stráž"
        composer = "Václav Dobiáš"
        poet = "František Halas"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 42–43. Jen melodie: ve sloce sólo (sbor pod ním
% drží akordy na „a“), v refrénu horní hlas sboru. Závěrečný refrén s „ej!“ po poslední sloce.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=112
        \autoBeamOff
  \repeat volta 3 {
    e4^"Sólo" r8 fis8 g4 e | a4 b c' a |
    b4 fis b8 a g fis | e2 r |
    e4 fis g e | a4 b c' a |
    d'4 r8 a8 d' c' b a | g2 r |
    e'4^"Všichni" e' e' e' | d'4 d'2 b4 | e'4 e' e' e' |
    d'4 d'2 b4 | c'8 r16 b16 a8 b c' r r4 |
    b8-> r16 a16 g8 a b r r4 | a4 r8 g8 fis4 a | e4 r r2 |
  }
  e'4 e' e' e' | d'4 d'2 b4 | e'4 e' e' e' |
  d'4 d'2 b4 | c'8 r16 b16 a8 b c' r e'4-> |
  b8 r16 a16 g8 a b r e'4-> | a4 r8 g8 fis4 a | e4 r r2 \bar "|."
}

refren = \lyricmode {
Če -- ši, brat -- ři Slo -- vá -- ci, Mo -- ra -- vá -- ci,
Sle -- zá -- ci, hes -- lem na -- ším buď:
}

text = \lyricmode {
\set stanza = "1."
Kdo si na nás chu -- tě dě -- lá, to -- ho pal -- ba při -- ví -- tá,
re -- pu -- bli -- ky stráž jsme bdě -- lá a ta mu to spo -- čí -- tá.
\refren
Bij, až ztra -- tí chuť! bij, až ztra -- tí chuť!
Če -- ši, brat -- ři Slo -- vá -- ci, Mo -- ra -- vá -- ci,
Sle -- zá -- ci, he -- slem na -- ším buď! ej! bij, až ztra -- tí chuť! ej! bij, až ztra -- tí chuť!
}

textB = \lyricmode {
\set stanza = "2."
Kdo si na nás zu -- by brou -- sí, to -- mu lid je zvy -- rá -- ží,
pro vý -- prask ať ho -- nem jdou si, če -- ský lev je na strá -- ži.
}

textC = \lyricmode {
\set stanza = "3."
Kdo si s~ná -- mi ně -- co spis -- ká, ať si nás pak ne -- žá -- dá,
na -- třem mu to pěk -- ně zbliz -- ka, my a Ru -- dá ar -- má -- da.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    e1:m | a1:m | b1:7 | e1:m | e1:m | a1:m | d1 | g1 |
    e1:m | g1 | c1 | g1 | a1:m | e1:m | a2:m b4:7 a | e1:m |
  }
  e1:m | g1 | c1 | b1:m | a1:m | e1:m | a2:m b4:7 a | e1:m |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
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
