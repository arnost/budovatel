\version "2.24.0"
\header {
        title = "Zpěv vítězství"
        composer = "András Mihály"
        poet = "István Raics, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 356–357.
% Refrén je v tisku místy dvojhlasý (tercie, sexty), zde jen horní hlas.
% V 3. a 6. taktu jsou malé noty s tečkovaným rytmem (as'8 g'4., resp. as'8 as'4. as'8 b'4.)
% pro jiné sloky; zapsány jsou hlavní (velké) noty.

melody = \fixed c' {
        \clef treble
        \time 2/2 \key f \minor \tempo "Pevně" 2=56
        \autoBeamOff
        \repeat volta 3 {
          \key f \minor
          f4. es8 f4 g | as2 f | as4 g es f | c2 c |
          f4 es f g | as4 g as bes | c'4 bes c' r8 es' | c'2 c' \bar "||"
          \key f \major
          c'8^\markup { \italic "Refrén" } c'4. f4 g | a4 a8[( g]) a4 f | f8 f d'4. c'8 bes8. a16 | g2 d |
          g4. d8 g4 a | bes4 bes8[( a]) bes4 g | g8 g d'4. d'8 c'8. bes16 | c'2 a |
          d'4. d'8 a4 d' | c'8 bes4. a4 bes | c'4 f c' d' | es'4 d'8[( c']) d'4 bes |
          d'2 bes | f'4 e'8[( d']) c'4 a | d'4. c'8 bes c'4. |
        }
        \alternative {
          \volta 1,2 { bes8 a4. g2 | f4 r r2 | }
          \volta 3 { bes8 a4. c'2 | f'1~ | f'8 r r4 r2 \bar "|." }
        }
}

text = \lyricmode {
  Bur -- si -- á -- ni zbro -- jí, o měš -- ce se bo -- jí,
  z~tro -- sek ro -- ste no -- vý ži -- vot. Ku -- pře -- du! A k~bo -- ji!
  Pro -- bou -- zí se lid všech kon -- čin, k~po -- sled -- ní své bit -- vě vstá -- vá.
  Ví -- těz -- ně se všech -- no skon -- čí, na ča -- sy se po -- blýs -- ká -- vá.
  Ko -- rej -- ské -- mu vo -- já -- ko -- vi ná -- po -- moc -- nou ru -- ku dá -- me,
  v~pís -- ni Sta -- li -- no -- vi vrou -- cí po -- zdrav po -- sí -- lá -- me.
  po -- sí -- lá -- me. __
}

accompaniment = \chordmode {
  \repeat volta 3 {
    f1:m | f1:m | bes2.:m g4:7 | c2 c2:7 |
    f1:m | c1:7 | f4:m bes4:7 f4.:m es8:7 | aes2 c2:7 |
    f2. c4:7 | f1 | bes2 bes8 d4.:7 | g1:m |
    g2.:m d4:7 | g1:m | c1:7 | f1 |
    d1 | g1:m | f2. bes4 | c4:m f4 bes2 |
    d2:m bes2 | bes4 c4 f2 | d2 g8:m d4. |
  }
  \alternative {
    \volta 1,2 { g8:m g4. c2 | f1 | }
    \volta 3 { g8:m d4.:m c2:7 | f1 | f1 | }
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
