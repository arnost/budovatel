\version "2.24.0"
\header {
        title = "Pochod sovětské mládeže"
        composer = "Serafim Tulikov"
        poet = "Jevgenij Dolmatovskij, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 52–53. Refrén (sbor) je v tisku vícehlasý, zde jen horní (melodický) hlas.
% V posledním taktu je v tisku nad g' ještě g'' v závorce (horní hlas ad libitum); zde jen g'.

melody =  \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Radostně, energicky" 4=116
d4^"SOLO" d b'4. a8 | g8. d16 b8. c16 d2 | d4 g2 fis4 | e2. r4 |
e4 e c'4. b8 | a8. e16 c8. d16 e2 | fis4 g2 a4 | b2. r4 |
g4 g e'4. d8 | c8. g16 e8. f16 g2 | e4 e c'4. b8 | a8. e16 c8. d16 e2 |
e8. e16 fis8. b,16 g'2 | g8. g16 a8. d,16 b'2 | b8. a16 g8. a16 b4 g | d'2.~ d8 r \bar "||"
\mark \markup \small \italic "Refrén"
d2->^"SBOR" d4-> r8 d8-> | d2-> r | d4 b8. c16 d4 e | e4 a,2 r4 |
c2-> c4-> r8 c8-> | c2-> r | c4 a8. b16 c4 d | d4 g,2 r4 |
d'2-> d4-> r8 d8-> | d2-> r | b4 b8. c16 d4 c8. b16 | a4 e2 r4 |
c'8. b16 a8. b16 c2 | d8. c16 b8. c16 d2 | e8. c16 a8. c16 e4 d | g,2~ g8 r r4 \bar "|."
}

text = \lyricmode {
Pod zla -- tým my slun -- cem ži -- je -- me své druž -- né dny.
Vlas -- tí svou se hr -- dě pyš -- ní -- me i lás -- kou k~ní.
Vrou -- cí dík své vlas -- ti vzdá -- vá -- me, ot -- ví -- rá nám ces -- ty ne -- zná -- mé.
V~kra -- jích lí -- bez -- ných v~ze -- mi ot -- ců tvých, všu -- de dru -- hů tvých zní smích!
Náš cíl je mír! Ná -- ro -- dy pří -- sa -- ha -- jí.
Náš cíl je mír! Ať lá -- ny v~mí -- ru zra -- jí!
Náš cíl je mír! Pra -- po -- ry svo -- bo -- dy vla -- jí!
Jak má -- jo -- vý květ mlá -- dí vo -- lá svět, mlá -- dí krá -- čí ces -- tou vpřed!
}

accompaniment = \chordmode {
g1 | g1 | g2. b4:7 | c2. e4:7 |
a2:m a4.:m e8:7 | a1:m | d4:7 c2 d4 | g1 |
g1:7 | c1 | e1:7 | a1:m |
c4 b4:7 e2:m | e4:m d4 g2 | g2. a4:7 | d1 |
g2 b2:m | g1 | g2. e4:7 | a1:m |
d1:7 | a1:m | a2.:m d4 | g1 |
g2 b2:m | g1 | g2. e4:7 | a2:m a4:m e4 |
a2:m d2:7 | g1 | a2.:m d4 | g1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" {
             \autoBeamOff
             \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
             \melody }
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
