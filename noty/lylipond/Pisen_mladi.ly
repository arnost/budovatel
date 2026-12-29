\version "2.24.0"
\header {
        title = "Píseň mládí"
        composer = "L. Bakalov"
        poet = "Cezar Solodar, český text Jelena Holečková"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 46–47.
% Poslední tón je v tisku v oktávě (d'' a d'); zapsán horní.
% Refrén, 6. takt: v tisku d''4 a'4 cis''8 h'8 (jen 3 doby ve 4/4); podle sazby (velká mezera
% po d'') opraveno na d''2.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key d \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 4 r8\mf a8 |
  d,8. fis16 fis8. fis16 | cis8. fis16 fis8. fis16 | b,8. e16 e8. b16 | e8 fis8 g8 b8 |
  a4. g8 | b8 a8 d,8 e8 | fis2~ | fis8 r8 r8 a8 |
  d,8. fis16 fis8. fis16 | cis8. fis16 fis8. fis16 | b,8. e16 e8. b16 | e8 fis8 g8 b8 |
  a4. e8 | b'8 a8 d,8 e8 | fis2~ | fis8 r8 fis8.\f fis16 \bar "||"
  \time 4/4
  b4.^"Refrén" fis8 d'4 cis4 | b2 b4 b8. b16 | e4. b8 cis8 a8 b8 g8 | fis2~ fis8 r8 e8 fis8 |
  g4. a8 b4 cis4 | d2 a4 cis8 b8 | a4. g8 e4 a4 \bar "||"
  \time 2/4
  d2~ | d4 r4 \bar "|."
}

text = \lyricmode {
Jak buj -- né jar -- ní po -- to -- ky, jak voj -- ska ú -- tvar
ši -- ro -- ký jde mlá -- dež, vla -- sti pře -- dní stráž.
Vpřed zá -- stu -- py jdou ne -- sčet -- né, jsou ces -- ty je -- jich
po -- svát -- né, jim sví -- tí ru -- dé hvěz -- dy zář.
Na -- še mlá -- dež ja -- ko kví -- tí, stat -- ná
mlá -- dež na -- še so -- vět -- ská!
Sta -- lin -- ské jí slun -- ce sví -- tí, k~do -- bré prá -- ci vy -- růs -- tá!
}

accompaniment = \chordmode {
  \partial 4 s4 |
  d2 | fis:m | e:m | e:m |
  a:7 | a:7 | d | d |
  d | fis:m | e:m | e:m |
  a:7 | a:7 | fis | fis |
  b2.:m fis4 | g2. b4:7 | e2:m a:7 | d1 |
  e2.:m a4 | d1 | a:7 |
  d2 | d |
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
