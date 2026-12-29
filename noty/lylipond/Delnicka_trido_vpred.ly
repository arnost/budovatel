\version "2.24.0"
\header {
        title = "Dělnická třído, vpřed"
        composer = "Asen Karastojanov"
        poet = "K. Maslarski, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 134–135. Tisk je čtyřhlasá sborová úprava;
% zde jen sopránový (melodický) hlas. Ozvěny mužských hlasů v refrénu („řád budujem,
% my svorně budujem“, „s vírou plamennou“) vynechány. Po 2. voltě Da Capo.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key aes \major \tempo "Pochodem" 4=112
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \partial 4 es8 es8 |
        c'4 bes8 aes8 | bes4 aes8 g8 | aes4 es4 | r4 aes8 aes8 |
        f4 f8 f8 | g4 g8 g8 | aes2~ | aes8 r8 es8 es8 |
        c'4 bes8 aes8 | bes4 aes8 g8 | aes4 es4 | r4 c'8 c'8 |
        bes4 bes8 bes8 | c'4 d'8 d'8 | es'2~ | es'8 r8 f'8 es'8 |
        \repeat volta 2 {
          des'8.^\markup { \italic "Refrén" } des'16 des'4~ | des'8 r8 es'8 des'8 | c'8. c'16 c'4~ | c'8 r8 des'8 c'8 |
          bes4 aes4 | g4 f4 | es8. es'16 es'4~ | es'8 r8 f'8 es'8 |
          des'8. des'16 des'4~ | des'8 r8 es'8 des'8 | c'8. c'16 c'4~ | c'8 r8 des'8 c'8 |
          bes4 bes8 bes8 | es'4 es'8 es'8 |
        }
        \alternative {
          { aes2~ | aes8 r8 f'8 es'8 | }
          { aes2~ | aes8 r8_\markup { \italic "Da Capo" } \bar "|." }
        }
}

text = \lyricmode {
V~to -- vár -- nách, na po -- lích ros -- te, sí -- lí
spo -- je -- ný, sta -- teč -- ný, děl -- ný lid. Smě -- le
vpřed stra -- na nás ve -- de k~cí -- li, šťast -- něj --
ší ži -- vot svůj chce -- me mít! No -- vý
řád i zem svor -- ně bu -- du -- jem, na -- še
dí -- lo ros -- te stá -- le výš. S~ví -- rou
pla -- men -- nou smě -- le krá -- čí -- me s~te -- bou,
děl -- nic -- ká tří -- do, vždy vpřed! No -- vý vpřed!
}

accompaniment = \chordmode {
        \partial 4 s4 |
        aes2 | es2 | aes2 | aes2 |
        des2 | es2:7 | aes2 | aes2 |
        aes2 | es2 | aes2 | aes2 |
        es2 | aes4 bes4:7 | es2 | es4 f4:7 |
        \repeat volta 2 {
          bes2:m | bes4:m es4 | aes2 | aes4 bes4:m |
          bes4:m bes4 | es4 bes4:7 | es2 | es2 |
          bes2:m | bes2:m | aes2 | aes2 |
          es2 | es2 |
        }
        \alternative {
          { aes2 | aes4 f4:7 | }
          { aes2 | aes4 }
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
