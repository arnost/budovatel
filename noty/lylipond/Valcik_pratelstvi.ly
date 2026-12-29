\version "2.24.0"
\header {
        title = "Valčík přátelství"
        composer = "Aram Chačaturjan"
        poet = "G. Rublov, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 36–37. Refrén (sbor) je v tisku dvojhlasý, zde jen horní hlas.
% V posledním řádku tisku chybí taktová čára mezi g' s tečkou a přivázanou čtvrťovou g'.

melody = \fixed c' {
        \clef treble
        \time 3/4 \key g \major \tempo "Ve valčíkovém tempu" 2.=84
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  r4 r d |
  b,2 d4 | b2 a4 | g4.( fis8) e4 | d2 d4 |
  b,4( c) d | e4( fis) g | a2. ~ | a2 e4 | c2 e4 |
  c'2 b4 | a4.( g8) fis4 | e2 e4 | e4( d) e | fis4( g) a |
  b2. ~ | b2 d4 | b,2 d4 | b2 a4 | g4.( fis8) e4 | d2 d4 |
  dis2 b,4 | b2 a4 | g2. ~ | g2 g4 | a2 g4 | a2 g4 |
  b4.( a8) g4 | d2 d4 | e2 e4 | fis2 d4 | g2. ~ |
  g2 g4^\markup \column { \italic "Refrén" "Sbor" } |
  e'2 c'4 | g2 e'4 | d'2 b4 | g2 b4 | c'2 c'4 |
  c'4. b8( a4) | d'2. ~ | d'2 g4 | e'2 c'4 | g2 e'4 |
  d'2 b4 | g2 d4 | e2 e4 | fis2 d4 | g2. ~ | g4 r r \bar "|."
}

text = \lyricmode {
Nám v~zá -- ři slun -- ce zlát -- ne den pod bá -- ní mod -- ra -- vou
a hej -- na bí -- lých ho -- lu -- bic nám le -- tí nad hla -- vou.
Hra -- jí tu val -- čík, tan -- cu -- je Viet -- nam -- ka s~Fran -- cou -- zem
a sil -- né mlá -- dí sbrat -- řu -- je tu ši -- ro -- ši -- rou zem.
Zpí -- vá si mlá -- dí s~nad -- še -- ním a buj -- ně zvo -- ní smích.
Zpěv vzlé -- tá s~hej -- nem ho -- lu -- bic do kon -- čin vzdá -- le -- ných.
}

accompaniment = \chordmode {
  s2. |
  g2. | g2. | a2.:7 | d2. |
  g2. | g2. | d2. | d2. | a2.:m |
  a2.:m | a2.:m | a2.:m | d2.:7 | d2.:7 |
  g2. | g2. | g2. | g2. | a2.:7 | d2. |
  b2. | b2. | e2.:m | e2.:m | a2.:m | a2.:m |
  g2. | g2. | a2.:7 | d2. | g2. |
  g2. |
  c2. | c2. | g2. | g2. | d2.:7 |
  d2.:7 | g2. | g2. | c2. | c2. |
  g2. | g2. | a2. | d2.:7 | g2. | g2. |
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
