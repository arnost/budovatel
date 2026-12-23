\version "2.24.0"
\header {
        title = "Píseň práce"
        composer = "J. Scheu"
	poet = "J. Zapf"
}

melody =  \relative c' {
        \time 4/4\key f \major \tempo "Rázně" 4=100
	\partial 4
c4 | \repeat volta 3 { f4. c8 a4 c | f g a f8 (  g) | a4. g8 a4 bes |
c4. bes8 a4 g | f4 e8 (  f) a4. g8 | g2 ~ g8 r c,4 |
e4. c8 e  f g a | bes2 (  bes8) r c,4 | a'4. g8 f8 (  g) a (  bes) |
c4. bes8 a4 f | d'2 d | c2 r4 f, | g2 c2 |
}
\alternative{{ f,4 r r c }{ f4 r r2 }}

        \bar "|."
}

text = \lyricmode {
Ó za -- zni, pí -- sni vzne -- še -- ná, o prá -- ci, kte -- rá
vro -- ze -- na pří -- ro -- dou lid -- stvu jest. Vše, če -- ho člo
-- věk u -- ží -- vá, z~šle -- che -- tné prá -- ce vy -- plý --
vá. Buď prá -- ci čest, buď prá -- ci čest. Ta čest.
}

accompaniment =\chordmode {
r4 | f1 | f1 | f1 | f2. c4 | d2:m g2 | c1 | c1 | c1:7 |
f1 | f1 | bes1 | f1 | c1 | f1 | f1
		}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" chordChanges = ##t } \accompaniment
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout {
          line-width = 18.0\cm
          % rucni tramce netvori melisma (jako v LilyPond 1.x)
          \context { \Score melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy) }
        }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
