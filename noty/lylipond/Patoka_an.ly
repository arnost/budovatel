\version "2.24.0"
\header {
        title = "Patoka-an"
        subtitle = "Východoindonéská lidová píseň"
        poet = "český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 448.
% Takt 13: v tisku e' jako čtvrťová nota (bez praporku), takt by pak byl o osminu delší; opraveno na osminu.
% D.C. al Fine: MIDI hraje po druhé voltě ještě úvodní sbor bez repetice (dc).

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo "Allegro" 4=132
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\repeat volta 2 {
c4.^"Sbor" c8 | c8 r8 b,8 c8 | e4. d8 | c8 r8 e8 e8 |
d4. c8 | b,4 a,8 b,8 | c4. c8 |
  }
  \alternative {
    { c8 r8 r4^\markup { \italic Fine } }
    { c8^"Solo" r8 c'8 b8 | }
  }
a4 c'4 | c'4 b8 a8 | g4. c'8 | e8 r8 g8 g8 | f4. e8 |
d4 g8 f8 | e4. f8 | g4 g8 g8 | a4 c'4 | c'4 b8 a8 |
g4. c'8 | c'8 r8 c'8 b8 | d'4. c'8 | b4 a8 b8 | c'4. c'8 | c'4 r4
\textEndMark \markup { \italic "D. C. al Fine" }
\bar "|."
}

dc = \fixed c' {
c4. c8 | c8 r8 b,8 c8 | e4. d8 | c8 r8 e8 e8 |
d4. c8 | b,4 a,8 b,8 | c4. c8 | c8 r8 r4
}

text = \lyricmode {
Ho -- lan -- ďan, to je bí -- dy pán, jed -- nou po -- že -- nem za ním se všech stran.
stran. Spě -- cháš do Ad -- že, mi -- lý ho -- chu náš? Tam tě na -- u -- čí, ko -- mu ří -- kat pán.
Spě -- cháš do Ad -- že, mi -- lý ho -- chu náš? Tam tě na -- u -- čí, ko -- mu ří -- kat pán.
}

accompaniment = \chordmode {
\repeat volta 2 {
c2 c2 g2:7 c2 g2:7 g2:7 c2
  }
\alternative { { c2 } { c2 } }
f2 f2 c2 c2 g2:7 g2:7 c2 c2 f2 f2
c2 c2 f2 g2:7 c2 c2
}

dcChords = \chordmode { c2 c2 g2:7 c2 g2:7 g2:7 c2 c2 }

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames { \unfoldRepeats \accompaniment \dcChords }
          \new Voice { \unfoldRepeats \melody \dc }
        >>
        \midi { }
}
