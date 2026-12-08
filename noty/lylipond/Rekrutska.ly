\version "2.24.0"
\header {
        title = "Rekrutská"
        subtitle = "Maďarská lidová"
        poet = "Český text Miroslav Kroh"
}

musisDoma = {
  g4. es'8 d' c'4. | d'4 bes c'2 |
  \tag #'layout {
    << { \voiceOne g4 g' g' g' | d'4 bes c'2 }
       \new Voice { \voiceTwo g4 es' d' c' | bes4 g g2 } >> \oneVoice
  }
  \tag #'midi { g4 es' d' c' | d'4 bes c'2 }
}

pockej = {
  c'8 bes4. c'4 g | c'8 c' d' d' c' g4. |
}

melody = \fixed c {
        \clef "treble_8"
        \time 4/4 \key c \minor \tempo "Pochodem" 4=112
  \repeat volta 2 {
    c'4.^"Tenori" bes8 c' g4. | c'8 c' d' d' c' g4. | f8 es4. f8 g4. | c2 c4 r |
    c'4.^"Bassi" bes8 c' g4. | c'4 d' c' g | f4. es8 f g4. | c2 c4 r |
    \musisDoma
    \pockej
    f8 es4. f8 g4. | c2 c4 r |
    \musisDoma
    \pockej
  }
  \alternative {
    { f8 g4. d'8 es'4. | c'2 c'4 r | }
    { f8 es4. f8 g4. |
      \tag #'layout { <c' es' g'>2 }
      \tag #'midi { c'2 }
      c'4 r \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Sníh se tra -- tí, děv -- če mo -- je mi -- lé,
jar -- ní vě -- třík cí -- tím,
ne -- se -- jdem se na za -- hrád -- ce
me -- zi jar -- ním kví -- tím.
Mu -- síš do -- ma sa -- ma být,
já na voj -- nu mu -- sím jít.
Poč -- kej na mě, až se vrá -- tím do -- mů,
pak po -- kve -- tou rů -- že.
Mu -- síš do -- ma sa -- ma být,
já na voj -- nu mu -- sím jít.
Poč -- kej na mě, až se vrá -- tím do -- mů,
pak po -- kve -- tou rů -- že.
}

textB = \lyricmode {
\set stanza = "2."
Dáv -- no sly -- ším, děv -- če mo -- je mi -- lé,
co mi vě -- třík zpí -- vá,
kdo tam do -- ma na za -- hrád -- ce
na rů -- že se dí -- vá.
Mu -- síš na ně po -- zor dát,
a -- by mo -- hly roz -- kvé -- tat.
Poč -- kej na mě, až se vrá -- tím do -- mů,
pak po -- kve -- tou rů -- že.
Mu -- síš na ně po -- zor dát,
a -- by mo -- hly roz -- kvé -- tat.
Poč -- kej na mě, až se vrá -- tím do -- mů,
\repeat unfold 6 { \skip 1 }
pak po -- kve -- tou rů -- že.
}

musisChords = \chordmode {
  c2:m es | bes c:m | c:m g4:m7 c:m | bes2 c:m |
}

accompaniment = \chordmode {
  \repeat volta 2 {
    c1:m | c:m | c2:m g:7 | c1:m |
    c1:m | c2:m bes4:m g:m6 | f2:m g:7 | c1:m |
    \musisChords
    c4:m es c2:m | c4:m bes c2:m |
    f8:m f4.:m f8:m g4.:7.5+ | f2:m c:m |
    \musisChords
    c4:m es c2:m | c4:m bes c2:m |
  }
  \alternative {
    { f8:m es4. g8:7 g4.:7.5+ | c1:m | }
    { f8:m f4.:m f8:m g4.:7 | c1:m | }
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
