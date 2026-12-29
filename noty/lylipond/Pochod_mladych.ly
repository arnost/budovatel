\version "2.24.0"
\header {
        title = "Pochod mladých"
        composer = "M. Vescan"
        poet = "N. Nasta, česky L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 294–296. V tisku dvojhlas, zde jen horní (melodický) hlas.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        \partial 4
  c8. c16 |
  f4 c8. bes16 a4 g8. f16 | a4 a r f8. f16 |
  g4 a8. bes16 c4 d8. e16 | f2 r4 a,8. bes16 |
  a4 a8. b16 cis4 d8. e16 | f4 d r e8. d16 |
  g4 e8. c16 g4 a8. b16 | c2 r4 \bar "||" f,8.^"Refrén" g16 |
  a4 g8 a bes4 a8 bes | c4 f r d8 e |
  f4 e8 f g4 f8 d | c2. c8 c |
  f4 e8 d c4 bes8 a | g4 d' r c8 bes |
  a4 g8 f g4 a8. bes16 | a2. c8. c16 |
  f4 e8. d16 c4 bes8. f16 | g4 d'2 c8. bes16 |
  a4 g8. f16 g4 f8. e16 | f2. \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Z~dí -- len, lá -- nů a škol jde -- me svor -- ně,
na -- še pí -- seň jak pří -- sa -- ha zní,
jar -- ní vzduch všich -- ni dý -- chá -- me vol -- ně,
my jsme mlá -- dí a jas těch -- to dní.
Slun -- ce sví -- tí a lá -- ny už zra -- jí,
zem se chvě -- je, když s~pís -- nič -- kou jdem.
Zpí -- vej s~ná -- mi, ať zní po všech kra -- jích,
zpí -- vej s~ná -- mi, ať zní ce -- lá zem.
Zpí -- vej s~ná -- mi, ať zní po všech kra -- jích,
zpí -- vej s~ná -- mi, ať zní ce -- lá zem.
}

textII = \lyricmode {
\set stanza = "2."
Ru -- ce děl -- ní -- ků svor -- ně se spo -- jí,
bu -- de blíz -- ký nám vzdá -- le -- ný kout,
s~kaž -- dým ná -- ro -- dem v~prá -- ci i v~bo -- ji
bu -- dem věr -- né své přá -- tel -- ství kout.
}

textIII = \lyricmode {
\set stanza = "3."
Hu -- čí díl -- ny a per -- lí -- ky bu -- ší,
na všech lá -- nech je shon dob -- rých žní.
Jde -- me vpřed s~tvůr -- čím zá -- pa -- lem v~du -- ši~–
my jsme mlá -- dí a jas na -- šich dní.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  f1 | f1 | c1:7 | f1 |
  f2 a2 | d2.:m g4:7 | c2. g4:7 | c1 |
  f2 c2:7 | f1 | bes2 g2 | c1 |
  f2 d2 | g2.:m c4:7 | f2 c2:7 | f1 |
  f2 d2:7 | g2.:m c4:7 | f2 c2:7 | f2.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
