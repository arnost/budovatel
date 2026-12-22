\version "2.24.0"
\header {
        title = "Síla míru"
        composer = "Jan Kapr"
        poet = "Eduard Petiška"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 35. Jen melodie (1. hlas).

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key g \major \tempo "Rázně" 4=112
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  g4 g8.[ a16] b8[ c' d' e'] | c'4 b a2 |
  \repeat segno 2 {
    g4 g g8 a b c' | d'4 b g fis | e4 e e8 g c' e' | d'2 b4 r |
    a4 a a b | c'4 c' b a | g4 r8 a b8. b16 a8 g | a4 d2 r4 |
    e4 e e8 e fis8. gis16 | a4( b) c' r | c'4-> e'-- e-- fis-- | a2-> g4 r |
    \volta 2 \fine
    \volta 1 {
      fis4 r g( a) | fis4 r b cis' | d'2-> cis'4( d') | b4 r r2 |
      a4 b a d | g4 a b r | b4 g a b | cis'4 d' e'2 |
      d'4-> r a-> r | d4-> r r2 |
    }
  }
}

text = \lyricmode {
\repeat unfold 10 { \skip 1 }
Dej -- me, dej -- me hla -- vy do -- hro -- ma -- dy,
dej -- me, dej -- me sí -- lu dí -- lu,
to je na -- ší od -- po -- vě -- dí
těm, kdo čer -- ně na svět hle -- dí,
to je, to je sí -- la mí -- ru,
to je sí -- la mí -- ru.
Jdem, jdem, jdem, s~ná -- mi ce -- lá zem.
Zá -- pad, vý -- chod, se -- ver, jih,
ros -- te z~ru -- kou děl -- nic -- kých,
jdem, jdem, jdem!
}

accompaniment = \chordmode {
  g2 e:7 | a2:m d:7 |
  \repeat segno 2 {
    g1 | g | c | d2 g | d1:7 | a2:m b:7 |
    e2:m a:7 | d2 d:7 | c2 e:7 | a1:m | d1:7 | g1 |
    \volta 2 \fine
    \volta 1 {
      b2:m fis:7 | b2:m g4 fis:m | cis2:7 fis:7 | b1:m |
      d2 d:7 | g1 | e1:m | a2 a:7 |
      d1 | d1:7 |
    }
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
