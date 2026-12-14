\version "2.24.0"
\header {
        title = "Letecká"
        composer = "Vladimír Sommer"
        poet = "Miroslav Kroh"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \minor \tempo "Pochodem" 4=116
  \repeat volta 2 {
    c2 d4 es | g2 g | f2 g4 as | c'2. bes8 as |
    g4 bes2 as4 | g2 c | f4 es f2 |
  }
  \alternative {
    { d2 r }
    { g2 r \bar "||" }
  }
  bes4^\markup { \italic "Refrén" } as8 g f4. es8 | d4 c8 bes, es4 es | f4 g8 as bes4 as8 g |
  c'2~ c'8 des'4 c'8 | as4 as8 g f4. es8 | d4 c8 bes, es4 es |
  f4 g8 a g4 a8 f | bes1 |
  bes4 as8 g f4. es8 | d4 c8 bes, es4 es | f4 g8 as bes4 as8 g |
  c'2~ c'8 des'4 c'8 | as4 as8 g f4. es8 | d4 c8 bes, es4 es |
  f4 g8 as bes4 g8 f | es2 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Vy -- le -- těl sti -- hač nad ze -- mi výš,
tam, kde o -- bla -- ka plu -- jí v~ne -- smír -- nou dál.
\skip 1
S~ve -- se -- lou pí -- sní sti -- hač -- ka chvá -- tá,
po -- sel -- ství mí -- ru je stráž, hej,
tam na ze -- mi v~prá -- ci ra -- dost -- ný ži -- vot
vy -- bu -- du -- je ná -- rod náš!
S~ve -- se -- lou pí -- sní sti -- hač -- ka chvá -- tá,
po -- sel -- ství mí -- ru je stráž, hej,
tam na ze -- mi v~prá -- ci ra -- dost -- ný ži -- vot
vy -- bu -- du -- je ná -- rod náš.
}

textB = \lyricmode {
Mo -- to -- ry hu -- čí, ke slun -- ci blíž,
sti -- hač na ze -- mi rod -- nou se za -- dí --
\skip 1
val.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    c1:m | c:m | f:m | bes:7 |
    es | c:m | f:m |
  }
  \alternative {
    { g:7 }
    { g:7 }
  }
  es2 f:7 | bes es | as c:7 | as2 as8 c4.:7 | f2:m f:7 | bes es |
  f1:7 | bes |
  es2 f:7 | bes es | as c:7 | as2 as8 c4.:7 | f2:m f:7 | bes es |
  as bes:7 | es1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout {
          line-width = 18.0\cm
          \context { \Score \remove Volta_engraver }
          \context { \Staff \consists Volta_engraver }
        }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
