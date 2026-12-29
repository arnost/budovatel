\version "2.24.0"
\header {
        title = "Píseň o volbách"
        composer = "G. Boldeanu"
        poet = "C. Ghiban, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 288–290. V t. 3 má tisk osminu a čtvrťovou
% bez tečky (chybí osmina), doplněno na čtvrťovou s tečkou. V t. 28 a 44 („dám“) je v tisku pod
% půlovou notou ještě spodní hlas (g' čtvrťová s tečkou – f' osmina), vynechán.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Svižně" 4=116
        \autoBeamOff
        \repeat volta 2 {
          c8 f8 a8 c'8 | bes8 a8 g8 a8 | g8 f4.~ | f2 |
          bes8 f8 bes8 c'8 | d'8 bes8 f'8 d'8 | c'2~ | c'4 r4 |
          bes8 f8 bes8 d'8 | f'8 f'8 e'8 d'8 | b16[( c'16]) f'4 c'8 |
          bes8 a8 g8 f8 | g8 a8 bes8 c'8 | bes8 a8 g8 f8 | c'2~ | c'4 r4 |
          bes8 f8 bes8 d'8 | f'8 f'8 e'8 d'8 | b16[( c'16]) f'4 c'8 |
          bes8 a8 g8 f8 |
        }
        \alternative {
          { g8 a8 bes8 c'8 | bes8 a8 g8 a8 | f2~ | f4 r4 | }
          { e8 f8 g8 a8 | g8 f8 e8 f8 | d2~ | d4 r4 \bar "||" }
        }
        a4^\markup { \italic "Refrén" } f'8. e'16 | d'4. c'8 | d'8 c'8 bes8 a8 | g2 |
        e4 g8. bes16 | a4. g8 | f8 e8 f8 g8 | a2 |
        d4 e8. f16 | e8 d8 e8 fis8 | g8 fis8 g8 a8 | bes2 |
        a4 d'8. bes16 | a8 g8 f8 g8 | a4 a4 | a2 |
        a4 f'8. e'16 | d'4. c'8 | d'8 c'8 bes8 a8 | g2 |
        e4 g8. bes16 | a4. g8 | f8 e8 f8 g8 | a2 |
        d4 e8. f16 | e8 d8 e8 fis8 | g8 fis8 g8 a8 | bes2 |
        d'4 a8. bes16 | a8 g8 f8 g8 | a8 a8 f'8 e'8 | d'4 r4 |
        a8 g8 f8 g8 | a8 a8 f'8 e'8 | d'4~ d'8 r8 | R2*3 \bar "|."
}

textA = \lyricmode {
Li -- na vza -- la syn -- ka do ná -- ru -- čí,
hoch se na svou mat -- ku za -- čal smát
a ta spě -- chá v~ru -- dém šát -- ku v~den ve -- li --
ké -- ho svát -- ku tam, kde bu -- de s~ná -- mi hla -- so -- vat.
A ta spě -- chá v~ru -- dém šát -- ku v~den ve -- li --
ké -- ho svát -- ku, tam, kde bu -- de s~ná -- mi hla -- so -- vat.
}

textB = \lyricmode {
Vel -- ké štěs -- tí je -- jí o -- či pl -- ní,
ús -- mě -- vem se srd -- ce po -- tě -- ší,
pro -- to ra -- dost v~o -- čích má -- me,
\set ignoreMelismata = ##t že své \unset ignoreMelismata hla -- sy
dnes -- ka dá -- me sou -- dru -- hům jen ze všech nej -- lep -- ším.
Pro -- to ra -- dost v~o -- čích má -- me,
\set ignoreMelismata = ##t že své \unset ignoreMelismata hla -- sy
dnes -- ka dá -- me
\repeat unfold 9 { \skip 1 }
sou -- dru -- hům jen ze všech nej -- lep -- ším.
Já dám svůj hlas, já ze srd -- ce ho dám
pro dra -- hou vlast, pro ces -- tu ke hvěz -- dám.
O -- živ -- ly sny, já dám hlas pro já -- sa -- vé dny,
pro mír a lás -- ku, ži -- vot ví -- těz -- ný.
Já dám svůj hlas, já ze srd -- ce ho dám,
pro dra -- hou vlast, pro re -- pub -- li -- ku svou.
Těm nej -- lep -- ším a nej -- pev -- něj -- ším dej -- me hlas,
ať věr -- ně do kve -- tou -- cích zítř -- ků ve -- dou nás,
do kve -- tou -- cích zítř -- ků ve -- dou nás.
}

accompaniment = \chordmode {
        \repeat volta 2 {
          f2 | c2 | f2 | f2 |
          bes2 | bes2 | f2 | f2 |
          bes2 | bes2 | f2 |
          f2 | c2:7 | c2:7 | f2 | f2 |
          bes2 | bes2 | f2 |
          f2 |
        }
        \alternative {
          { c2:7 | c2:7 | f2 | f2 | }
          { a2:7 | a2:7 | d2:m | d2:m | }
        }
        d2:m | d2:m | d2:m | g2:m |
        a2:7 | a2:7 | d2:m | a2:7 |
        d2:m | d2 | g2:m | g2:m |
        d4:m g4:m | d4:m bes4 | a2:7 | a2:7 |
        d2:m | d2:m | d2:7 | g2:m |
        a2:7 | a2:7 | d2:m | d2:m |
        d2:m | d2 | g2:m | g2:m |
        d2:m | d2:m | a2:7 | d2:m |
        d2:m | a2:7 | d2:m | s2*3 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \textA
          \new Lyrics \lyricsto "one" \textB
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
