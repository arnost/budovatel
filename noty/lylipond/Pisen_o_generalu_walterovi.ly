\version "2.24.0"
\header {
        title = "Píseň o generálu Walterovi"
        composer = "Henryk Swolkień"
        poet = "R. Stiller, český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 180–181. Tisk je dvoj- až trojhlasý,
% zde jen horní (melodický) hlas. Tisk začíná refrénem, sloka končí repeticí zpět na začátek.
% V taktu „te-sa-ly mu“ je v tisku oblouk e'–f', který by odporoval slabikám; vynechán.

melody = \fixed c {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=112
        \autoBeamOff
  \repeat volta 2 {
    c''4^\markup { \italic "Refrén" } c''8. c''16 c''4. bes'8 | a'4 a'8. a'16 a'4. g'8 |
    f'4 f'8. e'16 f'4 g'8. g'16 | a'4 bes' a' g'8 r8 |
    d''4 d''8. d''16 d''4. c''8 | bes'4 bes'8. bes'16 bes'4. a'8 |
    g'4 g'8. f'16 e'4 c' | f'4 c'8. c'16 f'4 g'8 r8 |
    a'4 a'8. a'16 f'8 d' r4 | bes'4 bes'8. bes'16 g'8 e' r4 |
    c''4 c''8. c''16 a'4 f'8. f'16 | d''4 c'' bes' g' |
    c''4 c''8. c''16 f''4. e''8 | d''4 d''8. c''16 bes'4 a' |
    g'4 g'8. f'16 e'8 c' r c' | f'4 g' a' bes' |
    c''4 c''8. c''16 f''4. e''8 | d''4 d''8. c''16 bes'4 a' |
    g'4 g'8. f'16 e'8 c' r c' | c''4 c'' a' f' \bar "||"
    d'4. e'8 f'4 e'8 d' | e'2 a'4 r8 a' |
    d'4.( e'8) f'4 g' | e'2 a'4 r |
    f'4. g'8 a'4 g'8 f' | e'4. f'8 g'4 r8 a' |
    f'2 d'4 r8 g' | c'2 c'4 r |
    f'4. g'8 a'4 g'8 f' | g'2 c''4 r8 c'' |
    bes'2 a'4 g' | a'4 e' r a'8 b' |
    c''2 bes'4 a' | g'4.( a'8) bes'4 r8 bes' |
    a'2 g'4 f' | c''4 c'' r2 |
  }
}

text = \lyricmode {
  Boj ja -- ko pla -- men, vždy -- cky a všu -- de
  za svo -- bo -- du ná -- ro -- dů a li -- dí,
  boj, kte -- rý byl a boj, kte -- rý bu -- de,
  boj, je -- hož zrád -- ce zrád -- cem je tří -- dy.
  Ro -- zu -- mem, pra -- cí ne -- bo i zbra -- ní
  k~bo -- ji jsme ho -- to -- vi od -- vě -- ké -- mu.
  Je -- den z~nás správ -- ně svo -- bo -- du brá -- nil:
  ge -- ne -- rál Wal -- ter, čest je -- ho jmé -- nu!
  Je -- den z~nás správ -- ně svo -- bo -- du brá -- nil:
  ge -- ne -- rál Wal -- ter, čest je -- ho jmé -- nu.
  \set stanza = "1."
  V~mlá -- dí žil v~že -- le -- zár -- nách, kde dřel je -- ho tá -- ta,
  oh -- ně u pe -- cí te -- sa -- ly mu du -- ši jak dlá -- ta,
  až jak z~o -- ce -- li by -- la, tak pev -- ná a čis -- tá,
  pře -- ce tá -- ta byl sle -- vač a so -- ci -- a -- lis -- ta.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    f2 c:7 | f2 c:7 | d4:m a:7 d2:m | f4 c:7 f c |
    bes1 | g2:m d | g2:m c:7 | f4 c:7 f c:7 |
    f2 bes | g2:m c | c2 f | bes4 f c2:7 |
    f4 c:7 f2 | bes4 d:m g2:m | c1:7 | f4 c:7 f c:7 |
    f4 c:7 f2 | bes4 d:m g2:m | c1:7 | c2:7 f |
    d1:m | a1:7 | d1:m | d1:m |
    f1 | c2:7 c4.:7 a8:7 | d2:m d4.:m g8:7 | c1 |
    f1 | c1:7 | g2:m d4 g:m | a1 |
    f2 c4:7 f | c1:7 | f1 | c1:7 |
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
