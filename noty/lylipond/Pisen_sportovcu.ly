\version "2.24.0"
\header {
        title = "Píseň sportovců"
        composer = "Sláva Mach"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 95. V posledních dvou taktech
% před koncem tisk dvojhlas (dolní hlas c'' – bes' – fis' – g'), zde jen horní hlas.

melody = \relative c' {
        \clef treble
        \time 2/2 \key f \major \tempo "Slavnostně" 2=56
        \autoBeamOff
f2. c4 | f2 a | g f~ | f4 r g a |
bes2 a | g f | a1 | g2 c,4 c | c'1 | f,2 g4 a |
bes2 c | a g | f a | g d' | c r |
r1 | f,2. c4 | f2 a | g f | r g4 a |
bes2 a | g f | a1 | g2 c,4 c | c'1 | cis1 |
e2 d | c bes | a2. f4 | g2 c,4 g' | f2 r \bar "|."
}

text = \lyricmode {
Pí -- seň na -- še smě -- lá, __ pí -- seň
ra -- dost -- né -- ho mlá -- dí, na -- pl -- ní dnes všech -- na
srd -- ce, mi -- lu -- jí -- cí ro -- dnou zem.
Ví -- me vši -- chni do -- bře, že sport
ru -- ce k~prá -- ci sí -- lí, a my chce -- me
pa -- že své mít nej -- tvrd -- ším kře -- me -- nem.
}

accompaniment = \chordmode {
f1 | f1 | c2:7 f2 | f1 |
bes2 f | g2:m b:dim7 | f1/c | c2 c:7 | f1 | d2:m g4:m d4 |
g2:m c | a a:7 | d1:m | g1:7 | c1 |
s1 | f1 | f1 | c2:7 f2 | f1 |
bes2 f | g2:m b:dim7 | f1/c | c1 | f1 | a1:7 |
bes1 | d2:7 g:m | f1/c | c1:7 | f1
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
