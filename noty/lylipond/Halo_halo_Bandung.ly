\version "2.24.0"
\header {
        title = "Halo, halo, Bandung"
        subtitle = "Revoluční píseň z ostrova Javy"
        poet = "český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 447. Pod notami v tisku indonéský a český text.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Marcia" 4=108
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\partial 4 d4 |
b2. a8. fis16 | a4 g4~ g8. d16 e8. fis16 | g4 fis4 e4 d4 | fis2. d4 |
c'2. b8. g16 | b4 a2 a8. g16 | fis4 a4 d'4 e'4 | b2. d4 |
b2. a8. fis16 | a4 g4~ g8. d16 e8. fis16 | g4 b4 c'4 b4 | e2. e8. fis16 |
g4. fis8 a8. g16 fis8. e16 | d8.([ cis16]) d8 g8 b4 b8. c'16 | b4 a8 a8 e4 fis4 | g2 r4 \bar "|."
}

text = \lyricmode {
Ha -- lo, Ha -- lo, Ban -- dung, ty Pe -- ri -- an -- gan o -- chra -- ňuj,
Ha -- lo, Ha -- lo, Ban -- dung, ja -- ko pev -- ná stráž tam stůj!
Vždyť já lé -- ta dlou -- há jsem ne -- vi -- děl už do -- mov svůj.
Z~o -- hně bí -- lá zá -- ře k~ne -- bi stou -- pá teď výš,
v~bo -- ji jdem k~mě -- stu blíž a blíž.
}

textIndonesky = \lyricmode {
Ha -- lo, Ha -- lo, Ban -- dung, i -- bu ko -- ta Pe -- ri -- an -- gan,
Ha -- lo, Ha -- lo, Ban -- dung, ko -- ta ke -- nang ke -- nan -- gan.
Su -- dah la -- ma be -- ta ti -- dak ber -- djum -- pa dan -- gan kan.
Se -- ka -- rang su -- dah men -- dja -- di lau -- tan a -- pi;
Ma -- ri, bung, re -- but kem -- ba -- li.
}

accompaniment = \chordmode {
s4
g2. d4:7 g1 g1 d1:7
d2. g4 d1 d1 g1
g2. d4:7 g1 g2 b2:7 c1
a1:7 g1/d d1:7 g2.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \with { \override LyricText.font-shape = #'italic } \lyricsto "one" \textIndonesky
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
