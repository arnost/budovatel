\version "2.24.0"
\header {
        title = "Příkaz"
        composer = "Jan Zdeněk Bartoš"
        poet = "Jan Zdeněk Bartoš"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 106–107. V tisku místy dvojhlas, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pevně" 4=108
        \autoBeamOff
  \partial 4 c4 |
  f4 f r c | d4. a,8 a,4 c | f4 f g g | a2~ a8 r a4 |
  bes4. a8 g4 d' | c'4 a r a | bes4. a8 g4 d' | c'4 a r a |
  b4 a g d' | c'4 e a g | g4 f e d | c2~ c8 r c4 |
  f4 f r c | d4. a,8 a,4 c | f4 f g g | a2~ a8 r a4 |
  bes4. a8 g4 d' | c'4 a r a | bes4. a8 g4 d' | c'4 a r a |
  bes4. a8 g4 d' | c'4 f c' bes | bes4 a g c | a2~ a8 r a4 |
  bes4. a8 g4 d' | c'4 f c' bes | bes4. a8 a4 g | f2~ f8 r r4 \bar "|."
}

text = \lyricmode {
Co So -- kol, to ú -- der -- ník, tak pří -- kaz do -- by zní; __
a s~pí -- sní vzhů -- ru le -- tí všem štvá -- čům po -- vě -- dě -- ti,
že chce -- me, a -- by na -- še dě -- ti mo -- hly lé -- pe žít! __
Co So -- kol, to ú -- der -- ník! Ten pří -- kaz kaž -- dý měj! __
A stůj za svým ú -- ko -- lem, ať ráj pro všech -- ny ko -- lem,
ať z~dí -- len na -- šich vzej -- de no -- vý lid -- ský i -- de -- ál, __
čest prá -- ci na -- ší, ať jen spě -- je stá -- le výš a dál! __
}

accompaniment = \chordmode {
  \partial 4 s4
  f1 d:m f2 c f1
  c1:7 f c:7 f
  g1:7 c2 a:m d:m g:7 c1
  f1 d:m f2 c f1
  c1:7 f c:7 f2. f4:7
  bes1 d2:m g:m bes c:7 f2. f4:7
  bes1 f2 g:m bes c:7 f1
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
