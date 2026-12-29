\version "2.24.0"
\header {
        title = "Con la guerriglia"
        subtitle = "Italská partyzánská píseň"
        poet = "Český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 462.

melody =  \relative c' {
        \clef treble
        \time 6/8 \key e \major \tempo "Vivo" 4.=104
\partial 8 b8 |
e4 e8 e4 e8 | e4 fis8 e4 cis8 | e8 dis4 ~ dis4. | r4 r8 r4 b8 |
fis'4 fis8 fis4 fis8 | fis4 gis8 fis4 dis8 | fis8 e4 ~ e4. | r4 r8 r4 b8 |
\repeat volta 2 {
  gis'4 gis8 gis4 gis8 | gis4 b8 a4 gis8 | gis2. | fis2. |
}
\alternative {
  { b,2. | dis4. fis4. | dis8 e4 ~ e8 r8 b8 | }
  { b'2. | a4. gis4. | fis8 e4 ~ e8 r8 \bar "|." }
}
}

text = \lyricmode {
Tam v~klí -- nu hor se skrý -- vá tá -- bor ti -- chý.
Je stráž -- cem ži -- vo -- tů a ze -- mě na -- ší.
Už br -- zy nad I -- ta -- li -- í však za -- zní
vý -- stře -- ly zbra -- ní. Už
vý -- stře -- ly zbra -- ní.
}

accompaniment = \chordmode {
s8
e2. e2. b2.:7 b2.:7
b2.:7 b2.:7 e2. e2.
\repeat volta 2 {
  e2. cis2.:7 fis2.:m fis2.:m
}
\alternative {
  { b2.:7 b2.:7 e2. }
  { b2.:7 b2.:7 e4. e4 }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
