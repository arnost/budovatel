\version "2.24.0"
\header {
        title = "Píseň pracujících"
        composer = "Hanns Eisler"
        poet = "Stephan Hermlin, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 239. Repetice celé písně pro 2. a 3. sloku.
% Předtaktí je v tisku zdvojené v oktávě (gis/gis'), zde jen horní tón. Ve 14. taktu je za půlovou cis''
% v tisku tečka, která se do taktu nevejde – zde vynechána (cis''2).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key e \major \tempo 4=100
        \autoBeamOff
  \repeat volta 3 {
    r2 r4 gis4\mf | e2 e4. e8 | dis4 dis r dis | a2 a4. a8 |
    gis4 gis r gis | cis'2 dis'4.-> cis'8-> | b2-> gis4. gis8 | e2 a4. fis8 |
    dis4 dis r gis\f | gis4 e8. dis16 cis4 dis8. e16 | fis4 e8. dis16 dis4 gis |
    gis4 e8. dis16 cis4 dis8. e16 | fis4 e8. dis16 dis4 r8. gis16\ff |
    a2 gis4. gis8 | dis'4-> cis'2-> r8. gis16 | a2 gis4. gis8 | cis2 r2 |
  }
}

text = \lyricmode {
  \set stanza = "1."
  Své nej -- lep -- ší dru -- hy jsme do hro -- bu kla -- dli,
  když ztý -- rá -- ni, po -- bi -- ti za bo -- jů pa -- dli.
  Ač vě -- zni -- li, vra -- ždi -- li nás na po -- řád,
  nás ne -- mo -- hl vzte -- kem svým za -- stra -- šit kat,
  nás ne -- mo -- hl vzte -- kem svým za -- stra -- šit kat.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    s1 | cis1:m | fis1:m | fis1:m |
    cis1:m | a1 | e1 | a1 |
    fis2.:m gis4:7 | cis1:m | fis2.:m gis4:7 |
    cis1:m | gis1:7 |
    fis2:m gis:7 | cis1:m | fis2:m gis:7 | cis1:m |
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
