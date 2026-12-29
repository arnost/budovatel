\version "2.24.0"
\header {
        title = "Stalin a Mao Ce-tun"
        composer = "upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 82–83. Nápěv zpívá spodní hlas horní osnovy (1. S. T.);
% horní drobné noty (šestnáctinové figury) jsou nástrojový hlas, předehra (2 takty) je jen nástrojová – zde vynechány.
% Akordové značky „+7“ u mollových akordů čteny jako malá septima, číslice 5 nad značkou = holá kvinta.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key es \major \tempo "Allegretto" 4=100
        \autoBeamOff \set melismaBusyProperties = #'()
  R2*2
  \repeat volta 2 {
    r8 bes bes f | bes8 bes4. |
    es'8->( c'-.) bes4-- | es'8( c'-.) bes4 |
    bes8 es'16[ es'] c'8 bes | as8 bes16[ as] f4 |
    bes8 es'16[ es'] c'8 bes | as8 bes16[ as] f4 |
    r8 es' es' es' | es'4 c'8 g' | f'2 |
    c'8 f'16[ f'] es'8 es'16[ c'] | bes4 as8 g | es'4. c'8 | f'2-> |
    bes8 bes16[ bes] bes8 es' | bes4 as8 f |
    bes8 bes bes bes | es'4 \glissando f8 f | es2 ~ | es4 r\fermata |
  }
}

text = \lyricmode {
  \set stanza = "1."
  Spa -- si -- tel lid -- stva Sta __ _ lin, Sta __ _ lin,
  ve -- li -- ký vůd -- ce mí -- ro -- vých sil,
  u -- ká -- zal li -- du zá -- ři -- vý cíl,
  na ce -- lém svě -- tě sví -- tá,
  lid sám si o -- chrá -- ní svo -- bo -- du svou a mír.
  Ví -- těz -- ný lid ve -- de Sta -- lin,
  s~ním se v~po -- chod dej, ho -- la hej! __
}

textII = \lyricmode {
  \set stanza = "2."
  S~ním jde náš vůd -- ce Mao Ce -- tun, Mao Ce -- tun,
  ten, kte -- rý vzkří -- sil ži -- vot no -- vý,
  zdvih pra -- por li -- du do o -- blo -- hy,
  ob -- lo -- ha ru -- dě zá -- ří,
  lid náš si o -- chrá -- ní svo -- bo -- du svou a mír.
  Ma -- o -- Ce -- tun vpřed nás ve -- de,
  s~ním se v~po -- chod dej, ho -- la hej! __
}

accompaniment = \chordmode {
  es2:6 | es2:6 |
  \repeat volta 2 {
    es4. bes8 | es2 |
    f4:m6 bes4:1.5 | c4:m bes4:7 |
    es4:1.5 as8 es8:1.5 | f4:m bes4:1.5 |
    es4 as8 es8:1.5 | f4:m bes4:1.5 |
    c2:m7 | as2:6 | f2 |
    c8:m f8:m es8 as8 | bes2:7 | c2:m | bes2 |
    es4. f8:m7 | bes2:7 |
    g4:m c4:m7 | as4 bes4 | es2:1.5 | es2:1.5 |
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
