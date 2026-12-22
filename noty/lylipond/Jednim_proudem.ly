\version "2.24.0"
\header {
        title = "Jedním proudem"
        composer = "F. A. Tichý"
        poet = "Jan Korda"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 76–77; jen melodie (1. hlas, tučně) a akordové značky.
% Předehra a výplně bez textu (triolové akordy) jsou zapsány horním hlasem sazby.

melody = \fixed c {
        \clef treble
        \time 2/2 \key bes \major \tempo "Pochodem" 2=60
        \autoBeamOff
  f'4\f r8 f'8 \tuplet 3/2 { f'4 d'4 f'4 } | bes'2 f'2 |
  d''4 r8 d''8 \tuplet 3/2 { d''4 bes'4 d''4 } | f''4 r4 d'4 es'4 |
  \repeat volta 2 {
    f'2 f'2~ | f'4 r4 g'4 a'4 | bes'1~ | bes'4 r4 c''4 d''4 | es''2 d''2 |
    c''2 bes'2 | c''1~ | c''4 r4 d''4 es''4 | f''1~ | f''4 r4 d''4 c''4 |
    bes'1~ | bes'4 r4 c''4 d''4 | es''2 d''2 | c''2 bes'2 | c''1~ |
    c''4 r4 f'4 f'4 | bes'1 | f'1 | g'1~ | g'4 r4 g'4 g'4 |
    c''1 | g'1 | a'2. r4 | r2 d'4 es'4 | f'2 f'2~ | f'4 r4 g'4 a'4 |
    bes'1~ | bes'4 r4 c''4 d''4 | es''2 d''2 | c''2 d''2 |
    bes'2 \tuplet 3/2 { c''4 c''4 es''4 } | d''4 r4 g'4 as'4 \bar "||"
    \key es \major
    bes'2 bes'2~ | bes'4 r4 c''4 d''4 | es''2 es''2~ | es''4 r4 d''4. c''8 | bes'2 as'4 g'4 |
    as'2 g'4 f'4 | bes'1~ | bes'4 r4 g'4 as'4 | bes'2 bes'2 | r2 c''4 d''4 |
    es''2 es''2 | r2 d''4. c''8 | f''2 d''2 | c''2 a'2 | bes'2 \tuplet 3/2 { es''4 es''4 es''4 } |
    d''4 r4 bes'4 b'4 | es''2 es''2 | c''2 es''2 | g''1~ | g''4 g'4 g'4 g'4 |
    es''2 d''2 | c''2 d''2 | bes'2 \tuplet 3/2 { c''4 c''4 es''4 } | d''4 r4 g'4 as'4 | bes'2 bes'2~ |
    bes'4 r4 c''4 d''4 | es''2 es''2~ | es''4 r4 d''4 c''4 | bes'2 as'4 g'4 | as'2 g'4 f'4 |
  }
  \alternative {
    { es'2 \tuplet 3/2 { c''4 c''4 c''4 } | es''4 r4 d'4 es'4 \grace { \key bes \major s16 } }
    { \key es \major es'2\ff \tuplet 3/2 { c''4 c''4 c''4 } | es''4 r4 es''4->\sfz r4\fermata \bar "|." }
  }
}

text = \lyricmode {
\repeat unfold 13 { \skip 1 }
\set stanza = "1."
Jak loď v_bou -- ři __ ztra -- ce -- ná __ tr -- pě -- la vlast mi -- le -- ná. __
O -- ce -- án, __ bou -- ří hnán, __ na ko -- nec byl pře -- ko -- nán. __
Po dnech zmí -- tá -- ní __ při -- šlo sví -- tá -- ní.
Slun -- ce sví -- tí __ teď pro nás, __ vol -- ně dý -- chá ná -- rod zas.
\skip 1 \skip 1 \skip 1 \skip 1
\set stanza = "1. 2."
Jde -- me vši -- chni __ jed -- ním prou -- dem, __ věr -- ni svým slo -- van -- ským dě -- ji -- nám. __
V_jed -- nom ši -- ku na -- še sí -- la, ni -- kdo ne -- smí jí -- ti sám.
\skip 1 \skip 1 \skip 1 \skip 1
Vztyč -- me pra -- por ví -- těz -- ství, __ zí -- tra ať ce -- lý svět to zví,
\skip 1 \skip 1 \skip 1 \skip 1
že jdem vši -- chni __ jed -- ním prou -- dem, __ sme -- tem vše to, co jde pro -- ti nám.
\skip 1 \skip 1 \skip 1 \skip 1
\set stanza = "2." Na -- še
nám.
}

textB = \lyricmode {
\repeat unfold 15 { \skip 1 }
\set stanza = "2."
krás -- ná __ čes -- ká zem, __ pa -- tří věr -- ným Če -- chům všem. __
Bu -- de žít, __ věč -- ně žít, __ ni -- kdo nám ji ne -- smí vzít. __
Kdo by chtěl ji brát, __ měl by vě -- dět snad,
že ji chrá -- ní __ zas no -- ví __ bo -- jov -- ní -- ci Žiž -- ko -- vi.
}

accompaniment = \chordmode {
  bes1 | bes1 | c1:7 | f1:7 |
  \repeat volta 2 {
    bes2 b2:dim | f1:7 | bes1 | bes2 c4:m g4:7 | c2:m g2:7 |
    es1:6 | f1:7 | f1:7 | bes1 | bes2 d2 |
    g1:m | g2:m es4:6 g4:7 | c2:m g2:7 | es1:6 | f1:7 |
    f1:7 | bes1 | bes1 | es1 | g1:7 |
    c1 | c1:7 | f1:7 | f1:7 | bes2 b2:dim | c1:7 |
    bes1 | bes2 c4:m g4:7 | c2:m g2:7 | es2:6 f2:7 |
    bes1 | bes1:7 |
    es1 | es1 | as1 | as2 a2:dim | bes2:6 c2:7 |
    f2:m7 bes2 | g2:6 f2:m7 | bes1 | es1 | es1 |
    as1 | as2 c2:7 | f1/c | f1:7 | bes1 |
    bes2 es2:7 | as1 | as1 | es1 | es4 g2.:7 |
    c2:m g2:7 | es2:6 f2:7 | bes1 | bes1:7 | es1 |
    es1 | as1 | as2 a2:dim | bes2/f c2:7 | f2:m bes2:7 |
  }
  \alternative {
    { es2 as2 | es1 | }
    { es2 as2 | es1 | }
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
