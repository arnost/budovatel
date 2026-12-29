\version "2.24.0"
\header {
        title = "Píseň mládeže"
        composer = "Isaak Dunajevskij"
        poet = "Michail Matusovskij, český text E. Augustin a I. Růžička"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 54–57. Sloka je v tisku pro smíšený sbor (S. A. T. B.), zde jen soprán;
% refrén zpívá sólo (v kánonu s tenory a basy), zde jen sólový hlas. Akordové značky tisk nemá.

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodovým tempem" 4=116
\repeat volta 3 {
r2 r4 r8. g16 | g4 fis8. a16 g8 r r8. g16 | g4 fis8. a16 g8 e4 f8 | g4 e'4~ e8 c a8. g16 |
g2 f4 r8. a16 | a4 gis8. b16 a8 r r8. a16 | a4 gis8. b16 a8 r a gis | b4 b~ b8 d b8. a16 |
a2 g8 r g4 | e'4 e8 e d4 d8. d16 | c4 b r e,4 | c'4 c8 c b4 b8. b16 |
a2~ a8 r a4 | c4 a8. b16 c4 a8 b | c4 b8. c16 d4 a8 c | b4 b8. b16 b4 a8. g16 |
c2~ c8 r c,4^"SOLO" \bar "||"
\key f \major \tempo "Energicky" \mark \markup \small \italic "Refrén"
c'2 a4 g | f2 e4 d | e4 e8. e16 e8 r r d8 | e4 e8. e16 e8 r c4 |
d'2 bes4 g | e2 d4 e | f4 f8. f16 f8 r r c8 | f4 f8. f16 f8 r f4 |
es'2 d4 c | a2 g4 f | d'2 c4 bes | f2. g4 |
a4 f8. g16 a4 f8. g16 | a4 f8. g16 a4 r | d4 r c r |
}
\alternative {
  { f,4 r r2 }
  { \key c \major f'2~ f8 r r4 \bar "|." }
}
}

text = \lyricmode {
Jdi za mír se bít, když ště -- stí chceš mít, pra -- por druž -- by nad ná -- mi vla -- je,
do prá -- ce se dej a v~my -- sli vždy měj: Sta -- lin o -- po -- ra ví -- těz -- ná je.
Druž -- bu ne -- sem bou -- ře -- mi, dý -- mem a s~ví -- rou ve ví -- těz -- ství jdem,
my o ště -- stí a o mír ne -- pro -- sí -- me, vždyť my sa -- mi si ho do -- bu -- dem.
Vždyť jen smě -- lá mlá -- dež má prav -- du jed -- nu a ví -- ru jed -- nu,
vždyť jen smě -- lá mlá -- dež má vů -- li jed -- nu a pí -- seň jed -- nu.
A pí -- seň ta le -- tí v~sil -- ných pří -- va -- lech, z~nás kaž -- dý jí ro -- zu -- mí v~ja -- zy -- cích všech:
Mír! Mír! Mír! Mír!
}

\score {
        <<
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
          \new Voice { \melody }
        >>
        \midi { }
}
