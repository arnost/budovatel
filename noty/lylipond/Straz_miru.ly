\version "2.24.0"
\header {
        title = "Stráž míru"
        composer = "A. Karastojanov"
        poet = "A. R. Ralin, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 166–167. Tisk je čtyřhlasá úprava pro smíšený sbor
% s akordovými značkami; zde jen horní hlas. Po 2. a 3. sloce se opakuje refrén.

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=112
        d4 d8. d16 d4 d8. d16 | a'2 g2 | f4 f8. e16 g4 g8. g16 | d2. r4 |
        f4 f8. f16 f4 f8. a16 | c2 d2 | g,4 g8. g16 c4 c8. c16 | a2. r4 \bar "||"
        \mark \markup { \small "Refrén" }
        f'2 f4. d8 | e4 c8. d16 e4 c4 | d2 d4. bes8 | c4 a8. bes16 c2 |
        f,4 f8. f16 bes4 a8. g16 | c4 a2( c4) | d4 d8. d16 cis4 d8. d16 | e1 |
        f2 f4. d8 | e4 c8. d16 e4 c4 | d2 d4. b8 | c4 a8. bes16 c2 |
        f,4 f8. f16 bes4 a8. g16 | c4 a2( c4) | d4 bes8. d16 e4 d8. c16 | f2~ f4 r4 \bar "|."
}

text = \lyricmode {
Po -- zdvih -- ni če -- lo své k~vý -- ším,
Bal -- ká -- ne svo -- bo -- dný náš!
Bdě -- lou buď hlíd -- kou, jež sly -- ší
bu -- dou -- cnost, je -- jíž je stráž!
Nás Di -- mi -- trov smě -- le ří -- dí
sta -- lin -- skou ces -- tou vždy vpřed,
sta -- teč -- ně s~ví -- těz -- nou pří -- dí
do -- plu -- jem v~krás -- něj -- ší svět!
V~bě -- dách a v~bou -- ři, jež hří -- má,
nás ne -- zdr -- ží žád -- ný vír,
náš pra -- por Čer -- ven -- kov tří -- má
v~zá -- pa -- se o věč -- ný mír!
}

textII = \lyricmode {
Když ne -- pří -- tel voj -- sky svý -- mi
přes mo -- ře na -- pad -- ne nás,
bal -- kán -- ský lev hned se vzpří -- mí,
vši -- chni se po -- zdvih -- nem vráz!
}

textIII = \lyricmode {
Bdě -- lou buď hlíd -- kou, jež sly -- ší
bu -- dou -- cnost, je -- jíž je stráž,
mír chraň nám, jímž li -- dé dý -- ší,
Bal -- ká -- ne svo -- bod -- ný náš!
}

accompaniment = \chordmode {
        d1:m | d2:m g:m | d2:m g:m | d1:m |
        f1 | f2 d:m | g2:m c | f2. a4:7 |
        d1:m | a1:m | d2 g:m | c4 f f2:7 |
        bes2 bes:m | f1 | d2:m a:7 | e2 a |
        d1:m | a1:m | d2 g:7 | c2 f:7 |
        bes2 bes:m | f1 | bes2 c:7 | f1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
