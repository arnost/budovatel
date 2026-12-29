\version "2.24.0"
\header {
        title = "Armáda a lid"
        composer = "upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 86–87. Zde jen nápěv (hlas 1, S. T.); ozvěny hlasů 2 a 3
% („armádou“, „pevné“, „společnou“ …), doprovod a malý buben (Tamb. picc.) vynechány.
% Předehra (2 takty) je v tisku jen nástrojová. V předposledním taktu podle poznámek 1) a 2):
% 1. sloka „Man-džu“ (d''–h' na „džu“), 2. sloka „zů“ (h'–d'' na „zů“).

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \major \tempo "Allegro marciale" 4=112
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  R2*2 \bar "||"
  \repeat volta 2 {
    b8 b16([ a]) fis8 a | b4 r | e'4-> b8-. a | b8 b16([ a]) fis8 a |
    b4 r | b8 b4 b8 | e'4 b8 a | b8 b16([ a]) fis8 a | b2 |
    b8 b16([ a]) fis8 a | b4 a8 fis | b8\p d'4 b8 | b2 |
  }
}

text = \lyricmode {
  Lid s~ar -- má -- dou svou bra -- tr -- ství pev -- né u -- ko -- vou,
  s~ar -- má -- dou krá -- čí lid ces -- tou spo -- leč -- nou.
  Štěs -- tí při -- ne -- sou v~ze -- mi Man -- džu __ _ skou.
}

textII = \lyricmode {
  Mí -- ru o -- chra -- nou lid je vždy se svou ar -- má -- dou,
  ar -- má -- da li -- du je strá -- ží roz -- hod -- nou.
  Lid s~ar -- má -- dou svou na vždy zů __ _ sta -- nou.
}

accompaniment = \chordmode {
  b4:m a | b4:m a |
  \repeat volta 2 {
    d4.:6 a8 | b2:m | e4:m a:7 | d4.:6 a8 |
    b2:m | e2:m | a4 a:7 | b4.:m a8 | d2:6 |
    b4:m fis:m | b2 | e8:m d4. | e2:m |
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
