\version "2.24.0"
\header {
        title = "Traktoristka"
        composer = "Karel Reiner"
        poet = "Michal Sedloň"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 164–165. Sloka je v tisku
% tříhlasá (Solo muži, Solo ženy), zde jen horní (melodický) hlas. V refrénu
% (Solo) zpívá nejvyšší hlas vokalízu „á“ a „la“, nápěv s textem nese prostřední
% hlas, ten je zde; ozvěnu „bez druhých“ spodního hlasu v 7.–8. taktu refrénu
% zápis vynechává. V 8. taktu je vedle čtvrťové noty f1 ještě půlová hlavička
% druhého hlasu.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Vesele" 4 = 120
        \autoBeamOff
\repeat volta 2 {
  f8^\markup { \small "Solo muži" } a f a | f8 d c4 | d8 d e e | f4 c'-> |
  f8 a f a | f8 d c4 | d8 d e e | f4 r |
  e4^\markup { \small "Solo ženy" } a | b8 e4 e8 | c'8 b a gis | a4 e |
  d8-> b4-> g8-> | d'4-> b-> | a8^\markup { \italic "marc." } c' b a | g8 r g4^\markup { \small "Solo" } \bar "||"
  \key g \major
  \mark \markup \small "Refrén"
  d'4. c'8 | b4 a | b4 g | d4 d | d'4 c' | b4 a | b2~ | b8 r d4 |
  d'4. c'8 | b4 a | b4 g | d4 d | d'4 c' | b4 a | g2~ | g8 r r4 |
}
}

text = \lyricmode {
Je -- de chla -- pec na po -- le,
dva ko -- níč -- ky má, hej,
pyš -- ně hle -- dí kol -- ko -- lem
ces -- tou přes hu -- mna.
Ná -- hle zje -- ví se trak -- tor od ves -- ni -- ce,
při -- jíž -- dí na něm švar -- ná dív -- či -- ce.
Je lou -- da, kdo se lo -- po -- tí jen sám
a bez dru -- hých,
když mo -- to -- ry už ra -- cho -- tí na ces -- tách, na po -- lích.
}

accompaniment = \chordmode {
\repeat volta 2 {
  f2 | bes4 f | bes4 c:7 | f4 c |
  f2 | bes4 f | bes4 c | f2 |
  a2:m | e2 | a4:m e | a2:m |
  g2 | g2 | d2 | g2 |
  d2 | d2 | g2 | g2 | d2:7 | d2:7 | g2 | g2 |
  d2 | d2 | g2 | g2 | d2:7 | d2:7 | g2 | c2:7 |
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
