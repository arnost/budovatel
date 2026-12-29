\version "2.24.0"
\header {
        title = "Do boje za mír"
        composer = "S. Obretenov"
        poet = "český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 163–165. Tisk: sólo (basový klíč) a čtyřhlasý
% smíšený sbor s akordovými značkami. Zde jen nápěv: sólo, ve sborových úsecích soprán.
% V závěrečném úseku zpívá sólo „Náš boj za mír… navždy v rodný svaz“ a sbor do něj vstupuje
% útržky refrénu („Náš boj za mír svobodné země spjal v rodný svaz…“) – zapsáno jen sólo.
% D. C.: po 2. sloce a refrénu (s textem „Vždy dál za mír…“) se zpívá Konec. Text 2. sloky
% pro závěrečný sólový úsek tisk neuvádí. V MIDI se píseň po D. C. opakuje a končí Koncem.

vPick = {
        \clef bass \key a \minor \time 4/4 \tempo "Pochodem" 4=112
        r2 r4 e8. d16 |
}

vBody = {
        c4 b,8. c16 d4 c8. d16 |
        e4 a,4 r4 e8. f16 |
        g4 g8. g16 a4 g8. f16 |
        e2 r4 d8. f16 |
        a4 g8. f16 e4 a8. b16 |
        c'4 a4 r4 a8. a16 |
        d'4 d'8. d'16 c'4 b8. b16 |
        a2 r4 d8. f16 |
        a4 g8. f16 e4 a8. b16 |
        c'4 a4 r4 a8. a16 |
        d'4 d'8. d'16 c'4 b8. b16 |
        a2. \clef treble \tag #'layout { \mark \markup { \small "Sbor" } } e'4 \bar "||" \key a \major
}

refr = {
        b'2. cis''4 | e''2. b'8. d''16 |
        fis''4 e''8. d''16 cis''4 cis''8. d''16 | e''2. fis'4 |
        cis''2. d''4 | fis''2. b'8. d''16 |
        fis''4 e''8. d''16 cis''4 d''8. d''16 | cis''2.
}

sec = {
        \clef bass \tag #'layout { \mark \markup { \small "Sólo" } } e4 |
        b2. a4 | cis'2. b8. b16 | e2 e4 e4 |
        cis'4 cis'8. b16 a4 fis4 | cis'2. b4 | d'2. b8. b16 | e2 e4 e4 |
        a4 e8. e16 a4
}

konec = {
        \clef treble fis''4 | a''2. d''4 | e''2.
}

melody = {
        \vPick \vBody \refr \sec
        \bar "||" \mark \markup { \small \italic "D. C. – Konec" }
        \konec \bar "|."
}

melodyMidi = {
        \vPick \vBody \refr \sec e8. d16 | \vBody \refr \sec \konec
}

text = \lyricmode {
Žád -- ný žhář ať už se ne -- od -- vá -- ží
u -- vrh -- nout do no -- vých vá -- lek svět!
Za -- ra -- žen byl by sta -- lin -- skou strá -- ží,
zá -- hu -- bou sti -- žen sám byl by hned!
Za -- ra -- žen byl by sta -- lin -- skou strá -- ží,
zá -- hu -- bou sti -- žen sám byl by hned!
Náš boj za mír svo -- bod -- né ze -- mě spjal v~rod -- ný svaz!
Náš boj za mír, boj za bu -- dou -- cí svět pl -- ný krás!
Náš boj za mír svo -- bod -- né ze -- mě spjal na -- vždy v~rod -- ný svaz!
Za mír svo -- bod -- né ze -- mě náš boj za mír!
}

textII = \lyricmode {
Ten, kdo rád ví -- dá čer -- ván -- ků zá -- ři,
sví -- tí -- cí do všech vsí, do všech měst,
vá -- leč -- ným žhá -- řům úk -- la -- dy zma -- ří
a za mír zdvih -- ne svou tvr -- dou pěst!
vá -- leč -- ným žhá -- řům úk -- la -- dy zma -- ří
a za mír zdvih -- ne svou tvr -- dou pěst!
Vždy dál za mír svo -- bod -- ných ze -- mí jde rod -- ný svaz,
vždy dál za mír ces -- tou v~bu -- dou -- cí svět pl -- ný krás,
\repeat unfold 26 { \skip 1 }
vždy dál za mír!
}

cPick = \chordmode { s2. a4:m }
cBody = \chordmode {
        a2:m d:m | a1:m | c2 g:7 | c1 | g2:7 c | f1 | d2:m a4:m e:7 |
        a2.:m d4:m | d4:m g:7 c a:m | f1 | d2:m a4:m e:7 | a1:m
}
cRefr = \chordmode { e2. a4 | a2. e4:7 | e2:7 a | a1 | fis2. b4:m | b2.:m e4 | e2 a4 e:7 | a2. }
cSec = \chordmode { a4 | e2. a4 | a2. e4:7 | e2:7 a | a1 | fis1 | b1:m | e1:7 | a2. }
cKonec = \chordmode { d4 | d1 | a2. }

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              { \cPick \cBody \cRefr \cSec \cKonec }
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames { \cPick \cBody \cRefr \cSec a4 \cBody \cRefr \cSec \cKonec }
          \new Voice { \removeWithTag #'layout \melodyMidi }
        >>
        \midi { }
}
