\version "2.24.0"
\header {
        title = "Rohovnická"
        composer = "Jan Zdeněk Bartoš"
        poet = "Jan Zdeněk Bartoš"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 108–109. V tisku klavírní sazba s melodií v horním hlase,
% zde jen melodie; dvoutaktová předehra a doprovodné figury v pauzách vynechány.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \minor \tempo "Pevně" 4=104
        \autoBeamOff
  \partial 4 g8 g |
  \repeat volta 2 {
    c4-. r8 b, c d es f | g4 es as g | f4 es d8 c b, c | d2 g,8 r g g |
    c4-. r8 b, c d es f | g4 es as g | f4 bes bes8 as g f | g2 es8 r es es |
    d4 as g4. f8 | es4 c r es8 es | d4 c' bes4. as8 | g4 r r g8 g |
    fis4 e' d'4. c'8 | b4 c' d' e' | d'4 d'8 c' b4 a | d'4 r r e' |
    d'4 d'8 c' b4 a | g4 r r g8 g |
  }
}

text = \lyricmode {
\set stanza = "1."
Za -- zněl gong a teď už bu -- dou mlu -- vit pě -- sti mu -- žů tvr -- dých ja -- ko ská -- la,
za -- zněl gong a ru -- ka -- vi -- ce vzhů -- ru le -- tí, a -- by bez -- peč -- ně za -- sá -- hla.
Dnes -- ka zá -- pa -- sí -- me v~rin -- gu, na -- ší ško -- lou sou -- těž je,
zít -- ra svor -- ně půj -- dem v~jed -- nom ši -- ku vla -- sti ku o -- bra -- ně,
své vla -- sti ku o -- bra -- ně! Ja -- ko
}

textB = \lyricmode {
\set stanza = "2."
_ _ blesk když s~hro -- mo -- bi -- tím k~ze -- mi sje -- de, tak do -- pad -- ne kaž -- dá rá -- na!
Nik -- dy víc už ni -- ko -- mu se ne -- po -- ve -- de s~ná -- mi za -- hrát si na pá -- na.
}

accompaniment = \chordmode {
  \partial 4 g4
  \repeat volta 2 {
    c1:m c2:m as4 es f2:m d:7 g1
    c1:m c2:m as4 es bes2 bes:7 es1
    g1:7 c:m bes:7 es
    d1:7 g2. c4 g2. d4:7 g2.:7 c4
    g2. d4:7 g1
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
          \new Lyrics \lyricsto "one" \textB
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
