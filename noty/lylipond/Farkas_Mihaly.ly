\version "2.24.0"
\header {
        title = "Farkas Mihály"
        subtitle = "Maďarská lidová"
}

partA = \fixed c {
  \clef bass
  c'4^"Bassi" b | d'8 c'4. | a4 g | f e | f e | d8 g4. | c2 | c4 r |
  c'4 b | d' c' | a g | f e | f e | d8 g4. | c2 | c4 r |
}

melody = \fixed c {
        \time 2/4 \key c \major \tempo 4=112
  \mark \markup { \musicglyph "scripts.segno" }
  \partA
  \clef "treble_8"
  \repeat volta 2 {
    c'8^"Tenori" d'4. | e'8 d'4. | c'2 | g4 r |
    c'4 d' | e'8 d' c' b | c'2 | g4 r |
    c'4 b | d' c' | a g | f e |
    f4 e | d g | c2 | c4 r |
  }
  \textEndMark \markup \small \italic "D. S. al Coda"
  \tag #'midi { \partA \clef "treble_8" }
  \mark \markup \bold "Coda"
  \tag #'layout {
    << { \voiceOne c'4 d' | e'8 d'4. | c'2 | g4 r |
         c'4 d' | e'8 d' c' b | c'2 | bes4 r }
       \new Voice { \voiceTwo g2 | g | g4 g | g g |
         g2 | g | g4 a | g g } >> \oneVoice
  }
  \tag #'midi { c'4 d' | e'8 d'4. | c'2 | g4 r |
                c'4 d' | e'8 d' c' b | c'2 | bes4 r }
  c'4 b | d'8 c'4. | a4 g | f e |
  f8 e4. | d8 g4. | c'2 | c'4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Far -- kas Mi -- hál réz -- á -- gyú -- ja fel van vi -- rá -- goz -- va,
In -- dul -- nak már a tü -- ze -- rek mesz -- sze a ha -- ta -- ra.
Ne -- héz a réz -- á -- gyú, föl -- szánt -- ja a he -- gyet völ -- gyet,
Ed -- des ró -- zsám Is -- ten vé -- led, el kell vál -- nom tö -- led.
}

textB = \lyricmode {
\set stanza = "2."
Künn a ré -- ten zúg a trak -- tor, paj -- tás gye -- re vé -- lünk,
Bá -- tor szív -- vel, iz -- mos kar -- ral, új u -- ta -- kra té -- rünk.
Szánt -- sunk le -- a mély -- be, ves -- sünk jó ma -- got a föld -- be,
Bú -- za, ke -- nyér es sza -- bad -- ság,
\repeat unfold 4 { \skip 1 }
Szánt -- sunk le á mély -- be, ves -- sünk ja -- ma -- got a föld -- be,
Bú -- za, ke -- nyér és sza -- bad -- ság, mi -- énk ma -- ra vé -- gre.
}

accompaniment = \chordmode {
  c2 c f f g:7 g:7 c c
  c2 c f f g:7 g:7 c c
  \repeat volta 2 {
    c2 g:7 c g:7 c g:7 c g:7
    c2 c f f g:7 g:7 c c
  }
  \tag #'midi {
    c2 c f f g:7 g:7 c c
    c2 c f f g:7 g:7 c c
  }
  c2 g:7 c g c g:7 c4 f c2:7
  f2 f f f g:7 g:7 c c
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
