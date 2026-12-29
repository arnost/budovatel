\version "2.24.0"
\header {
        title = "Píseň míru a družby"
        composer = "V. Šainskij a Michail Jordanskij"
        poet = "M. Lisjanskij, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 15–17.
% Poslední takt má v tisku f2~ f4 r8 r4 (o osminu víc); zapsáno f2~ f8 r8 r4 jako na koncích ostatních frází.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \minor \tempo "Pochodem" 4=112
        \autoBeamOff
  a4 a2 bes8. a16 | g4 g8. fis16 g4 a8 r8 |
  f4 f2 g8. f16 | e4 e8. dis16 e4 f8 r8 |
  d4 f8. g16 a4 f4 | bes2~ bes8 r8 r4 |
  c4 e8. f16 g4 e4 | a2~ a8 r8 r4 |
  c'4 c'2 d'8. c'16 | bes4 bes8. a16 bes4 c'8 r8 |
  a4 a2 bes8. a16 | g4 g8. fis16 g4 a8 r8 |
  d4 e4 f4 g4 | a4 bes4 c'4 a4 |
  d'8. d'16 d'2 e4 | a2~ a8 r8 a8. g16 |
  f8 r8 a8. g16 f8 r8 a8. g16 | f4 a8. c'16 f'2 |
  e'8. e'16 e'2 c'4 | d'2~ d'8 r8 bes8. a16 |
  g8 r8 bes8. a16 g8 r8 bes8. a16 | g4 bes8. d'16 f'2 |
  e'8. e'16 e'2 d'4 | c'2~ c'8 r8 c'8. f16 |
  d'2. c'8. f16 | d'8. c'16 bes8. c'16 d'8 r8 d'8. b16 |
  e'2. d'8. b16 | e'8. d'16 cis'8. d'16 e'8 r8 bes8. a16 |
  g8 r8 bes8. a16 g8 r8 bes8. a16 | g4 bes8. d'16 f'2 |
  f'8. f'16 f'2 c'4 | f'2~ f'8 r8 r4 \bar "|."
}

text = \lyricmode {
Ne -- za -- tmí již tem -- ný mrak slun -- ce,
ne -- zhu -- bí již svět bom -- bou škůd -- ce,
lid ne -- za -- po -- mí -- ná na lé -- ta vá -- leč -- ná.
V~pou -- tech věz -- nic svo -- bo -- da zra -- je,
pra -- por li -- du ví -- těz -- ně vla -- je,
bo -- jo -- vou a věč -- ně mla -- dou pí -- seň mí -- ru pěj!
Jde -- me vpřed, jde -- me vpřed, mo -- hut -- né ře -- ky proud,
v~srd -- ci svém jen žár, jde -- me vpřed, mla -- dost svou brá -- nit,
mír zba -- vit pout, jde -- me stá -- le dál!
Ve -- de nás vů -- le li -- dí poc -- ti -- vých,
jdem se bít za dě -- tí všech šťast -- ný smích,
roz -- kve -- te ví -- těz -- ný jar -- ní den bo -- ha -- týr,
vál -- ku zni -- čí mír!
}

accompaniment = \chordmode {
  d1:m | g2.:m a4:7 | d1:m | a1:7 |
  d1:m | g1:m | c1 | f1 |
  c2.:m d4:7 | g2.:m c4 | f2. d4:7 | g2.:m a4:7 |
  d2.:m c4:7 | f4 c4:7 f2 | d2.:m e4:7 | a2. c4 |
  f4 c4 f4 c4 | f1 | a2.:m c4 | g1:m |
  g4:m d4:7 g4:m d4 | g2:m bes2 | c1 | f2 f2:7 |
  bes2. f4 | bes2. d4:m | a2. d4:m | a2. d4 |
  g4:m d4 g4:m d4 | g2:m bes2 | bes2. c4:7 | f1 |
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
