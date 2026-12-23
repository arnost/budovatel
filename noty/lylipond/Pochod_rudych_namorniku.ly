\version "2.24.0"
\header {
        title = "Pochod rudých námořníků"
        composer = "nápěv polské písně „Gdy naród do boju“"
        poet = ""
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \once \omit Score.MetronomeMark \tempo 4=112
\partial 4 c4 |
\repeat volta 2 {
  f4 f8 g a[( g]) f e | d4 g8 g g[( f]) e d | c4 c'8 c' c'[( bes]) a g |
}
\alternative { { f4 r r c } { f4 r r f } }
\repeat volta 2 {
  \tag #'layout {
    <bes d'>4 <bes d'>8 <bes d'> <bes d'>4 <a c'>8 <gis b> |
    \slashedGrace c'8 <a c'>4( <f f'>) <f f'>8 r r f |
    <bes d'>4 <bes d'>8 <bes d'> <bes d'>4 <a c'>8 <gis b> |
    <a c'>4 r r c |
  }
  \tag #'midi {
    d'4 d'8 d' d'4 c'8 b | c'4( f') f'8 r r f |
    d'4 d'8 d' d'4 c'8 b | c'4 r r c |
  }
  f4 f8 g a g f e | d4 g8 g g f e d | c4 c'8 c' c' bes a g |
}
\alternative { { f4 r r f } { f4 r r2 } }
\bar "|."
}

text = \lyricmode {
\set stanza = "1."
Tmy vlá -- da je svr -- že -- na, zář ru -- dá za -- li -- la
po -- vo -- deň děl -- nic -- kých mas, jen _ Ha --
li, ho -- la, od lo -- di k~lo -- di, od
fa -- bri -- ky k~fa -- bri -- ce jdem, a
s~o -- tro -- ky ru -- ku v~ru -- ce pra -- po -- ry re -- vo -- lu -- ce
po ce -- lé ze -- mi roz -- vi -- nem. Ha -- nem.
}

textB = \lyricmode {
\set ignoreMelismata = ##t
_ dál ru -- dí ná -- moř -- ní -- ci, při -- lož -- te puš -- ky k~lí -- ci,
ať za -- zní re -- vo -- lu -- ce _ _ hlas.
}

accompaniment = \chordmode {
\partial 4 c4 |
\repeat volta 2 { f1 | bes | c:7 | }
\alternative { { f1 } { f1 } }
\repeat volta 2 { bes1 | bes | bes | f | f | bes | c:7 | }
\alternative { { f1 } { f1 } }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
