\version "2.24.0"
\header {
        title = "Armáda lidu"
        composer = "Béla Tardos"
        poet = "Zseni Várnai, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 376–377.
% Od repetice (s. 377) v tisku vícehlasně, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key es \major \tempo "Rozhodně" 4=108
        \autoBeamOff
  \partial 4 c8 d |
  es4 d8. es16 | c8 r es f | g4 bes8. aes16 |
  g8 r g g | c'4 bes8 g | f4 f8 g | es2 |
  c8 r c d | es4 d8. es16 | c8 r es8. f16 | g4 bes8 aes |
  g8 r g g | c'4 bes8 g | f4 f8 g | c'2 |
  c'4 r8 c' | bes4 aes8. g16 | f4 es8. f16 | g2 |
  g4 r8 g | aes4 g8 f | es4 c8 es | g2 | d4 r8 g |
  \repeat volta 2 {
    es'4 d'8 c' | d'4 c'8 bes | c'2 | g8 r r g |
    bes4 aes8 g | f4 g8 g | c'2 |
  }
  \alternative {
    { c'8 r r g | }
    { c'8 r c d | f4 g8 bes | c'2 | c'2 \bar "|." }
  }
}

text = \lyricmode {
  Vo -- ják há -- jí svůj lid, za něj pů -- jde se bít,
  pod kro -- kem du -- ní zem ne -- u -- stá -- le.
  Sil -- ná ar -- má -- da jsme, v~bo -- ji zví -- tě -- zí -- me,
  na -- še he -- slo je vý -- še a dá -- le.
  Lid bu -- du -- je zem bez u -- stá -- ní
  a vo -- ják ji be -- dli -- vě chrá -- ní.
  Kdo ve -- tře se do na -- šich kon -- čin,
  ten za krá -- tko ne -- sla -- vně skon --
  čí. Kdo
  čí, tak vši -- chni pří -- sa -- há -- me.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  c2:m | c2:m | c4:m bes4:7 |
  es2 | aes4 es4 | bes2 | es2 |
  aes2 | c2:m | c2:m | c4:m bes4:7 |
  es2 | aes4 es4 | bes4 bes8 g8:7 | c2:m |
  c2:m | es2 | bes2:7 | es2 |
  c2:m | f2:m | c2:m | g2:7 | g2:7 |
  \repeat volta 2 {
    c2:m | bes2 | f2:m | c2:m |
    es2 | bes4 g4:7 | c2:m |
  }
  \alternative {
    { c4.:m g8 | }
    { c2:m | f2:m | c2 | c2 | }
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
