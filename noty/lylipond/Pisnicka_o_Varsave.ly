\version "2.24.0"
\header {
        title = "Písnička o Varšavě"
        composer = "Alfred Gradstein"
        poet = "Włodzimierz Słobodnik, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 202–204.
% Tisk je dvojhlasý, zapsán horní (melodický) hlas. V taktu 24 („čest! A čest!“) drží horní hlas g'2
% a „A čest!“ zpívá jen spodní hlas; zapsána zpívaná linka g' es' d'.
% Molová část se opakuje pro 2. sloku, 3. sloka je vypsána v G dur i s opakováním konce refrénu.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Volným pochodem" 4=100
        \autoBeamOff
  \repeat volta 2 {
    g4 g8. a16 bes4 g4 | a4 a8. bes16 c'4( bes8) a8 |
    g4 g8. g16 bes4 g4 | e!4 fis8. g16 a2 |
    g4 g8. g16 d'4 d'4 | es'4 es'8. d'16 c'4( bes8) a8 |
    g4 g8. a16 bes4 d'4 | d4 e!8. fis16 g2 |
    f4 f8. f16 g4 bes4 | c'4 bes8. c'16 d'4 d'4 |
    g4 c'8. d'16 es'4 es'4 | d'4 bes8. c'16 d'2 |
    g4 g8. b!16 d'4 d'4 | f'4 es'8. d'16 c'4( bes8) a8 |
    g4 g8. a16 bes4 d'4 | d4 e!8. fis16 g2 |
    \textMark \markup \italic "Refrén"
    f4 g8. f16 es'4 es'4 | d'4. bes8 f4 f4 |
    f4 c'8. d'16 es'4 es'4 | d'4. bes8 d'2 |
    g4 c'8. d'16 es'4 es'4 | d'4. bes8 g4 es4 |
    d2 bes4 a4 | g4 es4 d4 r4 |
  }
  \key g \major
  \textMark \markup \italic "Refrén"
  g4 g8. a16 b4 g4 | a4 a8. b16 c'4( b8) a8 |
  g4 g8. g16 b4 g4 | e4 fis8. g16 a2 |
  g4 g8. g16 d'4 d'4 | e'4 e'8. d'16 c'4( b8) a8 |
  g4 g8. a16 b4 d'4 | d4 e8. fis16 g2 |
  a4 a8. a16 d'4 a4 | g4 fis8. e16 d'4 a4 |
  e'4 fis'8. e'16 d'4 a4 | g4 fis8. e16 a2 |
  g4 g8. g16 d'4 d'4 | e'4 e'8. d'16 c'4( b8) a8 |
  g4 g8. a16 b4 d'4 | d4 e8. fis16 g2 |
  d4 e8. d16 c'4 c'4 | b4. g8 d'4 d'4 |
  a4 a8. b16 c'4 e'4 | d'4. b8 c'2 |
  g4 g8. g16 c'4 e'4 | g'4. e'8 d'4 b4 |
  g4 g8. a16 b4 d'4 | a4 d'4 g2 |
  g4 g8. g16 c'4 e'4 | g'4. e'8 d'4 b4 |
  g4 g8. a16 b4 d'4 | a4 d'4 g'2 \bar "|."
}

text = \lyricmode {
Po sa -- dech šu -- mí pod -- zim -- ní deš -- tě,
nad mrač -- ny tem -- ně le -- tad -- la řvou.
Po -- ti -- chu plá -- če var -- šav -- ské děv -- če,
myš -- len -- ky těž -- ké hla -- vou mu jdou.
Na ne -- bi zá -- ře jak za sví -- tá -- ní,
ja -- ko by vzhů -- ru vy -- trys -- kla krev.
V~u -- li -- cích chla -- pec Var -- ša -- vu brá -- ní,
v~ru -- kou má puš -- ku a v~srd -- ci hněv.
Var -- ša -- vo, na -- še má -- ti dra -- há,
mu -- sí -- me štít tvůj vzhů -- ru vznést.
Zdem tvým a li -- du tvé -- mu slá -- va!
Slá -- va a čest! A čest!
Var -- ša -- vo, při -- šel den já -- sa -- jí -- cí,
ne -- pří -- tel za -- hnán je od tvých zdí
a věr -- ný lid tvůj, lid pra -- cu -- jí -- cí,
dáv -- ný ti pů -- vab zas na -- vra -- cí.
Z~ko -- mí -- na za -- se jak od -- jak -- ži -- va
blan -- kyt -- ná stuž -- ka le -- houn -- ce vlá.
Děv -- če si pí -- seň o chlap -- ci zpí -- vá,
on o -- pět v~ru -- kou kla -- di -- vo má.
Var -- ša -- vo, na -- še má -- ti dra -- há,
zá -- ří tvůj bo -- ha -- týr -- ský štít,
zdi tvé, jež věn -- čí dáv -- ná slá -- va,
po -- sta -- ví zno -- vu děl -- ný lid.
Zdi tvé, jež věn -- čí dáv -- ná slá -- va,
po -- sta -- ví zno -- vu děl -- ný lid.
}

textB = \lyricmode {
Noc hit -- le -- rov -- ská měs -- tem se kra -- de,
zou -- fa -- lá bo -- lest hruď roz -- rý -- vá.
Od -- váž -- ný chla -- pec, děv -- čát -- ko mla -- dé
do tvá -- ře smr -- ti se po -- dí -- vá.
Var -- šav -- ské do -- my hrou -- tí se v~kou -- ři,
duch ne -- zlo -- me -- ný však o -- do -- lá,
tře -- ba -- že pro -- ti že -- lez -- né bou -- ři
kov srd -- cí věr -- ných měs -- to jen má.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    g1:m | d1:7 | g1:m | a2:7 d2 |
    g2:m g2 | c2.:m d4 | es2 g2:m | d2:7 g2:m |
    f2:7 bes2 | f2 bes2 | es2 c2:m | d4 g4:m d2 |
    g1:7 | f4:m g4:7 c4:m d4:7 | g4:m c4:m g2:m | d2:7 g2:m |
    f1 | bes1 | f1:7 | bes1 |
    c2.:m fis4:dim | g2:m c2:m | d1:7 | g1:m |
  }
  g1 | c2 a2:m | e1:m | a2:7 d2:7 |
  g2 g2:7 | c2 a4:m b4:7 | e4:m c4 g2 | d2:7 g2 |
  d1 | a2:7 d2 | a2:7 d2 | e2:m d2:7 |
  g1:7 | c2 a4:m b4:7 | e4:m c4 g2 | d2:7 g2 |
  d1 | g1 | d2. d4:aug | g1 |
  c1 | c2 g2 | c2 g2 | d2 g2 |
  c1 | c2 g2 | c2 g2 | d2:7 g2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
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
