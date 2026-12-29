\version "2.24.0"
\header {
        title = "Blahopřejeme k vítězství"
        composer = "čínská píseň, upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 70–72. Tisk je trojhlasá sborová úprava
% (1. hlas S., T.; 2. a 3. hlas A., B.) s naznačeným nástrojovým doprovodem nad 1. hlasem.
% Zapsán jen nápěv tak, jak ho v sazbě vyznačují šipky a tečkované čáry: úvod a „Ar-má-da brá-ní“
% v 1. voltě zpívají A., B. (horní hlas dolní osnovy), v t. 6–10 a 22–25 vede nápěv také dolní osnova,
% jinde horní hlas S., T. Číslice u akordů: 5 = holá kvinta, 5 2 = kvinta a sekunda.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Allegro moderato" 4=108
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  f8^\markup \italic "A., B." f4( d8) | a4.( c'8) | f8 f4( d8) | a4.( c'8) |
  \repeat volta 2 {
    c'8^\markup \italic "S., T." c'4 a8 | d'4 f'8 d' | c'4. f'8 | d'16[( c']) a8 c'4 |
    c'4. a8 | c'4 d4^\markup \italic "A., B." | f4. a8 | g16[( f]) d8 c4 |
    f8 f4 d8 | c8 d8 f4 | c'8.^\markup \italic "S., T." f'16 d'8 a8 | \grace { c'16[( d'] } c'2) |
    c'4. f'8 | d'4 c'4 | a8 g8 f4 | g2 |
    g8. a16 c'4 | d'8 f'8 c'4 | a8 g16[( a]) c'8 d'8 | a4 r8 g8 |
    f8 d8 f4 | g8.^\markup \italic "A., B." a16 c'8 a8 | g4. f8 |
  }
  \alternative {
    { d4 f8 d8 | c2 | f8 f4 d8 | a4. c'8 | f8 f4 d8 | a4. c'8 | }
    { d'4^\markup \italic "S., T." f'8 d'8 | c'2 \bar "|." }
  }
}

text = \lyricmode {
Ru -- dá zář, ru -- dá zář,
\set stanza = "1."
Ru -- dá zář nám za -- sví -- tí, ví -- těz -- ství jas,
všech ba -- rev kví -- tí roz -- kvé -- tá zas,
ví -- tá teď ví -- těz -- ství svo -- bod -- ný lid náš.
Ví -- těz -- ná k~nám ar -- má -- da jde,
zdvi -- há se ves -- ni -- ce, zdo -- bí u -- li -- ce
v~slun -- ci se stkví,
bla -- ho -- pře -- je -- me všich -- ni k~ví -- těz -- ství.
Ar -- má -- da brá -- ní, ar -- má -- da brá -- ní,
}

textII = \lyricmode {
\repeat unfold 6 { \skip 1 }
\set stanza = "2."
Ar -- má -- da teď brá -- ní lid, lid krá -- čí s~ní
ne -- pří -- te -- le bít, vpřed k~ví -- těz -- ství,
pak šťast -- ně o -- sla -- ví ví -- těz -- ný boj náš.
Si -- lou li -- du ar -- má -- da je,
vy -- rost -- lá ze sy -- nů, jmé -- na hr -- di -- nů
v~slun -- ci se stkví,
bla -- ho -- pře -- je -- me všich
\repeat unfold 14 { \skip 1 }
ni k~ví -- těz -- ství.
}

accompaniment = \chordmode {
  f2 | d2:m | f2 | d2:m |
  \repeat volta 2 {
    f2 | bes2:7 | f2:6 | f2:6 |
    a2:m | d2:m | f2 | f2:6 |
    f2:6 | f2:6 | f2:6 | a2:m |
    d2:m | g4:m c4:1.2.5 | d2:m | g2:m |
    c4:6 f4:6 | bes2 | bes2 | bes2 |
    bes2 | c2:6 | c2:1.5 |
  }
  \alternative {
    { d2:m7 | d2:m7 | d2:m7 | d2:m7 | f2 | d2:m | }
    { d2:m7 | c2:1.5 }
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
          \new Lyrics \lyricsto "one" \textII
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
