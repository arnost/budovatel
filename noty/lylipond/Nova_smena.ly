\version "2.24.0"
\header {
        title = "Nová směna"
        composer = "Miloš Smatek"
        poet = "Karel Michal Walló"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 98–99. V tisku klavírní sazba s melodií v horním hlase,
% zde jen melodie; čtyřtaktová klavírní předehra a doprovodné figury v pauzách vynechány.
% V t. 46 (věr-ně na ští-tu) je pod akordem D7 v melodii tištěno f (ne fis), ponecháno podle tisku.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Pochodové tempo" 4=116
        \autoBeamOff
  \repeat volta 2 {
    g2 | d4 d | b8 b a g | a4 r8 b | a4 fis | g4 e | d4 r | r4 d |
    e4 e | fis4 fis | g4 fis | e4 e | fis4 fis | fis8( gis) ais4 | b4 r | r2 |
    c'4 c'8 b | a4 a | b4 a | g4 r | c'4 c'8 b | a4 g | a4 r | r4 d |
    g4 g | a4 b | c'4 b | a4 r | b8 g g4 | r4 a | g4 r |
    r4^"Refrén" g \bar "||" \key c \major
    c'4 g | e4 f | g4 e | c4 d | e8 e4 f8 | g8. g16 f8 e | d4 r | r4 g8 g |
    c'4 g | e4 f | g4 e | c4 e | d8 d d4 | e8 e f f | g4 r | r4 g |
    a4. a8 | b4. b8 | c'4 b | a4 c' | b4 a | g4 fis | e4 r | r4 g |
    c'8 c' c'4 | r4 c' | d'4 c' | a4 f | e8( f) g4 | a4 g | c'4 r |
    r4 g | c'8 c' c'4 | r4 c' | d'4 c' | a4 f | e8( f) g4 | a4 g |
  }
  \alternative {
    { c'4 r | r2 | }
    { c'4 r | r2 \bar "|." }
  }
}

text = \lyricmode {
Zní ja -- sně na -- še po -- ve -- ly, když vlaj -- ka za -- vla -- je.
Je na -- še tě -- lo z~o -- ce -- li a hla -- va jas -- ná je.
Sny krá -- sných zí -- třků vzne -- še -- né dnes pev -- nou ru -- kou chraň!
My od -- ho -- dla -- ně zve -- dne -- me kla -- di -- vo i zbraň.
My no -- vé ze -- mě smě -- na no -- vá tvo -- ří -- me zít -- řka zá -- šti -- tu.
Slo -- va Tyr -- šo -- va a Gott -- wal -- do -- va ne -- se -- me věr -- ně na ští -- tu.
Nechť pří -- tel náš je u -- sly -- ší, nechť sly -- ší je i sok:
Jen ku -- pře -- du, jen ku -- pře -- du a zpát -- ky a -- ni krok!
Jen ku -- pře -- du, jen ku -- pře -- du a zpát -- ky a -- ni krok!
krok!
}

accompaniment = \chordmode {
  \repeat volta 2 {
    g2 g g4 a:7 d2 d4 b:m e4:m a:7 d2 d2
    c2 b e4:m b e2:m b:m fis:7 b:m b:m
    a2:m a:m b4 b:7 e2:m a:m a4:m c d2 d2
    g2 d4 g:7 c4 e:7 a2:m g4 e:m c4 d g2
    g4 g:7
    c2 a4:m f e2:m a4:m g c2 c g g4 g:7
    c2 a4:m f e2:m a:m g a4 d:7 g2 g
    f2 e a4:m e a2:m e4:m a:m e4:m b e2:m e4:m g:7
    c2 c4 c:7 f2 f c fis4:dim7 g:7 c2
    c4 g:7 c2 c4 c:7 f2 f c fis4:dim7 g:7
  }
  \alternative {
    { c2 d:7 }
    { c2 c }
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
