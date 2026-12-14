\version "2.24.0"
\header {
        title = "Až se v ten slavný den"
        composer = "Anatolij Novikov"
        poet = "český text Miroslav Kroh"
}

melody =  \fixed c {
        \clef bass
        \time 2/4 \key f \major \tempo "Volně rytmicky" 4=92
R2 |
f8^"3 soli (basy)" f f r | d d d r | bes bes bes c' | bes4 a |
g8 g g4 | c8 c c4 | \tempo "poco ritenuto" 4=80 c'8 c' c' d' | c'4( bes8) a |
\tempo "a tempo e poco accelerando" 4=92 g4 c | bes4 a8 g | r8 f f g | a4 f |
\tempo 4=100 g4 c | d'4 c'8 bes | r8 a a bes | c'4 f \bar "||"
\clef treble \key bes \major \tempo "Refrén. Rychle" 4=132
bes'8.^"Všichni" bes'16 bes'8 f' | g'8 a' bes'4 | d''8 d'' c'' es'' | d''8 f''4 d''8 |
c''8 c'' f''8. d''16 | c''8 c'' d''8. bes'16 | a'8 c'' g' c'' | f'4 f'8 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Až se v_ten sla -- vný den bu -- dem vra -- cet z_vál -- ky,
pak na svou roz -- mi -- lou za -- vo -- lá -- me zpá -- tky:
Zdrá -- va buď, mi -- lá, kví -- teč -- ku bí -- lý,
voj -- na skon -- či -- la, my se vrá -- ti -- li!
Oj, do -- mů se vrá -- ti -- li tví sta -- teč -- ní vo -- já -- ci,
na -- še pí -- seň za -- zpí -- vá zas děv -- ča -- tům a prá -- ci!
}

accompaniment = \chordmode {
f2 | f | d:m | bes | f |
c2 | c | c | c |
c2:7 | c:7 | f4 c | f2 |
c2 | c:7 | f | f |
bes2 | bes | f:7 | bes |
f4 bes | d:m g:m | f/c c:7 | f2 |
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
