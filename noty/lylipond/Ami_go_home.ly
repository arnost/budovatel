\version "2.24.0"
\header {
        title = "Ami go home"
        composer = "Hanns Eisler"
        poet = "Ernst Busch, český text Milan Kubr"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 87–88.
% Takty 1–2 jsou předehra (v tisku s akordy v dolní osnově, zde jen melodie).

melody = \relative c' {
        \clef treble
        \time 4/4 \key bes \major \tempo "Rázně" 4=112
        \autoBeamOff
        \set melismaBusyProperties = #'(tieMelismaBusy)
  f4. f16[ f] g8 c4 g8 | f2. f8. es16 \bar "||"
  d8. f16 bes8. c16 bes4 bes8. a16 | g8. a16 bes8. g16 f4 f8. es16 |
  d8. f16 bes8. c16 d8. d16 c8. bes16 | c2. f,8. es16 |
  d8. f16 bes8. c16 bes4 bes8. a16 | g8. a16 bes8. g16 f4 d'8. c16 |
  bes8. a16 bes8. g16 a8. f16 a8. c16 | bes2. r4 \bar "||"
  \mark \markup \small "Refrén"
  d4 d d8. c16 bes8 g | f8 bes~ bes2 r4 |
  \grace bes8 c8. c16 \grace bes8 c8 c d8. c16 bes8 d | c2 r4 f,8. es16 |
  d8. f16 bes8. c16 bes4 bes8. a16 | g8. a16 bes8. g16 f4 d'8. c16 |
  bes8. a16 bes8. g16 a8. f16 a8. c16 | bes2. r4 \bar "|."
}

text = \lyricmode {
  \repeat unfold 7 { \skip 1 }
  Má -- lo ce -- ny ži -- vot má, když se všu -- de u -- mí -- rá,
  me -- če vlád -- nou, pla -- men zá -- ří nad svě -- tem.
  My však ne -- chcem na smrt jít, čer -- nou dý -- ku v_zá -- dech mít,
  hla -- sy na -- še le -- tí přes ně -- me -- ckou zem:
  Go home, A -- mi, A -- mi, go home,
  v_mí -- ru hle -- dej prá -- ci pro a -- tom!
  O -- tec Rýn, ten bu -- de rád, až mu při -- jdeš sbo -- hem dát,
  Lo -- re -- lei se bu -- de sa -- mým ště -- stím smát!
}

textB = \lyricmode {
  \repeat unfold 7 { \skip 1 }
  Was ist un -- ser Le -- ben wert, wenn al -- lein re -- giert das Schwert
  und die gan -- ze Welt zer -- fällt in to -- ten Sand.
  A -- ber das wird nicht ge -- scheh'n. Denn wir woll'n nicht un -- ter -- geh'n.
  Und so ru -- fen wir durch un -- ser deut -- sches Land.
  Go home, A -- mi, A -- mi, go home,
  spal -- te für den Frie -- den dein A -- tom.
  Sag: Good bye dem Va -- ter Rhein. Rühr nicht an sein Töch -- ter -- lein,
  Lo -- re -- lei, so lang du singst, wird Deutsch -- land sein!
}

accompaniment = \chordmode {
  f2 es | f1 |
  bes1 | es2 bes4 f:7 |
  bes2 c:7 | f2. f4:7 |
  bes1 | es2 bes |
  c2:7 f:7 | bes1 |
  bes2 es | bes1 |
  f2 bes4 c:7 | f2. f4:7 |
  bes1 | es2 bes |
  c2:7 f:7 | bes1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
