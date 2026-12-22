\version "2.24.0"
\header {
        title = "Údernická"
        composer = "Jan Seidel"
        poet = "Jarmil Sekera"
        arranger = "úprava Lad. Vachulka"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 84–85 (smíšený sbor S A T B, tisk bez předznamenání);
% jen melodie (soprán) a akordové značky. V úvodu ostatní hlasy zpívají „hoj a hoj a hoj“ v šestnáctinách.
% V 9. a 10. taktu zpěvu je nad osnovou vokalíza „a“; slabiky jsou zde rozloženy pod trioly podle tisku jen přibližně.
% Forma: úvod (od znaku segno do Fine) – sloka – D. S. al Fine; MIDI hraje úvod, sloku a znovu úvod.

intro = \fixed c {
  d''8 r8 r4 d''8 r8 r4 | es''8 r8 r4 d''8 r8 r4 | es''8 r8 r4 bes'8 r8 r4 |
  c''8 r16 f'16 f'8 r16 f'16 bes'8 r8 r4 |
}

verse = \fixed c {
  f'4 d'8. f'16 g'4 f'4 | bes'4 f'8. d'16 g'4 f'4 |
  bes'8. bes'16 a'8 g'8 f'8 g'8 f'8 es'8 | d'4 f'4 c'4 r4 |
  f'4 d'8. f'16 g'4 f'4 | bes'4 f'8. d'16 g'4 f'4 |
  bes'8. bes'16 a'8 g'8 f'8 g'8 f'8 es'8 | d'4 f'4 bes'4 r4 |
  \tuplet 3/2 { c''8 a'8 f'8 } c'4. d'8 c'4 | \tuplet 3/2 { c''8 a'8 f'8 } c'4. d'8 c'4 |
  f'8 f'8 e'8 f'8 g'8 g'8 f'8 g'8 | a'4 c''4 g'2 |
  d''4 c''8 bes'8 c''4 a'4 | bes'4 a'8 g'8 a'4 f'4 |
  bes'8 bes'8 a'8 g'8 c''8 a'8 g'8 f'8 | bes'4 g'4 c''4 r4 |
  bes'8 bes'8 a'8 g'8 c''8 a'8 g'8 f'8 | bes'4 g'4 f'4 r4 |
}

melody = \fixed c {
        \clef treble
        \time 4/4 \key c \major \tempo "Živě" 4=120
        \autoBeamOff
  \mark \markup { \musicglyph "scripts.segno" }
  \intro
  \tag #'layout { \bar "||" \mark \markup { \small \italic "Fine" } }
  \verse
  \tag #'layout { \bar "||" \mark \markup { \small \italic "D. S. al Fine" } }
  \tag #'midi { \intro \bar "|." }
}

text = \lyricmode {
Hoj, hoj, hoj, hoj, hoj, hoj, hoj a hoj a hoj.
\set stanza = "1."
Hoj, ú -- der -- ní -- ci, hoj, ú -- der -- ní -- ci, hoj, ti ma -- jí pod če -- pi -- cí, ví -- me to!
Když da -- jí slo -- vo, své chlap -- ské slo -- vo, sta -- rou dři -- nu pra -- cí no -- vou vy -- me -- tou.
Ví -- tě -- _ zí v_bo -- ji, hoj, vel -- _ kém bo -- ji, ne -- chat nor -- mu na po -- ko -- ji to zas ne!
Kdo vě -- řit ne -- chce, tak ať si ne -- chce, je -- ště v_prv -- ní pě -- ti -- let -- ce u -- žas -- ne,
je -- ště v_prv -- ní pě -- ti -- let -- ce u -- žas -- ne!
}

textB = \lyricmode {
\repeat unfold 11 { \skip 1 }
\set stanza = "2."
Hoj, ú -- der -- ní -- ci, hoj, ú -- der -- ní -- ci, uč -- te pra -- cí ne -- vě -- ří -- cí To -- má -- še,
jak se to dě -- lá, hoj, a -- by zně -- la, co nej -- dří -- ve ze -- mě ce -- lá po na -- šem!
Zmáčk -- ně -- _ te prá -- ci, svou vel -- _ kou prá -- ci, ať po ze -- mi za -- bu -- rá -- cí ví -- těz -- ná,
a kuj -- te no -- vý, hoj, ži -- vot no -- vý, ať chla -- pí -- ky Gott -- wal -- do -- vy kaž -- dý zná,
ať chla -- pí -- ky Gott -- wal -- do -- vy kaž -- dý zná!
}

textC = \lyricmode {
\repeat unfold 11 { \skip 1 }
\set stanza = "3."
Hoj, ú -- der -- ní -- ci, hoj, ú -- der -- ní -- ci, má -- te mě -- síc po mě -- sí -- ci ví -- ce sil.
Do va -- ší řa -- dy, hoj, pev -- né řa -- dy, pra -- cí jdem a do -- hro -- ma -- dy ve -- zmem cíl!
Na na -- _ ší ce -- stě, hoj, slav -- _ né ce -- stě hu -- kot stro -- jů pě -- ti -- let -- ce cho -- rál dá!
Ať štěs -- tím dý -- chá, hoj, re -- pu -- bli -- ka, ve -- li -- ké -- ho ú -- der -- ní -- ka Gott -- wal -- da,
ve -- li -- ké -- ho ú -- der -- ní -- ka Gott -- wal -- da!
}

introChords = \chordmode {
  f2 g2:m7 | c2:m7 bes2 | c2:m g2:m | f2. bes4 |
}

accompaniment = \chordmode {
  \introChords
  bes4 b4:dim c4:m f4 | bes2 c4:m f4 |
  bes4 es4 bes4 fis4:dim | g4:m bes4 f2 |
  bes4 b4:dim f2:7 | bes4 es4 g4:dim f4:7 |
  es2 bes4 es4 | bes4 f4 bes2 |
  c1 | c1 |
  d2:m g2:m | f4 a4:m g4:m c4 |
  g4:m a8:m g8:m c4 f4 | g4:m7 c4:7 a4 d4:m |
  g4:m7 c4:7 f4 c8:m d8:m | g4:m c4:7 d2:7 |
  c4:7 g4:m c4 a8:7 d8:m | g4:m c4:7 f2 |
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
          \new ChordNames { \accompaniment \introChords }
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
