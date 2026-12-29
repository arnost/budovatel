\version "2.24.0"
\header {
        title = "Šli na smrt"
        composer = "Paraškev Chadžijev"
        poet = "B. Rajnov"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 130–131. Sloka je v tisku zapsána dvojhlasně
% v unisonu, refrén („Sbor“) pro smíšený sbor; zde jen horní hlas. Malá písmena značek = moll (b = b moll).

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \minor \tempo "Energicky" 4=100
        \autoBeamOff \set melismaBusyProperties = #'()
  \partial 8 c8 |
  \tuplet 3/2 { as8[ g f] } \tuplet 3/2 { bes8[ as g] } | \tuplet 3/2 { c'8[ bes as] } \tuplet 3/2 { des'8[ c' bes] } |
  \tuplet 3/2 { as8[ g f] } \tuplet 3/2 { g8[ f e] } | f4. c8 |
  \tuplet 3/2 { as8[ g f] } \tuplet 3/2 { bes8[ as g] } | \tuplet 3/2 { c'8[ bes as] } \tuplet 3/2 { des'8[ c' bes] } |
  \tuplet 3/2 { as8[ g f] } \tuplet 3/2 { g8[ f e] } | f4. f8^"Sbor" |
  \repeat volta 2 {
    f'4 \tuplet 3/2 { des'4 bes8 } | f'4 \tuplet 3/2 { c'4 as8 } |
    \tuplet 3/2 { c'8[ bes as] } \tuplet 3/2 { g8[ as g] } |
  }
  \alternative {
    { f4. f8 }
    { f4. \bar "|." }
  }
}

text = \lyricmode {
  Tak na smrt šli sou -- dru -- zi, star -- ci a ji -- no -- ši
  z~ho -- ří -- cích ves -- nic i z~cel.
  A ši -- be -- nic pa -- dal stín, o -- heň vše pu -- sto -- šil,
  ku -- lo -- met ště -- kal a hřměl.
  Ej, sou -- dru -- zi, sou -- dru -- zi,
  z~ho -- ří -- cích ves -- nic i z~cel! Ej, cel!
}

accompaniment = \chordmode {
  \partial 8 s8 |
  f4:m c:7 | f:m bes:m | f:m c:7 | f2:m |
  f4:m c:7 | f:m bes:m | f:m c:7 | f2:m |
  \repeat volta 2 {
    bes2:m | f:m | f4:m c:7 |
  }
  \alternative {
    { f2:m }
    { f4.:m }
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
