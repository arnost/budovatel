\version "2.24.0"
\header {
        title = "Šotantra bhárat"
        subtitle = "Revoluční indická píseň"
        poet = "český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 444–445.
% Forma podle tisku: A, B (od znaku segno po coda), C, D.S. al coda e poi D, D.S. al coda,
% tj. A B C B D B; MIDI hraje celý průběh rozepsaný (melodyMidi).

partA = \fixed c' {
d8 f4 d8 | f4 f8 r8 | d8 e4 d8 | e4 e8 r8 |
d8 a4 g8 | a4 a8 r8 | g8 f8 g4 | f4 r4 |
f8 a4 g8 | a4 a8 f8 | f8 g4 f8 | g4 g8 f8 |
f8([ a8]) a4 | f4 e8([ d8]) | f4 f4 | f4 r4 \bar "||"
}

partB = \fixed c' {
c8 c4 c8 | d4 c4 | d8 a4 g8 | a4 a4 |
d8 a4 g8 | f8([ e8]) d4 | f8 f8 f4 | f4 r4 |
c8 c4 d8~ | d8 d8 d8([ c8]) | f8 f4 f8~ | f8 f8 f4 |
f8 a4 g8 | a4 a4 | g4 g4 | f4 r4
}

partC = \fixed c' {
f8([ a8]) a8 a8 | a8 a8 a8([ f8]) | f8([ g8]) g8 g8 | r8 g8 g4 |
f4 a8 g8 | f4 e8([ d8]) | f8 f4 f8 | f8 f8 f4
}

partD = \fixed c' {
a,4 a,4 | c4 d4 | f8 f8 e8([ d8]) | f8 f8 f4 |
a4 a8([ g8]) | a4 a8([ f8]) | g4 g8([ f8]) | g8([ f8 g8]) r8 |
f4 a8 g8 | a4 a8([ f8]) | g4 g8 f8 | g4 g8([ e8]) |
d8([ a8]) a8 g8 | f4 e8([ d8]) | f4 f4 | f8 r8 r4
}

zacatek = {
        \clef treble
        \time 2/4 \key f \major \tempo "Allegro assai" 4=132
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
}

melody = {
  \zacatek
  \partA
  \mark \markup { \musicglyph "scripts.segno" }
  \partB
  \mark \markup { \musicglyph "scripts.coda" }
  \bar "||"
  \partC
  \textEndMark \markup { "D. S. al" \musicglyph "scripts.coda" "e poi" }
  \bar "||"
  \partD
  \textEndMark \markup { "D. S. al" \musicglyph "scripts.coda" }
  \bar "|."
}

melodyMidi = { \zacatek \partA \partB \partC \partB \partD \partB }

text = \lyricmode {
Pro In -- di -- i v~boj, pro In -- di -- i v~boj, pro In -- di -- i v~boj,
vol -- nost má žít!
My spo -- lu jít chce -- me, my spo -- lu pů -- jde -- me,
s~vá -- mi, s~vá -- mi jdem se bít.
Pro In -- di -- i v~boj, pro In -- di -- i v~boj, pro In -- di -- i v~boj,
vol -- nost má žít.
Na vás za -- vo -- lám, pro vás za -- zpí -- vám,
pro vel -- kou ce -- stu při -- šel čas.
Přes hor -- ské hře -- be -- ny, přes vo -- dy všech řek,
přes ce -- lou ze -- mi my spo -- lu pů -- jde -- me.
Ně -- mé stí -- ny da -- le -- kou pla -- ni -- nou
táh -- nou ti -- še čer -- nou tmou.
K~nám ať se při -- dá, ko -- ho ta bí -- da
při -- tisk -- la k~ze -- mi ru -- kou svou.
}

chordA = \chordmode {
d2:m d2:m g2:m g2:m d2:m d2:m c2 f2
f2 f2 bes2 bes2 d2:m d2:m bes2 f2
}
chordB = \chordmode {
f2 f2 d2:m d2:m g2:m d2:m bes2 f2
f2 f2 bes2 bes2 f2 f2 c2:7 f2
}
chordC = \chordmode {
d2:m d2:m g2:m6 g2:m6 d2:m d2:m bes2 f2
}
chordD = \chordmode {
f2 f2 bes2 f2 d2:m d2:m g2:m6 c2:7
f2 f2 g2:m6 g2:m6 d2:m d2:m bes2 f2
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \chordA \chordB \chordC \chordD
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames { \chordA \chordB \chordC \chordB \chordD \chordB }
          \new Voice { \melodyMidi }
        >>
        \midi { }
}
