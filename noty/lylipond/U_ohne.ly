\version "2.24.0"
\header {
        title = "U ohně"
        subtitle = "Brigádnická romance"
        composer = "S. Obretenov"
        poet = "L. Ogňanov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 151–153. Tisk má akordové značky; od „Teple svítí“
% je melodie v tercii, ve sboru navíc samostatný 2. hlas na vlastní text (vypsaný pod 2. a 3. slokou).
% Zde jen horní (melodický) hlas. Poslední takt je neúplný (doplňuje předtakt).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Nepříliš rychle" 4=88
        \autoBeamOff
        \partial 4 d8. d16 |
        g4. g8 bes bes a f | g4 d r bes8. bes16 |
        c'4. c'8 bes bes a f | g2 r4 d8. d16 |
        g4. g8 bes bes a f | g4 d r bes8. bes16 |
        c'4. c'8 bes bes a f | g2 r4 d'8. c'16 |
        d'4. d'8 es' es' d' c' | d'4 c' r bes8. bes16 |
        c'4. c'8 bes c' d' f' | es'2 r4 d'8. c'16 |
        d'4. d'8 es' es' d' c' | d'4 c' r bes8. bes16 |
        c'4. c'8 bes bes a f | g2 r4 d'8. c'16 |
        d'4.^"Sbor" d'8 es' es' d' c' | d'4 c' r bes8. bes16 |
        c'4. c'8 bes c' d' f' | es'2 r4 d'8. c'16 |
        d'4. d'8 es' es' d' c' | d'4 c' r bes8. bes16 |
        r4 g8. g16 f'4 es' | d'8 c' bes c' bes4\fermata \bar "|."
}

text = \lyricmode {
Na ře -- ku se let -- ní ve -- čer sná -- ší, ti -- chý
soum -- rak ply -- ne po vl -- nách, u oh --
ně, kde se -- dí chlap -- ci na -- ši, už jen
uh -- lí -- ky se jis -- kří v~tmách. Tep -- le
sví -- tí uh -- lí -- ky a zá -- ří ja -- ko
žár tvých o -- čí las -- ka -- vých. A když
o -- brá -- tíš se ke mně tvá -- ří, šťast -- ný
ú -- směv pla -- ne v~o -- čích tvých. Tep -- le
sví -- tí u -- hlí -- ky a zá -- ří ja -- ko
žár tvých o -- čí las -- ka -- vých, a když
o -- brá -- tíš se ke mně tvá -- ří, šťast -- ný,
šťast -- ný ús -- měv pla -- ne v~o -- čích tvých.
}

accompaniment = \chordmode {
        \partial 4 s4 |
        g2.:m d4:m | g1:m |
        c2:m g4:m d4:m | g1:m |
        g2.:m d4:m | g1:m |
        c2:m g4:m d4:m | g1:m |
        bes1 | bes4 f2 g4:m |
        d2:7 g2:m | c1:m |
        g2:m c2:m | f1 |
        c2:m g4:m d4:m | g1:m |
        g2:m f2:7 | bes4 f2. |
        d2 g2:m | c1:m |
        g2:m f2:7 | bes4 f2 g4:m |
        g4:m c4:m f2:7 | bes4. c8:m g4:m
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
