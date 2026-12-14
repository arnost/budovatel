\version "2.24.0"
\header {
        title = "Pochod lidové železné brigády"
        subtitle = "Čínská vojenská"
        composer = "čínská vojenská píseň"
        poet = "Miroslav Kroh"
}

melody =  \relative c'' {
        \clef treble
        \time 2/4 \key bes \major \tempo "Pochodem" 4=116
        \slurDotted
d4. bes8 | g8 f4. | bes4. f8 | g4 f |
d4. f8 | g8 f bes f | d'8. c16 bes8 r | d16 c8.~ c4 |
R2 | d4. bes8 | d4 d8 c | d4.( c8) |
bes8 r f g | bes2 | d2 | \slurSolid c8[( bes]) g[( bes]) |
f8 r f g | bes2 | d2 | f4 \slurDotted d8( c) |
bes2~ | bes4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Trub -- ka vo -- lá, voj -- sko vstá -- vá,
nás dnes ve -- de k_bo -- ji náš Ma -- o
smě -- lý, __
v_ú -- tok s_ním na bo -- \set ignoreMelismata = ##t dá -- ky \unset ignoreMelismata
jdou bo -- jov -- ní -- ci Čí -- ny, __
jdou se že -- lez -- nou bri -- gá -- dou! __
}

textB = \lyricmode {
\set stanza = "2."
Trub -- ka vo -- lá, ná -- rod zpí -- vá,
k_ví -- těz -- ství nás ve -- de náš Ma -- o
smě -- lý, __
v_krá -- sný kraj změ -- nil Čí -- nu, v_šťast -- né
Čí -- ně chce -- me __ žít, za mír svě -- ta
\set ignoreMelismata = ##t chce -- me se \unset ignoreMelismata bít. __
}

textC = \lyricmode {
\set stanza = "3."
Čí -- na vo -- lá, Čí -- na mí -- ru,
ná -- rod k_štěs -- tí ve -- de náš Ma -- o
smě -- lý, __
v_zá -- stu -- pech k_no -- vé \set ignoreMelismata = ##t prá -- ci \unset ignoreMelismata
jdou ú -- der -- ní -- ci na -- ši, __
jdou se že -- lez -- nou bri -- gá -- dou. __
}

accompaniment = \chordmode {
bes2 | bes | bes | bes |
bes2 | bes | bes | f |
f2 | bes4. es8 | bes4 d:7 | g4:m7 f |
bes2 | es | d:m | f4 es |
bes2 | es | d:m | f |
bes2 | bes |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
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
