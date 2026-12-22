\version "2.24.0"
\header {
        title = "Chceme žít!"
        composer = "Jiří Pauer"
        poet = "podle O. Lavaty"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 68–69; jen melodie (1. hlas, tučně) a akordové značky.
% V refrénu je v tisku nad osnovou ještě drobnější osnova druhé skupiny („Chceme žít, milovat, nový svět budovat“)
% a v 1. voltě drobnější horní hlas (h'), obojí vynecháno. Ve 3. sloce je v 9. taktu místo čtvrťové noty f' dvakrát osminová f'
% („krá-lo-vé“); zde jsou obě slabiky pod jednou notou.

melody = \fixed c {
        \clef treble
        \time 4/4 \key f \major \tempo "Rázně" 4=116
        \autoBeamOff
  r2 f''4->\f r4 | r2 d''4-> r4 | r2 b'4-> r4 |
  r2 r4 c'8\mf c'8 \bar "||"
  c'2 f'4\< g'8 g'8\! | a'2 c''4 r4 | g'8 a'8 g'8 f'8 e'4 g'4 | c'4 r4 r4 c'8 c'8 |
  c'2 f'4\< g'8 g'8\! | a'2 c''4 r4 | g'8 a'8 g'8 f'8 e'4 g'4 | f'4 r4 r4 f'8 f'8 |
  \repeat volta 2 {
    d''2.\f d''8 d''8 | c''4 r4 r4 d'8 d'8 | g'4 r4 r4 bes'8 bes'8 |
    a'4 r4 r4 c'8\mf c'8 | c'2 f'4\< g'8 g'8\! |
  }
  \alternative {
    { a'4 c''4 r4 r4 | g'8\f a'8 g'8 f'8 e'4 c'4 | f'4 r4 r4 f'8 f'8 | }
    { a'4\< c''4\! r4 e''8\ff d''8 | c''4 a'4 g'4 g'4 | f'4 r4 r2 \bar "|." }
  }
}

text = \lyricmode {
Hej! Hej! Hej!
\set stanza = "1."
Be -- ze stra -- chu, lží a frá -- zí, bez mě -- šťá -- cké po -- ho -- dy.
Bez všech a -- to -- mo -- vých hrá -- zí me -- zi stá -- ty, ná -- ro -- dy.
\set stanza = "1.–4."
Chce -- me žít, mi -- lo -- vat, no -- vý svět bu -- do -- vat.
Čer -- ní, bí -- lí, hně -- dí, žlu -- tí, za mír mu -- sí bo -- jo -- vat. Chce -- me
žlu -- tí, za mír mu -- sí bo -- jo -- vat.
}

textB = \lyricmode {
\skip 1 \skip 1 \skip 1
\set stanza = "2."
To -- vár -- na i po -- le če -- ká, až je vzbu -- dí prá -- ce zpěv.
Sta -- rým stro -- jům pro člo -- vě -- ka za -- půj -- čí -- me mla -- dou krev.
}

textC = \lyricmode {
\skip 1 \skip 1 \skip 1
\set stanza = "3."
Dnes už ví -- me, že jen prá -- ce tvo -- ří z_li -- dí hr -- di -- ny.
Ne už krá -- lo~vé, di -- ktá -- to -- ři, mlá -- dež tvo -- ří dě -- ji -- ny.
}

textD = \lyricmode {
\skip 1 \skip 1 \skip 1
\set stanza = "4."
Pojď -- te s_ná -- mi do u -- li -- ce, v_před -- ků sto -- pách ka -- men -- ných.
Mla -- dé dá -- me re -- pu -- bli -- ce šťast -- ných li -- dí no -- vý smích.
}

accompaniment = \chordmode {
  f1 | d1 | b1 | c1 |
  f1 | f1 | g2:m7 c2:7 | c1:7 |
  f1 | f1 | g2:m7 c2:7 | f1 |
  \repeat volta 2 {
    bes1 | f1 | g1:m | a2:7 c2:7 | f1 |
  }
  \alternative {
    { f2 fis4:dim d4:7 | g2:7 c2:7 | f1 | }
    { f2. e4:7 | a4:m d4:m g4:m c4:7 | f1 | }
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
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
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
