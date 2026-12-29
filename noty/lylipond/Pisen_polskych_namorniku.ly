\version "2.24.0"
\header {
        title = "Píseň polských námořníků"
        subtitle = "(Moře, naše moře)"
        poet = "český text Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 220.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pevně, odhodlaně" 4=108
        \autoBeamOff
  \partial 4 c8 c8 |
  f4 e4 d4 e4 | f2 f4 g8 a8 | g4 f4 e4 d4 | c2. c8 c8 |
  f4 e4 d4 e4 | f2 f4 g8 a8 | g4 g4 a4 b!4 | c'4( bes4 a4 g4) \bar "||"
  \mark \markup \small \italic "Refrén"
  a2 f4 d8 e8 | f2 c4 d8 e8 | f4 f4 bes4 a4 | d2 r4 d8 d8 |
  g4 f4 e4 d4 | f2 c4 d8 e8 | d4 c4 f8. f16 g8. g16 | a2 r4 a8. a16 |
  c'2 bes4. bes8 | a2 g2 | f2 r4 \bar "|."
}

text = \lyricmode {
  Tře -- bas kaž -- dý ky -- pí mlá -- dím, přec ho sta -- rým vl -- kem zvou.
  Ty se -- vře -- né mod -- ré řa -- dy ná -- moř -- ní -- ci pol -- ští jsou.
  Mo -- ře, na -- še mo -- ře, te -- be věr -- ně há -- jit chcem,
  má -- me roz -- kaz ne -- u -- stou -- pit ne -- bo zů -- stat, zů -- stat na dně tvém,
  zů -- stat se ctí tu na dně tvém.
}

accompaniment = \chordmode {
  \partial 4 s4 |
  f1 | f2 c2 | g1 | c2. c4:7 |
  f1 | f2 c2 | g1:7 | c1:7 |
  f1 | f1 | f2 a2:7 | d1:m |
  g2:m c2:7 | f1 | c1:7 | f1 |
  c1:7 | f2 c2:7 | f2.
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
