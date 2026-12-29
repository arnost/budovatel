\version "2.24.0"
\header {
        title = "Paliči svobody"
        composer = "Bert Augustin Dahmen"
        poet = "Bert Augustin Dahmen, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 240–241. V tisku čtyřhlasá sazba (soprán a alt
% v houslovém, tenor a bas v basovém klíči) bez akordových značek; zapsán jen soprán.
% Ve 4., 10. a 14. taktu soprán slabiku „-té“/„-te“ zpívá už na 2. době, kdežto alt na 3. době
% (sva-té: alt c'–h e'; krá-te: alt d'–e' fis', resp. e'–c' h); zapsán soprán.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Rázně" 4=116
        \autoBeamOff
    e4 g8. fis16 e4 fis | e8.[ fis16] g8. e16 b4 c' |
    d'4 g8. a16 b8.[ a16] g8. fis16 | g4-> g r2 |
    a4 a8. b16 c'4 a8. g16 | fis4 g8. a16 b4 b |
    c'4 d'8. d'16 e'4 d'8. c'16 | b4 b8. c'16 d'4 b |
    g4 e8. fis16 g4 fis8. e16 | b4-> b2-> r4 |
    b4 cis'8. dis'16 e'4 e8 gis | b4 b8. c'16 d'4 b |
    e4 fis8. g16 b8.[ a16] g8. fis16 | e4-> e2-> r4 \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  Pa -- li -- či zbro -- jí k~ú -- de -- ru zas;
  nic ne -- ní jim na svě -- tě sva -- té,
  bo -- jem je zna -- me -- nán dne -- šní náš čas,
  jen bo -- jem je zna -- me -- nán dne -- šní náš čas,
  to o -- pa -- kuj si ti -- síc -- krá -- te.
  Bo -- jem je zna -- me -- nán dneš -- ní náš čas,
  to o -- pa -- kuj si ti -- síc -- krá -- te.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
