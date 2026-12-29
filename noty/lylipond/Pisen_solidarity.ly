\version "2.24.0"
\header {
        title = "Píseň solidarity"
        composer = "Hanns Eisler (1930)"
        poet = "Bertolt Brecht (1930), český text F. Petřík"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 234–235. V tisku je 1. refrén a sloka mezi
% repetičními znaménky; podle poznámky v tisku se zpívá vždy Refrén I, sloka, Refrén II – tak hraje i MIDI.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \minor \tempo 4=108
        \autoBeamOff
  \bar ".|:"
  \mark \markup \small \italic "Refrén I."
  bes4 g4 r8. a16 bes8. g16 | a4^^ e2^^ a4 |
  g8 r8 g8. a16 bes4 g8. g16 | a2~ a8 r8 a4 |
  c'4^^ a2^^ c'8. a16 | \time 2/4 b8^^ r8 e4^^ |
  \time 4/4 c'4^^ a2^^ c'8. a16 | b8^^ r8 e2^^ a4^^ |
  d'4^^ d'4^^ d'4^^ d'4^^ | \time 2/4 cis'2^^ |
  a8.\p g16 a8. bes16 | c'4 bes4 | bes4 a4 | a8. g16 a8. bes16 |
  c'4 bes4 | a2 | e8. f16 g8. f16 | e4 d4 |
  e4 a8 r8 | g8. f16 e8. d16 | c4 bes,4 | a,4 r4 \bar ":|."
  \time 4/4
  \mark \markup \small \italic "Refrén II."
  bes4^^\ff g4^^ r8. a16 bes8. g16 | a4^^ e2^^ r8. a16 |
  g4 g8. a16 bes4 g8. g16 | \time 2/4 a4 a8. a16 |
  \time 4/4 c'4^> a4^> r4 c'8. a16 | \time 2/4 b4^> e4^> |
  d'8^^\fff d'8^^ d'8^^ d'8^^ | cis'8^^ a8^^ a8^^ a8^^ | d'8^^ d'8^^ d'4^^ | cis'8^^ a8^^ a4^^ \bar "|."
}

text = \lyricmode {
  Vzhů -- ru, ať ka -- ždý cí -- tí, od -- kud sí -- lu be -- re náš čin. __
  Hla -- do -- vý ne -- bo sy -- tý, vzhů -- ru, ať vždy cí -- tí,
  že druh jde svor -- ně s~ním.
  Ná -- ro -- dy na té -- to ze -- mi spoj -- te se ny -- ní i vy,
  ať už ze -- mí pá -- nů ne -- ní, vždyť nás vše -- chny u -- ži -- ví.
  Vzhů -- ru, ať kaž -- dý cí -- tí, je čas, a -- bys dal od -- po -- věď:
  Chceš hla -- dov být ne -- bo sy -- tý?
  Čí je zí -- třek, ko -- mu pa -- tří a ko -- mu pa -- tří svět?
}

accompaniment = \chordmode {
  g1:m | a1:m | g1:m | a1:m | f1 | e2:7 | a2.:m d4:m | e2.:7 a4:m | g1:m | a2 |
  d2:m | d2:m | a2 | d2:m | d2:m | a2 | g2:m | g2:m | a2 | g2:m | g2:m | a2:m |
  g1:m | a1:m | g1:m | a2:m | f1 | e2:7 | g2:m | a2 | g2:m | a2 |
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
        <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
