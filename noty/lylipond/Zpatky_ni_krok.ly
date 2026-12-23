\version "2.24.0"
\header {
        title = "Zpátky ni krok!"
        composer = "Josef Stanislav"
        poet = "Olga Rambousková, Ladislav Nejedlý"
}

melody = \relative c'' {
        \time 4/4 \key d \major \tempo "Rázně, ne příliš rychle" 4=108
\partial 4
a,4 \repeat volta 2 { fis'4. e8 d4 e8 g | fis4. e8 d4 fis8 fis | b4 b fis g |
a4 r r fis8 fis | b4 b a gis | cis4. a8 fis4 cis'8 cis | b4 b a gis |
fis4 r r a | d4. fis,8 fis4 d' | cis4. a8 fis4 cis' | b4. d,8 d4 b' |
a4 r r a | b b cis cis |
\tag #'layout { <cis e>4. <b d>8 q4 q | <g e'>2 a4 a }
\tag #'midi { e'4. d8 d4 d | e2 a,4 a } }
\alternative {
  { \tag #'layout { <fis d'>4 } \tag #'midi { d'4 } r r a, }
  { \tag #'layout { <fis' d'>4 } \tag #'midi { d'4 } r r2 } }
        \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Pojď, ná -- ro -- de, věr -- ný ná -- ro -- de, s~pre -- si -- den -- tem Gott -- wal -- dem,
on nás ve -- de stá -- le výš a výš, sku -- teč -- nost už ne -- ní snem.
Kdos ví -- těz -- ně s~ním bo -- jo -- val, mu stůj po bo -- ku bok.
Již vzhů -- ru, vzhů -- ru, sou -- dru -- zi, a zpát -- ky ni krok. "2. Pojď"
}

textB = \lyricmode {
_ ná -- ro -- de, děl -- ný ná -- ro -- de, k~slav -- né bu -- douc -- nos -- ti jdem
za svým pre -- si -- den -- tem dál a dál, své -- ho cí -- le do -- sáh -- nem.
Kdo v~prá -- ci vlast chceš bu -- do -- vat, vždy stůj po bo -- ku bok.
Již vzhů -- ru, vzhů -- ru, sou -- dru -- zi, a zpát -- ky ni _ _ krok.
}

accompaniment = \chordmode {
a4:7 \repeat volta 2 { d2. a4:7 d2 d2 b2:m g2
d2 d2 b2:m cis2:7 fis2:m fis2:m b2:m cis2:7
fis2.:m a4:7 d2 d2 fis2:m fis2:m g2. a4:9
d2 d2 g2 fis2:7 b2:m b2:m e2:m a2:7 }
\alternative { { d1 } { d1 } }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOn \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
