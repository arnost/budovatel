\version "2.24.0"
\header {
        title = "Svorně k cíli"
        subtitle = "Píseň ze soutěže ROH"
        composer = "Jaromír Fiala"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 50–51; jen melodie (1. hlas), ostatní hlasy vynechány.
% Ozvěny nižších hlasů („matky“, „proudí krev“, „buší“, „rvou nám zem“) do melodie nepatří.
% Ve 2. sloce tisk drobnými notami uvádí jiný rytmus („vši-chni“ dvě čtvrtky, „v dí-le“ tečkovaná čtvrtka a osmina).

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \autoBeamOff
        \partial 4
  c4 | f4 e8[( f]) a4 g | f4 c r d | g4 fis8[( g]) bes4 a | g4 r r g |
  c4. d8 c4 bes | a8[( bes a g]) f4 a | g2 d | e4 f g \breathe c, |
  f4 e8[( f]) a4. g8 | f4 c r d | g4 fis8[( g]) bes4 a | g4 r r g8[( a]) |
  bes8[( c]) d[( e]) f4 d | c2 a4 \breathe d | bes4 g a4. bes8 | c4 r r g8[( a]) |
  bes8[( c]) d[( e]) f4 d | c2 a4 \breathe d | c4 bes a4. g8 | f4 r r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Jsme dě -- ti jed -- né mat -- ky, v_nás jed -- na prou -- dí krev,
a nad hla -- va -- mi vla -- je nám jed -- na ko -- rou -- hev;
v_nás stej -- né rá -- ny bu -- ší, a jed -- nu rvou nám zem,
buď svor -- nost na -- ším ští -- tem, a o -- do -- lá -- me všem,
buď svor -- nost na -- ším ští -- tem, a o -- do -- lá -- me všem.
}

textII = \lyricmode {
\set stanza = "2."
Kde jed -- na svor -- ná my -- sl, v_boj ve -- de vše -- chen, lid,
tam sí -- la je -- ho vů -- le vždy mu -- sí zví -- tě -- zit;
nuž, bra -- tři, vši -- chni ny -- ní, se spoj -- me v_dí -- le, svém,
}

accompaniment = \chordmode {
  \partial 4 c4:7 |
  f2 c:7 | f2. d4:7 | g2:m d:7 | g2.:m c4:7 |
  f4. c8:7 f4 c:7 | f4 c:7 d2:m | g1:7 | c4 g:7 c2:7 |
  f2 c:7 | f2. d4:7 | g2:m d:7 | g2.:m c4:7 |
  g2:m7 gis:dim | f2 d:m | g2:m7 c:7 | f2. c4:7 |
  g2:m7 f4 bes | f2 d | fis4:dim g:m c2:7 | f2.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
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
