\version "2.24.0"
\header {
        title = "Táborové choro"
        composer = "F. Kutev"
        poet = "C. Angelov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 150. Tisk je dvojhlas s akordovými značkami,
% zde jen horní (melodický) hlas. Pod notami je podložena jen 1. sloka (obě části); 2. a 3. sloka
% mají v tisku po čtyřech verších.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Chorovod" 4=112
        \autoBeamOff
        \repeat volta 2 {
          c'4 c' | d' d' | c'8[( bes]) a[( bes]) | c'4 c' | bes8[( a]) g4 |
          a4 bes | c' d' | c'2 | c'4 c' | f' d' | c'8[( bes]) a[( bes]) |
          c'4 d' | bes8[( a]) g4 | a bes | a g | f2 |
        }
        \repeat volta 2 {
          e8[( f]) g4 | c' g | a bes | a8[( g]) f4 | e8[( f]) g4 |
          c'4 bes | a bes | c'2 | e8[( f]) g4 | c' g | a bes |
          a8[( g]) f4 | e8[( f]) g4 | c' bes | a g | f2 |
        }
}

text = \lyricmode {
Zvu -- čí cho -- ro pře -- ve -- se -- le po -- dle
houš -- tin ol -- šo -- vých, ta -- neč -- ní -- ky ve -- de
v~če -- le šprý -- mař, sa -- mý žert a smích.
Ka -- val pí -- seň pís -- ká hez -- kou, drob -- ně
ná -- pěv cvr -- li -- ká, s~vý -- še hor k~nám ko -- zí
stez -- kou ti -- chý ve -- čer u -- tí -- ká.
}

accompaniment = \chordmode {
        \repeat volta 2 {
          f2 | bes2 | f2 | f2 | c2:7 |
          c2:7 | f4 bes4 | f2 | f4 c4:7 | f4 bes4 | f2 |
          f4 d4:7 | g2:m | c2:7 | c2:7 | f2 |
        }
        \repeat volta 2 {
          c2:7 | c2:7 | f2 | f2 | c2:7 |
          c2:7 | f2 | f2 | c2:7 | c2:7 | f2 |
          f2 | c2:7 | c2:7 | f4 c4:7 | f2 |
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
