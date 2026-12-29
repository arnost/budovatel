\version "2.24.0"
\header {
        title = "Naše vlajka vlaje"
        composer = "Li Huanči"
        poet = "Ho Činči, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 94–95. V tisku bez akordových značek.
% Od „Vlajky vlají“ dvojhlas (dolní hlas s vlastním textem „Hej, vlajky vlají…“); přepsán jen horní hlas.

melody = \relative c' {
        \clef treble
        \time 2/4 \key a \major \tempo "Tempo di marcia" 4=116
        \autoBeamOff
  e4. fis8 | cis8-> e-> r8 cis16 e | cis'8 cis4 e8 | b8 b4( a8) |
  fis8 fis a([ fis]) | e4 r8 e8 | e8([ cis']) b a | b2 |
  b4. e8 | cis8.([ b16]) a8 fis | b4 r8 e,8 | cis'4. e8 | cis4 cis8. cis16 |
  b4 a | fis4 fis8([ cis]) | fis4 r8 fis8 | e8([ cis']) b([ a]) |
  b8. b16 b4 | cis8 cis4~ cis8 | b4. cis8 | e2 | cis8. cis16 b8([ fis]) | a4 r \bar "||"
  e4. fis8 | cis8-> e-> r8 cis16 e | cis'8 cis4 e8 | b8 b4( a8) |
  fis4 a8([ fis]) | e4 r | e8([ cis']) b([ a]) | b2 | b4. e8 |
  cis8. b16 a8([ fis]) | b4 r8 e,8 | cis'4. e8 | cis4 cis8. cis16 | b4 a8. a16 |
  fis8 fis fis cis | fis4 r | e8 cis' b a | b4 b |
  cis8 cis4 cis8 | b4. cis8 | e2 | cis8. cis16 b8([ fis]) | a4 r \bar "|."
}

text = \lyricmode {
Vlaj -- ka na -- še ve vět -- ru zpí -- vá,
sym -- bol ví -- těz -- ných dní,
když zpí -- vá si lid pís -- ně, jež smě -- le zní.
My střás -- li o -- ko -- vy ža -- lá -- řo -- vých zdí,
nad ná -- mi stra -- na a Ma -- o Ce -- tun bdí,
v~den i noc bdí.
Vlaj -- ky vla -- jí, svo -- bo -- den již lid se zved,
vzkvé -- tá vlast, zpí -- vá zem,
vše -- chno v~ní pa -- tří všem,
kdož zá -- vo -- dy bu -- du -- jem smě -- le
kaž -- dým no -- vým dnem.
K~ob -- ra -- ně i k~prá -- ci
již vzhů -- ru vpřed a dál,
ku -- pře -- du dál.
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
