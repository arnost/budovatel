\version "2.24.0"
\header {
        title = "Buď zdráva naše země!"
        composer = "Jiří Srnka"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 140–141. Tisk je bez předznamenání
% (začátek „f moll“, refrén F dur), posuvky jsou psané u not. Takty na konci frází
% refrénu („tou.“, „chcem,“, „dnem.“) mají v tisku jen tři osminy (x4 r8, další takt
% začíná osminovou pomlkou) – zachováno.

kratky = \set Timing.measureLength = #(ly:make-moment 3/8)
normalni = \set Timing.measureLength = #(ly:make-moment 2/4)

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo 4=104
        \autoBeamOff
  f4 f8. g16 | as4 f | g8. f16 e8. g16 | f4 c |
  as4 as8. bes16 | c'4. as8 | bes8. as16 g8. bes16 | as4 r |
  c'4 c'8. c'16 | bes4 r8 g | bes8 bes as g | as8 f r4 |
  des'4 c'8. bes16 | as4 r8 f | c'8 c' bes as | \kratky g4 r8 \bar "||"
  \normalni r8^\markup { \small "Refrén" } c' d' c' | a4. f8 | bes8. d'16 f'8 d' | c'4 a |
  r8 c' d' c' | a4. f8 | d'8. c'16 bes8. a16 | \kratky g4 r8 |
  \normalni r8 c' d' c' | a4. f8 | bes8. d'16 f'8 d' | c'4 a |
  r8 f' e' d' | c'4. a8 | c'8. a16 g8 bes | \kratky a4 r8 |
  \normalni r8 f' e' d' | c'4. a8 | c'8. a16 g8. a16 | f4 r | R2 \bar "||"
  d'4 d'8. d'16 | bes4 d' | c'2 | a2 | d'4. c'8 | bes4 a | a4 g | R2 |
  g4 g8. a16 | bes4 d' | c'2 | f'4. a8 | c'4. c'8 | bes4 g | g4 f | R2 |
  d'4 d'8. d'16 | bes4 d' | c'2 | a2 | d'4. c'8 | bes4 a | a4 g | R2 |
  \repeat volta 2 {
    g4 g8. a16 | bes4 r | a4 a8. bes16 | c'4 r |
    d'4 f'8. d'16 | c'4 bes | a4 g | f4 r |
  }
}

text = \lyricmode {
\set stanza = "1."
Buď zdrá -- va ze -- mě ú -- smě -- vů a mlá -- dí,
buď vě -- čně zdrá -- va pro bu -- dou -- cnost svou.
Na lá -- nech tvých ať zla -- tě po -- le kve -- tou,
ti -- sí -- ce měst ať li -- dem vy -- ros -- tou.
Buď zdrá -- va nám a vzkvé -- tej v_na -- šem dí -- le,
vším, co je krá -- sné o -- zdo -- bit tě chcem,
kam o -- ko hlé -- dne, všu -- de to -- lik pí -- le,
nám k_prá -- ci dá sport sí -- lu kaž -- dým dnem.
Nám k_prá -- ci dá sport sí -- lu kaž -- dým dnem.
S_vo -- já -- ky mí -- ru chrá -- ní spor -- to -- vec vždy tvůj klid,
a má jen je -- dno přá -- ní pro zítř -- ky tvé ti slou -- žit.
S_vo -- já -- ky mí -- ru chrá -- ní spor -- to -- vec vždy tvůj klid.
Buď zdrá -- va nám! Buď zdrá -- va nám!
Ště -- stím je v_té -- hle ze -- mi žít.
}

textB = \lyricmode {
\set stanza = "2."
Že mlád -- nem spor -- tem dá -- me víc i prá -- ce,
do -- ká -- zal dáv -- no nám so -- vět -- ský vzor.
Náš při -- jmi slib, ty rod -- ná, dra -- há ze -- mě:
Chcem slá -- vu tvou poz -- ved -- nout nad ob -- zor.
}

accompaniment = \chordmode {
  f2:m | f2:m | c2:7 | f2:m |
  f2:m | f2:m | es2:7 | as2 |
  as2 | c2:7 | c2:7 | f2:m |
  bes2:m | f2:m | f2:m | c4.:7 |
  c2:7 | f2 | bes2 | f2 |
  f2 | d2:m | g2:m | c4.:7 |
  c2:7 | f2 | bes2 | f2 |
  d4:m g:7 | f2 | c2:7 | a4.:7 |
  d4:m g:7 | f2 | c2:7 | f2 | f2 |
  bes2 | bes2 | f2 | d2:m | g2:m | g2:m | c2:7 | c2:7 |
  c2:7 | c2:7 | f2 | d2:m7 | g2:m | c2:7 | f2 | f2 |
  bes2 | bes2 | f2 | d2:m | g2:m | g2:m | c2:7 | c2:7 |
  \repeat volta 2 {
    c2:7 | c2:7 | f4 f:7 | d2:7 |
    g2:m | g2:m | c2:7 | f2 |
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
