\version "2.24.0"
\header {
        title = "Píseň o Stalinovi"
        composer = "Ovidiu Varga"
        poet = "Ovidiu Varga, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 278–285. Tisk je partitura pro dvě sólové
% hlasy a smíšený sbor (sbor zpívá pod sólisty „la la“, pak sloku opakuje a v refrénu přebírá
% nápěv po sólistech). Zde jen nápěv: v t. 1–8 a 17–24 horní sólový hlas, v t. 9–16 a 25–32 soprán;
% úvodní dva prázdné takty tisku vynechány. Kóda (⊕, „Dokončení – závěr 4. strofy“) nahrazuje
% po 4. sloce t. 15–16 a refrén. Bez akordových značek (tisk je nemá).

melody = \fixed c' {
        \clef treble
        \key bes \major
        \autoBeamOff
        \repeat volta 4 {
          \time 4/4 \tempo "Allegretto non troppo" 4=100
          g4^\markup { \italic "Soli" } g'4 f'8 g'8 d'8 c'8 | d'8 d'8 f'8 ees'16[( d'16]) c'8 d'8 bes8 a8 |
          g4 g'4 f'8 g'8 d'8 c'8 | d'2~ d'2 |
          g4 g'4 f'8 g'8 d'8 c'8 | d'8 d'8 f'8 ees'16[( d'16]) c'8 d'8 bes8 a8 |
          g8 a8 bes8 d'8 f'8 ees'16[( d'16]) c'8 bes8 | a8 g8~ g4~ g2 |
          g4^\markup { \italic "Sbor" } g'4 f'8 g'8 d'8 c'8 | d'8 d'8 f'8 ees'16[( d'16]) c'8 d'8 bes8 a8 |
          g4 g'4 f'8 g'8 d'8 c'8 | d'1 |
          g4 g'4 f'8 g'8 d'8 c'8 | d'8 d'8 f'8 ees'16[( d'16]) c'8 d'8 bes8 a8 |
        }
        \alternative {
          {
            g8 a8 bes8 d'8 f'8 ees'16[( d'16]) c'8 bes8 | a8 g8( g4) a8 a8( a4\fermata) \bar "||"
            \time 2/4 \tempo "Vivo" 4=126
            bes8^\markup { \italic "Refrén – soli" } bes8 c'8 bes16[( a16]) | bes8 d'8 f'8 ees'8 |
            d'8 ees'16 d'16 c'8 d'16 c'16 | bes8 c'16 bes16 d'16-> c'16 f8 |
            bes8 bes8 c'8 bes16[( a16]) | bes8 d'8 f'8 ees'8 |
            d'8 ees'16 d'16 c'8 d'16 c'16 | bes4 \grace e'8 f'8\ff f8 |
            bes8^\markup { \italic "sbor" } bes8 c'8 bes16[( a16]) | bes8 d'8 f'8 ees'8 |
            d'8 ees'16 d'16 c'8 d'16 c'16 | bes8 c'16 bes16 bes16 a16 f8 |
            bes8 bes8 c'8 bes16[( a16]) | bes8 d'8 f'8 ees'8 |
            d'8 ees'16 d'16 c'8 d'16 c'16 | bes8 a16 g16 d'4\fermata |
          }
          {
            \time 4/4 g8^\markup { \italic "Coda" } a8 bes8 d'8 g'8 f'16[( ees'16]) d'8 fis'8 | g'1 \bar "|."
          }
        }
}

text = \lyricmode {
Na -- ši re -- pub -- li -- ku ob -- le -- tě -- la pí -- seň dí -- ků,
Sta -- li -- no -- vi po -- zdrav náš.
Při -- šli od vý -- cho -- du or -- li Sta -- li -- no -- va ro -- du,
bra -- tr -- ství je po -- svě -- ce -- no kr -- ví.
Na -- ši re -- pub -- li -- ku ob -- le -- tě -- la pí -- seň dí -- ků,
Sta -- li -- no -- vi po -- zdrav náš.
Při -- šli od vý -- cho -- du or -- li Sta -- li -- no -- va ro -- du,
bra -- tr -- ství je po -- svě -- ce -- no kr -- ví. \skip 1 \skip 1
V~šum -- ném tan -- ci, v~pís -- ni buj -- né,
la la la la la la la la la la la la,
své -- ho ot -- ce o -- sla -- vuj -- me,
la la la la la la la. la la
Za -- zpí -- vej -- me pí -- seň dí -- ků,
la la la la la la la la la la la la,
ve -- li -- ké -- mu bo -- jov -- ní -- ku,
la la la la la la la la la la.
dě -- ku -- je mu ce -- lá na -- še zem.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
