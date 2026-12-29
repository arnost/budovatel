\version "2.24.0"
\header {
        title = "Písnička o traktoru"
        composer = "Const. Palade"
        poet = "V. M. Moldoveanu, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 313–315.
% V tisku sbor s klavírní osnovou. Sloka (t. 1–16): horní hlas horní osnovy.
% Druhá polovina (t. 17–40) nese celý text v mužských hlasech (spodní osnova, horní hlas);
% ženské hlasy v ní jen přizvukují úryvky („Je dílem dělníků.“, „Je naší velkou pýchou.“,
% „Tiskneme vaše ruce.“) a jsou vynechány.

melody = {
        \clef treble
        \time 2/4 \key e \minor \tempo "Radostným pochodem" 4=112
        \autoBeamOff
  e'4 \tuplet 3/2 { g'8( fis') g' } | e'4 b4 | a'8. a'16 g'8. fis'16 | g'4 e'4 |
  c''4 b'8. a'16 | g'4. fis'8 | g'8. fis'16 g'8. a'16 | b'4~ b'8 r8 |
  e'4 \tuplet 3/2 { g'8( fis') g' } | e'4 b4 | a'8. a'16 g'8. fis'16 | g'4 e'4 |
  c''4 b'8. a'16 | b'4. c''8 | b'8. a'16 g'8. fis'16 | e'4~ e'8 r8 |
  \clef bass
  R2 | r4 \tuplet 3/2 { d8 e fis } | g4. a8 | b4 e4 | e'4. d'8 | d'8( c') b4 |
  R2 | r4 \tuplet 3/2 { e8 fis gis } | a4 gis4 | a4. b8 | b4 cis'4 | d'2 |
  d'4 r4 | r4 \tuplet 3/2 { d8 e fis } | g4. a8 | b4 e4 | e'4. d'8 | d'8( c') b4 |
  R2 | r4 \tuplet 3/2 { e'8 d' e' } | d'4 d4 | d'8 d' c' d' | c'2 | b4 r4 \bar "|."
}

text = \lyricmode {
S_ú -- směv -- nou tvá -- ří po zda -- ře -- ném dí -- le
jdou s_po -- lí žen -- ci v_ti -- chý pod -- ve -- čer. __
Ú -- ro -- du sklí -- zet po -- má -- hal jim či -- le
druh nej -- věr -- něj -- ší trak -- tor I. A. eR. __
Je dí -- lem děl -- ní -- ků a lás -- ky je -- jich,
je na -- ší pý -- chou, vel -- kým lid -- ským dí -- lem.
Tisk -- ne -- me vrouc -- ně va -- še děl -- né ru -- ce,
sou -- dru -- zi od fréz, mis -- tři na -- šich dí -- len.
}

accompaniment = \chordmode {
  e2:m | e2:m | b2:7 | e2:m | a4:m b4:7 | e4.:m b8:7 | e4:m a4:m | b2:7 |
  e2:m | e2:m | b2:7 | e2:m | c4 d4:7 | g4. a8:m | e4:m b4:7 | e2:m |
  d2:7 | g2 | g2 | g2 | c2 | d4:7 g4 |
  e2:7 | a2:m | e2:7 | a2:m | a2:m | a2:m |
  a2:m | g2 | g2 | g2 | c2 | d4:7 g4 |
  g2 | c2 | g2 | g2 | d2:7 | g2 |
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
        <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
