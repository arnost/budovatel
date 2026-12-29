\version "2.24.0"
\header {
        title = "Nejdražší jméno"
        composer = "Alexandr Rajčev"
        poet = "V. Pančev"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 126–127, smíšený sbor; zde jen soprán.
% T. 4: soprán drží c'' celý takt („zdá:“), slova „Tři slova“ zpívají ostatní hlasy – v nápěvu (MIDI)
% je od 2. doby vzat alt. Značky akordů v tisku u této písně nejsou.

partA = \fixed c' {
  f'2 c'4. a8 | c'8[( bes]) a g f4 c |
  a4 g8 f f'4 e'8 d' |
  \tag #'layout {
    << { \voiceTwo g4 g f e }
       \new Voice { \voiceOne c'1 } >> \oneVoice
  }
  \tag #'midi { c'1 } |
  f'2 c'4. a8 | c'8[( bes]) a g f4 f' |
  d'4 g8 a bes4 d8 e | f2. r4
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Radostně" 4=116
        \autoBeamOff
  \partA
  \tag #'layout { \textEndMark \markup { \italic "Fine." } \bar "||" }
  a4 a8 b c'4 b8 c' | a4( e') a( g) |
  a4 a8 b c'4 b8 c' | a4 g a( b) |
  c'4 c'8 c' d'4 c'8 d' | e'4( g') d'2 |
  f'4 f'8 f' e'4 d'8 c' | d'2.( e'4)
  \tag #'layout { \bar "||" \textEndMark \markup { \italic "D.C. al Fine." } }
  \tag #'midi { \partA \bar "|." }
}

text = \lyricmode {
  Zá -- ří ve vý -- ších a sví -- tí
  a kaž -- dé hvěz -- dou se zdá:
  Tři slo -- va věč -- ná, jež bu -- dou zde ží -- ti:
  Lás -- ka, mat -- ka, svo -- bo -- da.
  A z~o -- něch slov pak se tvo -- ří
  je -- di -- né, nej -- draž -- ší jmé -- no: vlast.
  Jak o -- heň v~tmách jas -- ně ho -- ří,
  pů -- da když poč -- ne se třást.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
