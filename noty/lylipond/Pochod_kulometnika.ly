\version "2.24.0"
\header {
        title = "Pochod kulometníka"
        composer = "T. Popov"
        poet = "T. Popov, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 160–162. Tisk je dvojhlas (horní osnova dvojhlasá,
% dolní jednohlasá) bez akordových značek; zde jen nápěv: horní hlas, jen v t. 13–16 („Ty milovaná,
% pro tvé blaho žijem“) hlas dolní osnovy, který tam nese nápěv (horní hlas tam zpívá na dobách
% opakované akordy „Ty milovaná, v kolébku daná, za tebe, vlasti, dáme život“).
% V t. 2 je v tisku (v obou osnovách) první čtvrťová nota bez tečky, takt by měl jen 7/8; opraveno na čtvrťovou s tečkou.
% D. C. al Fine: v MIDI se po triu opakuje začátek až po Fine.

pick = \relative c' { d8 }

partA = \relative c' {
        g'4. fis8 e8. fis16 g8. a16 | b4. a8 g8. a16 b8. c16 |
        d4. d8 d4. d8 | d4 d,8. d16 d4 d'8. c16 |
        \repeat volta 2 {
          b4 b8. a16 g4 a8. b16 | c4 a4 r4 c8. b16 |
          a4 a8. g16 fis4 g8. a16 | b2 r4 g8. g16 |
          e'4 e8. d16 c4 b8. c16 | d4 d8. c16 b4 c8. b16 |
          a4. a8 d8. c16 b8. a16 |
        }
        \alternative {
          { g2 r4 d'8. c16 | }
          { g2. d4 | }
        }
        \repeat volta 2 {
          c'2. c8.( b16) | a4 a4 r4 d,4 | d'2. d8. c16 | b4 b4 r4 g8. g16 |
          e'4 e8. d16 c4 b8. c16 | d4 d8. c16 b4 c8. b16 |
          a4. a8 d8. c16 b8. a16 |
        }
        \alternative {
          { g2. d4 | }
          { g2. r4 \tag #'layout { \textEndMark \markup { \small \italic "Fine" } } | }
        }
}

trio = \relative c'' {
        \tag #'layout { \bar "||" \mark \markup { \small "Trio" } }
        b4. a8 g8. fis16 e8. dis16 | e8. fis16 g8. a16 b8 r8 b,8. b16 |
        \repeat volta 2 {
          e4 e8. e16 fis4 e8. fis16 | g8 e8 r4 r4 d8. d16 |
          b'4 b8. b16 c4 b8. a16 | d2 r4 e8. d16 |
          c4 c8. b16 a4 g8. a16 | b8 g8 r4 r4 c8. c16 |
        }
        \alternative {
          { b4 b8. b16 ais4 ais8. ais16 | b2 r4 b,8. b16 | }
          { b'4 b8. a16 g4 g8. fis16 |
            \tag #'layout { e2. r4 \bar "|." \textEndMark \markup { \small \italic "D. C. al Fine" } }
            \tag #'midi { e2. r8 d8 | }
          }
        }
}

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
        \partial 8 \pick | \partA \trio
}

melodyMidi = {
        \time 4/4 \key g \major \tempo 4=116
        \partial 8 \pick | \partA \trio \partA
}

text = \lyricmode {
Teď pí -- seň, sou -- dru -- zi, ať zní,
teď za -- zpí -- vá -- me smě -- lou pí -- seň svou ví -- těz -- nou.
Pyš -- ně výš zdvih -- nem svá če -- la smě -- lá,
v~o -- čích nám šleh -- ne zář pla -- me -- nů.
Bu -- dou -- cnost ot -- či -- ny na -- še ví -- těz -- ná zbraň
u -- ko -- vá již ze svo -- bod -- ných dnů. Pyš -- ně
dnů. Ty
mi -- lo -- va -- ná, pro tvé bla -- ho ži -- jem.
Ot -- cov -- ským od -- ka -- zem je nám žít pro svou zem,
ži -- vot svůj rád za ot -- či -- nu dát. Ty
dát.
Ej, nechť ku -- lo -- met -- ník pev -- ně tří -- má zbraň.
V~boj se dej, když ne -- pří -- tel v~zem pad -- ne,
u -- ví -- tán bu -- de bo -- jov -- ným: vpřed!
Pod na -- ší bub -- no -- vou pal -- bou zchlad -- ne!
Oh -- něm a pís -- ní zvich -- ří -- me svět. V~boj se
a pís -- ní zvich -- ří -- me svět.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \removeWithTag #'layout \melodyMidi }
        >>
        \midi { }
}
