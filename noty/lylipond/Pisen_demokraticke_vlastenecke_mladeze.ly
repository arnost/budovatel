\version "2.24.0"
\header {
        title = "Píseň demokratické vlastenecké mládeže"
        composer = "Kim Sun-Nam"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 108. Tisk je klavírní úprava; zde jen horní
% (melodický) hlas. Autora korejského textu ani českého překladu tisk neuvádí.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key a \major \tempo "Pochodem" 4=116
          a2 e4 e | fis8 e16( fis) gis8 fis cis2 | e4. fis8 a4 b8( cis) | e,2. r4 |
          a2 e4 fis8( cis) | e4 a8( b) cis2 | cis4 b8( cis) b4 a8( e) | a2. r4 |
          e'2 e4 e8( cis) | e4 e8( cis) e2 | cis4. cis8 b a b cis | e2. r4 |
          a,2 e4 fis8( cis) | e4 a8( b) cis2 | cis4 b8( cis) b4 a8( e) | a2. r4 \bar "|."
}

text = \lyricmode {
Mlá -- de -- ži, ce -- lý ži -- vot náš
stá -- le tře -- ba bdít,
být vla -- sti bdě -- lá stráž,
jí vždy věr -- ni být.
Mlá -- de -- ži, pev -- ně stůj,
brá -- nit vol -- nost li -- du spěj,
své vla -- sti ži -- vot svůj,
je -- li tře -- ba, dej!
}

accompaniment = \chordmode {
          a1 | fis1:m | e2 fis4:m b:m | e1 |
          a1 | a1 | fis4:m b:m e2 | a1 |
          a1 | cis1:m | fis2:m b4:m e | a1 |
          a2 cis4:m fis:m | e4 fis:m cis2:m | d2 e | a1:sus2 |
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
