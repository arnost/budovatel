\version "2.24.0"
\header {
        title = "Protitanková děla"
        composer = "čínská píseň, upravil Jan Kapr"
        poet = "český text Václav Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 74–76. Tisk je dvojhlasá sborová úprava
% (1. hlas S., T.; 2. hlas A., B.) s partem malého bubínku; zapsán jen nápěv: horní hlas,
% v t. 20–22 („Za všechnu krev, která tekla“) podle šipky a tečkované čáry dolní hlas
% (horní hlas tam zpívá týž text o takt dřív: „Za všech-“ v t. 19). Osminy d' v t. 2 a závěrečné
% d'–g' jsou v osnově 1. hlasu jako druhý hlas bez textu.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Allegro marciale" 4=120
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  R2 | r4 d8[ d8] \bar "||"
  b8 b4 a8 | b8. a16 g8 e8 | a4. b8-> | d'4-> r4 |
  b8 b4 a8 | b8. a16 g8 e8 | d4. e8 | g4 r4 |
  a4 b8 d'8 | g4 e4 | a8 b8 d'4 | d'8 b8 a4 | e'4 d'4 |
  e'8 d'8 b8 a8 | g4. a8 | b8-> a8-> g8-> r8 | R2 |
  d8^\markup \italic "A., B." b,8 d4 | d8 d4 e8 | g4 g4 |
  a8^\markup \italic "S., T." b8 d'4 | d'8 b8 a4 | e'4 d'4 |
  e'8 d'8 b8 a8 | g4. a8 | b8-> a8-> g8-> r8 | R2 |
  b8 b4 a8 | b8. a16 g8 e8 | a4. b8 | d'4 r4 |
  b8 b4 d'8 | e'4 d'4 | e'8 d'8 b8 a8 | g4. a8 |
  b8-> a8-> g8-> d8->[ | g8->] r8 r4 \bar "|."
}

text = \lyricmode {
_ _
V~ú -- tok se při -- pra -- vu -- je ne -- pří -- tel,
sra -- zí jej pev -- ná hrad -- ba na -- šich těl.
Na je -- jich tan -- ky, sou -- dru -- hu, přes -- ně pal!
Vzhů -- ru zdvih -- nem pra -- por svůj, teď ú -- tok vzplál.
Za všech -- nu krev, kte -- rá tek -- la,
za ži -- vot, ště -- stí své,
jim jdem vy -- rvat z~ru -- kou zbra -- ně kr -- va -- vé.
Již má -- me je -- jich dě -- la v~ru -- kou svých,
sou -- dru -- zi, pal -- te ze všech hlav -- ní pro -- ti -- tan -- ko -- vých.
}

accompaniment = \chordmode {
  r2 | r4 d4 |
  g2 | c2 | a4.:m d8 | b2:m |
  e2:m | c2 | d2 | g2 |
  c4:6 b4:m | e2:m | c4:6 b4:m | e4:m a4:m | c4 d4 |
  g2 | e4.:m a8:m | d4 g4 | g2 |
  b2:m | g2 | e2:m |
  a4:m b4:m | e4:m a4:m | c4 d4 |
  g2 | e4.:m a8:m | d4 g4 | g2 |
  g2 | c2 | a4.:m d8 | b2:m |
  e2:m | c4 d4 | g2 | e4.:m a8:m |
  d4 g8 d8 | g2 |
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
