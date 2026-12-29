\version "2.24.0"
\header {
        title = "Pochod I. polského armádního sboru"
        composer = "Aleksander Barchacz"
        poet = "Adam Ważyk, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 192 (tisk: „Autor hudby neznám“; hudba podle pl.wikipedia A. Barchacz).
% Tisk je dvojhlasý, zapsán horní (melodický) hlas.
% V taktech 6 a 14 má půlová c''/a' v tisku tečku (takt by měl pět dob), zapsáno bez tečky.
% Poslední g'4 bez slabiky (melisma na „pad“).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Bojovně" 4=112
        \autoBeamOff
  \partial 4 d8. d16 |
  g2. fis4 | e2. e8. e16 | a2. g4 | fis2. d4 |
  d'2 e'8. d'16 c'8. b16 | c'2 d'8. c'16 b8. a16 | g4 g8. g16 a4 b4 | a2 r4 d8. d16 |
  g2. fis8. fis16 | e2. e8. e16 | a2. g8. g16 | fis2. d4 |
  d'2 e'8. d'16 c'8. b16 | c'2 d'8. c'16 b8. a16 | g4. g8 b4 a4 | g2 g4 \bar "|."
}

text = \lyricmode {
Řa -- du dlou -- hých dní svě -- tem náš krok zní, jen
dál, stá -- le vla -- sti blíž, za -- ne -- dlou -- ho již dům svůj u -- vi -- díš.
Bu -- dem zas v~mí -- ru žít, teď je čas dá -- le jít. Hu --
rá, ne -- lze dá -- le stát, jde -- me bo -- jo -- vat, vpřed na Zá -- pad!
}

accompaniment = \chordmode {
  \partial 4 s4 |
  g1 | c1 | a2.:m a4:7 | d1 |
  g2 c2 | d1:7 | g2 a2:7 | d1 |
  g1 | c1 | a1:m | d1 |
  g2 c2 | d1:7 | g2. d4:7 | g2.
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
