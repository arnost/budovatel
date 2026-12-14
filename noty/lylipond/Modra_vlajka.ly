\version "2.24.0"
\header {
        title = "Modrá vlajka"
        composer = "Hanns Eisler"
        poet = "Miroslav Kroh"
}

melody =  \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
r2 r4 b8. a16 | g4 d b, d | g4 a2 g8 a |
b4 c' d'4. b8 | a2. b8. a16 | g4 d b, d |
g4 b d'4. b8 | e'4 c'2 a8. fis16 | g2 r2 |
e'4. c'8 g4 e' | d'4 b g d' | e'4. c'8 g4 e' | d'4 b a b8. a16 |
g4 d b, d | g4 b d'4. b8 | e'4 c'2 a8. fis16 | g2 r2 \bar "||"
r2 r4 b8. a16 | g4 d b, d | g4 a2 g8. a16 |
b4 c' d'4. b8 | a2. b8. a16 | g4 d b, d |
g4 b d'4. b8 | e'4 c'2 a8. fis16 | g2 r2 |
e'4. c'8 g4 e' | d'4 b g d' | e'4. c'8 g4 e' | d'4 b a b8. a16 |
g4 d b, d | g4 b d'2~ | d'4 b e'2 | e'2 d'4. d'8 | g'2 r2 \bar "|."
}

text = \lyricmode {
Nad hla -- vou nám vlaj -- ka vla -- je, v_slun -- ci bled -- ne vál -- ky stín,
my jsme lid -- stva no -- vé má -- je, jde -- me s_mí -- rem na Ber -- lín.
Až nám v_pís -- ni mlá -- dí svě -- ta oz -- vě -- nou mír za -- vo -- lá,
pak se ši -- rým mo -- řem vla -- jek ne -- be ce -- lé za -- mod -- rá.
Bu -- du -- je -- me no -- vý ži -- vot, s_ná -- mi půj -- de, kdo je mlád,
nad Ně -- mec -- kem mod -- rá vlaj -- ka, vlaj -- ka mlá -- dí bu -- de vlát.
Dál a dál jdem od -- hod -- la -- ně, s_ná -- mi no -- vé zítř -- ky jdou,
na -- še mlá -- dí pod pra -- po -- ry pí -- seň zpí -- vá ví -- těz -- nou.
}

accompaniment = \chordmode {
s2. g8. d16 | g1 | g4 d2 g4 |
g4 c d4. g8 | d1 | g1 |
g1 | c2. d4 | g1 |
c1 | g1 | c1 | g2 d |
g1 | g1 | c2. d4 | g1 |
s2. g8. d16 | g1 | g4 d2 g8. d16 |
g4 c d4. g8 | d2. g8. d16 | g1 |
g1 | c2. d4 | g1 |
c1 | g1 | c1 | g2 d |
g1 | g1 | g2 c | c2 d | g1 |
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
