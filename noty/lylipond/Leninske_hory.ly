\version "2.24.0"
\header {
        title = "Leninské hory"
        composer = "Jurij Miljutin"
        poet = "Jevgenij Dolmatovskij, český text Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo 4=96
r2 r8 c\p f a |
\repeat volta 3 {
  d'4 c' f8 e16( f) g8 f | e8( d) c4 r8 c e g | e'4 d' d8 e a g | c'2 r8 c f a |
  d'4 c' f8 e16( f) g8 f | e8( d) c4 r8 c e g | e'4 d' d8 e a g | f2 r8 f a c' |
  f'4. e'8 d' a c' d' | e'8( d') a4 r8 bes c' a | d'4. c'8 bes f c' bes |
  a2 r8 d d' c' | g4. a8 bes a16( bes) c'8 bes |
  a4 c' r8 c f a | d'4 c' r8 g bes a |
}
\alternative {
  \volta 1,2 { f2 r8 c f a }
  \volta 3 {
    \tag #'layout { <f f'>2~ <f f'>8 r r4 }
    \tag #'midi { f'2~ f'8 r r4 }
    \bar "|."
  }
}
}

text = \lyricmode {
\set stanza = "1."
Sou -- dru -- zi,
rád mám ty Le -- nin -- ské ho -- ry, tam s~mi -- lou ví -- tat cho -- dím no -- vý den,
na Mos -- kvu dra -- hou hle -- dět do ú -- do -- lí, zem so -- vět -- ská jak kve -- te kol ko -- lem.
Jak strá -- že mí -- ru ko -- mí -- ny tam sto -- jí, nad Krem -- lem vzchá -- zí zá -- ře mo -- dra -- vá,
tys moc -- ná mí -- ru na -- děj svě -- ta v~bo -- ji, sla -- vná ty Mo -- skvo, Mo -- skvo ty má.
\set stanza = "2."
Jen pojď -- te
}

textB = \lyricmode {
\repeat unfold 3 { \skip 1 }
\set stanza = "2."
s~ná -- mi na Le -- nin -- ské ho -- ry, dech se s~té výš -- ky prud -- ce za -- ta -- jí,
když v~prv -- ní máj je mě -- sto pod pra -- po -- ry, u -- li -- ce pís -- ně slav -- ně zpí -- va -- jí.
Tam o -- hně v~dá -- li ja -- ko zla -- to pla -- nou, ja -- bloň nad ná -- mi krá -- sná roz -- kvé -- tá,
svět zdra -- ví Mo -- skvu, Mo -- skvu mi -- lo -- va -- nou, sla -- vná ty Mo -- skvo, Mo -- skvo ty má.
\set stanza = "3."
O zí -- třku
}

textC = \lyricmode {
\repeat unfold 3 { \skip 1 }
\set stanza = "3."
krá -- sném sní Le -- nin -- ské ho -- ry, když ru -- dé vlaj -- ky vla -- jí s~le -- še -- ní,
a -- le už zí -- tra za -- zní mla -- dé sbo -- ry, stu -- den -- ti, mlá -- dež v~ja -- rém nad -- še -- ní.
Po lé -- tech s~ná -- mi jed -- nou vzpo -- me -- ne -- te, jak zně -- la pí -- seň mlá -- dí ra -- dost -- ná,
za -- hra -- da mí -- ru ni -- kdy ne -- od -- kve -- te, sla -- vná ty Mo -- skvo, Mo -- skvo ty
\repeat unfold 4 { \skip 1 }
má.
}

accompaniment = \chordmode {
s1 |
\repeat volta 3 {
  f2. f4:dim | c2 c:7 | c1:7 | a4:m g:m c2:7 |
  f2. f4:dim | c2 c:7 | c1:7 | f1 |
  d1:m | a:m | bes | d:7 | g2.:m bes4:m |
  f1 | c:7 |
}
\alternative {
  \volta 1,2 { f1 }
  \volta 3 { f1 }
}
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
          \new Lyrics \lyricsto "one" \textC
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
