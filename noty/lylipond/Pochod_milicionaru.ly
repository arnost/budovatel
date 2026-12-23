\version "2.24.0"
\header {
        title = "Pochod milicionářů"
        composer = "Vladimír Sadovec"
        poet = "E. Prkno"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 125–126 (tempo neuvedeno). V refrénu
% je v tisku dvojhlas, zde jen horní (melodický) hlas; závěrečné „Gottwald!“ je v tisku
% zapsáno křížkovými hlavičkami (volání).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key bes \major \tempo 4=116
        \autoBeamOff
  bes4 bes8 bes d'4 bes | g4 g8 g bes4 g | a4 d8. d16 e4 fis | g4 a bes r |
  bes4 bes8 bes d'4 bes | g4 g8 g es'4 c' | d'4 bes8. bes16 c'4 f8. f16 |
  bes4 r r8^\markup { \small "Refrén" } f f f \bar "||"
  bes4 bes c' c' | d'4 bes r8 bes bes bes | g4. g8 bes bes a g | d'2 r8 d' d' d' |
  es'4 r8 es' d'4 c' | bes4 d'2 r8 f | g4 r8 g a4 r8 a | d'4 r r8 d' d' d' |
  es'4 r8 es' d'4 c' | bes4 d'2 r8 f | g4 r8 g a4 r8 a |
  \tag #'layout { bes8 r \xNote bes4 \xNote bes8 r r4 }
  \tag #'midi { bes8 r r4 r2 } \bar "|."
}

text = \lyricmode {
\set stanza = "1."
My poz -- na -- li jsme nou -- zi a bí -- du,
my poz -- na -- li jsme, co je hlad,
z_nás pro -- to kaž -- dý za prá -- va li -- du
je při -- pra -- ven bo -- jo -- vat.
Ná -- ro -- da ú -- der -- nou jsme pě -- stí,
jsme dla -- ní, z_níž vy -- rů -- stá no -- vý řád,
nás ve -- de v_boj za lid -- ské ště -- stí
Gott -- wald, Gott -- wald, Gott -- wald,
nás ve -- de v_boj za lid -- ské ště -- stí
Gott -- wald, Gott -- wald, Gott -- wald, Gott -- wald!
}

textB = \lyricmode {
\set stanza = "2."
Jsme prv -- ní v_bo -- ji, jsme prv -- ní v_prá -- ci,
chrá -- ní -- me měs -- ta, ves -- ni -- ce,
jen ať ne -- zkou -- ší zá -- keř -- ní zrád -- ci
hněv li -- do -- vé mi -- li -- ce!
}

textC = \lyricmode {
\set stanza = "3."
Zby -- stře -- me zrak a své sraž -- me řa -- dy,
boj do -- sud ko -- lem ne -- u -- stal,
tříd -- ní ne -- pří -- tel plí -- ží se vša -- dy,
na strá -- ži své stůj -- me dál!
}

accompaniment = \chordmode {
bes1 | g1:m | d1:7 | g4:m d:7 g2:m |
g1:m | es2 c:m | bes2 f | bes1 |
bes2 f | bes1 | es1 | d1 |
c2:m g4:7 c:m | bes1 | es2 f:7 | bes2 b:dim7 |
c2:m g4:7 c:m | bes1 | c2 f:7 | bes1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
