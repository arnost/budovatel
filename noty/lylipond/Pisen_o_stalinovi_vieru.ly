\version "2.24.0"
\header {
        title = "Píseň o Stalinovi"
        composer = "Anatol Vieru"
        poet = "Mihu Dragomir, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 286–287. Sloku zpívá sólo, refrén sbor
% (dvojhlas a mužské hlasy); zde jen sólo a horní hlas sboru, akordové značky podle tisku.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Dolce maestoso" 4=76
        \autoBeamOff
        \repeat volta 4 {
          \partial 4 c4^\markup { \italic "Solo" } |
          c'8 bes8 a8 g8 a4 c'8. d'16 | a2. c4 |
          c'8 bes8 a8 g8 a4 g8. a16 | f2. d4 |
          bes8. bes16 bes8 bes8 a8 g8 f8. d16 | c4 f4 a4 c'4 |
          d'4. d'8 c'8 b8 a8. g16 | c'2. c4^\markup { \italic "Refrén (sbor)" } |
          c'8 bes8 a8 g8 a4 c'8. d'16 | a2. c4 |
          c'8 bes8 a8 g8 a4 g8. a16 | f2. d4 |
          bes8. bes16 bes8 bes8 a8 g8 f8. d16 | c4 f4 a4 c'4 |
          d'8. d'16 d'8 d'8 d'8 d'8 c'8. b16 | c'4 d'4 e'4. c'8 |
          f'8. f'16 f'8 f'8 f'8 f'8 e'8. d'16 | c'4 a4 bes4 d'4 |
          g'4. g'8 f'8 e'8 d'8. c'16 |
        }
        \alternative {
          { f'2. }
          { f'1~ | f'4 r4 r2 | g'4. g'8 f'8 e'8 d'8. c'16 | f'2. \bar "|." }
        }
}

text = \lyricmode {
Lid pís -- ně pře -- krás -- né v~srd -- ci má,
jsou kvě -- ty bo -- ha -- té v~lu -- či -- nách
a ne -- vy -- slo -- ví lás -- ku, kte -- rou mi -- lu -- je -- me
ve -- li -- ké -- ho Sta -- li -- na.
Zpěv o Sta -- li -- no -- vi k~slun -- ci vzlét,
o je -- ho slá -- vě, o ces -- tě vpřed.
Vždyť pros -- tý člo -- věk vel -- kou lás -- ku v~srd -- ci cho -- vá,
jmé -- no Sta -- lin z~je -- ho pís -- ní za -- zní -- vá.
Je věč -- ná, ne -- smr -- tel -- ná hvěz -- da Sta -- li -- no -- va,
ví -- těz -- ná a zá -- ři -- vá.
vá. ví -- těz -- ná a zá -- ři -- vá.
}

accompaniment = \chordmode {
        \repeat volta 4 {
          \partial 4 s4 |
          f4 c4 f2 | f1 |
          f4 c4 f4 c4:7 | f2. d4:m |
          g2:m c4 bes4 | f1 |
          d2:m g2:7 | c1 |
          f4 c4 f2 | f1 |
          f4 c4 f4 c4:7 | d1:m |
          g2:m a4:7 bes4 | f1 |
          d2.:m g4:7 | c2 g2:7 |
          f2 bes4 f4:7 | f4 a4:7 bes2 |
          g2:m c2:7 |
        }
        \alternative {
          { f2. }
          { f1 | f1 | g2:m c2:7 | f2. }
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
