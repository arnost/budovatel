\version "2.24.0"
\header {
        title = "Směle vpřed!"
        composer = "Fr. J. Mach"
        poet = "H. Sedláček"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 43. V tisku dvojhlas, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo "Krokem" 4=112
        \autoBeamOff
  es4 es es bes, | es4 f g es | f4 bes bes8 a g as | bes4 r r2 |
  \repeat volta 2 {
    c'4 c' c' c' | es'4. es'8 d'4 c' | c'4 bes bes bes |
    g4. bes8 c'8([ bes]) as([ g]) |
    f8 g as f g as bes r | c'8 c' f' f' es'4 d' | es'4 r r2 |
  }
}

text = \lyricmode {
Pou -- ta pad -- la, smě -- le mí -- ří my -- sl na -- še k~blan -- ky -- tu,
tvůr -- čí prá -- ce slá -- va skvě -- lá, tvůr -- čí prá -- ce slá -- va skvě -- lá,
sa -- há k~ne -- bes ze -- ni -- tu, sa -- há k~ne -- bes ze -- ni -- tu.
}

accompaniment = \chordmode {
  es1 | es4 bes es2 | bes2 f:7 | bes1 |
  \repeat volta 2 {
    as1 | as1 | es1 | es1 |
    bes2 es | as2 bes:7 | es1 |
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
