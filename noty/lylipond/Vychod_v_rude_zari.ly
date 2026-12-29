\version "2.24.0"
\header {
        title = "Východ v rudé záři"
        composer = "upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 87–88. Ve sloce nese nápěv spodní hlas horní osnovy
% (horní drobné noty jsou nástrojová figura), v refrénu podle šipky a tečkované čáry dolní osnova (A, B);
% horní hlas (S, T) tam drží c''. Zde jen nápěv. Číslice nad značkou akordu: 5 = holá kvinta, 8 = jen oktáva.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Moderato" 4=84
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \repeat volta 3 {
    R2*2 \bar "||"
    c'4 c'8 d' | g2 | f4 f8 d | g4 r |
    c'4 c' | d'8 f' d' c' | f4 f8 d | g2 \bar "||"
    c'4 bes | a4 g8 f | g4 c' | bes4 c'8 bes |
    a4 a | bes8 c' bes a | bes8([ a]) g([ f]) | g4 g8 bes |
  }
  \alternative {
    { g4. r8 }
    { c'2-> ~ | c'4 r \bar "|." }
  }
}

text = \lyricmode {
  V~ru -- dé zá -- ři slun -- ce vstá -- vá,
  v~Čí -- ně ob -- je -- vil se Ma -- o Ce -- tun.
  Pro ži -- vot li -- du pra -- co -- val, k~svo -- bo -- dě, ke
  štěs -- tí nás všech nám ces -- tu u -- ká -- zal.
}

textII = \lyricmode {
  Před -- se -- da Mao mi -- lu -- je lid,
  pro -- to na -- u -- čil ho šťast -- ně -- ji žít,
  no -- vou ze -- mi s~ním zbu -- do -- val, pro -- to že vůd --
  ce Ma -- o Ce -- tun lid svůj mi -- lo -- val.
}

textIII = \lyricmode {
  Se stra -- nou svou Ma -- o Ce -- tun,
  lid náš na vě -- ky už o -- svo -- bo -- dil,
  stra -- na je slun -- ce, zář čis -- tá, za štěs --
  tím ve své krás -- né ze -- mi jde ko -- mu -- ni -- _ sta.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    f2 | c:1.5 |
    f2 | c:1.5 | f | c:1.5 | f | bes | d:m | g:7 |
    c2:7 | f | c:1.5 | c:7 | f:6 | c:7 | c:7 | c:1.5 |
  }
  \alternative {
    { c2:1.5 }
    { c2:1.8 | c:1.8 }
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
          \new Lyrics \lyricsto "one" \textIII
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
