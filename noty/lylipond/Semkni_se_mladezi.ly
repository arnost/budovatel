\version "2.24.0"
\header {
        title = "Semkni se, mládeži!"
        composer = "Valentin Kručinin"
        poet = "Pavel German, český text B. V. Kanar"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 48–49.
% Tisk je dvojhlasý (místy trojhlas); přepsán horní hlas. V předposledním taktu
% („vpřed, jen vpřed“) drží horní hlas h' čtvrťovou a „jen vpřed“ zpívá jen spodní
% hlas (fis'16 h'8.); melodie je tu složena z obou hlasů.
% Tisk má volty „1.2.“ a „3.“, ale jen dvě sloky; repetiční znaménko na začátku chybí.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key b \minor \tempo "Pochodovým tempem" 4=116
        \autoBeamOff
  \repeat volta 3 {
    r2 r4 b8. a16 |
    g4~ g8 r16 e16 cis8. cis16 fis8. e16 | d2 b,8 r8 b8. a16 |
    g4. fis8 e8. fis16 g8. a16 | fis2~ fis8 r8 g8. fis16 |
    e4. fis8 g8. fis16 g8. a16 | fis4 a2 a8. b16 |
    gis4. a8 b8. ais16 b8. cis'16 | fis2~ fis8 r8 b8.\mf a16 |
    g4. e8 cis8. cis16 fis8. e16 | d2 b,8 r8 b8. a16 |
    g4. fis8 e8. e16 fis8. e16 | fis2~\< fis8 r8\! g8.\f a16 |
    b4. b8 cis'8. cis'16 b8. cis'16 | d'2 cis'8 r8 b8. cis'16 |
    b4-> fis4-> d8. e16 cis8. d16 |
    b,2~ b,8 r8 \tuplet 3/2 { b,8^"Refrén" d8 g8 } |
    b8. b16 b8. b16 cis'8 r8 r8. cis'16\f |
    a8. gis16 a8. b16 a8 r8 fis4\mf | g8 fis8 g8 a8 b8 b8 a8 g8 |
    fis8. eis16 fis8. g16 a8 r16 a16 g8. fis16 | e4\< g4 b4 cis'4\! |
    d'2~\ff d'8 r8 r8 fis8 | b8. fis16 b8. fis16 d4 fis4 |
  }
  \alternative {
    { b,2 r2 | }
    { b2 r2 \bar "|." }
  }
}

text = \lyricmode {
S~li -- dem svým po bo -- ku bok jdem stá -- le,
bu -- dem zlé -- ho ne -- pří -- te -- le bít.
Kaž -- dý z~nás, kdo v~bo -- ji zve -- dl zbra -- ně,
ten u -- mí svo -- bo -- du o -- ce -- nit.
Z~těž -- kých dnů zro -- ze -- na na -- še slá -- va,
jak si jí dnes mož -- no ne -- vá -- žit?
Na -- še mlá -- dež do -- by -- la si prá -- va
bý -- ti šťast -- na a svo -- bod -- ně žít.
Sem -- kni se pev -- ně, mlá -- de -- ži! Vpřed za tr -- va -- lý mír!
Vždyť to -- bě bu -- douc -- nost ná -- le -- ží, braň ra -- dost -- ný mír.
Kdo mlád je, pů -- jde s~mlá -- de -- ží!
Vždy vpřed, jen vpřed za věč -- ný mír! mír!
}

accompaniment = \chordmode {
  \repeat volta 3 {
    s2. b4 |
    e2:m fis:7 | b2.:m b4:7 | e2:m a:7 | d2. b4:7 |
    e2:m a:7 | d1 | b2:m cis:7 | fis2.:7 b4:m |
    e2:m fis:7 | b2.:m b4:7 | e2:m a:7 | d1 |
    g2 fis:7 | b2:m e:m | b2.:m fis4:7 |
    b2.:m g4 |
    e2:m a:7 | d2 b:7 | e2:m a:7 |
    d2. b4:7 | e1:m |
    b1:m | b2.:m fis4:7 |
  }
  \alternative {
    { b1:m | }
    { b1:m | }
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
