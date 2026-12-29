\version "2.24.0"
\header {
        title = "V jednotě je síla"
        composer = "čínská píseň, upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 72–73. Tisk je trojhlasá sborová úprava
% (1. hlas S., T.; 2. a 3. hlas A., B.) s drobnými notami flétny nad 1. hlasem; zapsán jen 1. hlas.
% Číslice u akordů: 5 = holá kvinta, 6 5 = kvinta a sexta.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key es \major \tempo "Marciale" 4=112
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \repeat volta 2 {
    es'2 | bes4 g8. f16 | es4 bes4 | g4 r |
    es'2 | bes4 g8. f16 | es4 c'4 | bes4 r8 g8 |
    es'4 c'8 bes8 | es'4 r8 g8 | es'4 c'8 bes8 | c'4 r8 g8 |
    es'4. c'8 | bes4 g4 | es'4. c'8 | es'4 r4 |
    es'4 bes4 | g8 c'8 bes8 g8 | f4. es8 | g4 r8 bes8 |
    es'4. bes8 | c'8 es'8 c'8 bes8 | g4 g8 es8 | c'2 |
    c'4 r4 | es'8 es'8 bes8 bes8 | f8 g8 bes8 bes8 | c'4. bes8 |
    c'4 f'4 | es'4 c'8 bes8 | es'4 c'8 bes8 | g2 |
  }
  \alternative {
    { g4 r4 | }
    { es'2 \bar "|." }
  }
}

text = \lyricmode {
Sí -- la v~jed -- no -- tě na -- ší,
sí -- la v~jed -- no -- tě na -- ší,
pev -- ná ja -- ko kov, tvr -- dá ja -- ko kov,
je stá -- lej -- ší než kaž -- dý kov.
V~bo -- ji na -- še sí -- ly spo -- je -- né
zdr -- tí všech fa -- šis -- tic -- kých ne -- přá -- tel stá -- da,
k~štěs -- tí, slun -- ci, v~ži -- vot no -- vý
Čí -- ně šťast -- né v~nás ro -- stl,
v~jed -- no -- tě slá -- va. va.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    es2 | es2 | es2 | es2 |
    es2:1.5 | es2:1.5.6 | es2:1.5.6 | es2:1.5.6 |
    c2:m7 | c2:m7 | c2:m7 | c2:m7 |
    c2:m7 | bes2:6 | es2:1.5.6 | f2:m7 |
    es2 | es4 g4:m | bes2:1.5.6 | es2:1.5 |
    c4:m bes4 | es2:6 | es2:6 | as2:6 |
    as2:6 | es2 | c4:m g4:m | as2 |
    c4:1.5 bes4 | es2:6 | es4:6 as4 | es2 |
  }
  \alternative {
    { es2 | }
    { es2 }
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
