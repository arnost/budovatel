\version "2.24.0"
\header {
        title = "Píseň o národním odboji"
        composer = "Kim Sun-Nam"
        poet = "Lim-Hua, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 105. Tisk je klavírní úprava; zde jen horní
% (melodický) hlas, v úseku „v boji zlém … život svůj“ hlas mužů. Instrumentální úvod a ozvěna
% nižšího hlasu „(krýt jich těla)“ vynechány.

melody = \relative c'' {
        \clef treble
        \key g \minor \tempo "Pochod" 4=116
        \repeat volta 3 {
          \time 4/4 d8. d16 d2. |
          \time 2/4 c8 bes d4 | g,8. g16 bes4 | g4 d |
          d8.^\markup { \italic "muž. hlasy" } d16 g4 | g8. g16 bes4 | bes4 c | bes8 c d4 |
          f8.^\markup { \italic "všichni" } f16 d4 | f4 g8. f16 | d2( | a2) | g4 d' | d4 c8 c |
          \time 4/4 d2. r4 | g,8. g16 g'2~ g8 r | e,8. e16 g'2~ g8 r |
          d4 g d c8( d) | g,2. r4 |
        }
}

text = \lyricmode {
Li -- de můj, v~my -- sli měj hr -- di -- nů jmé -- na,
v~bo -- ji zlém vla -- sti mé da -- li ži -- vot svůj.
Svo -- bod -- ný vlá pra -- por náš, bu -- de jich tě -- la krýt.
Slo -- vo své spěj -- me dát, je -- jich ce -- stou jít.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          d1:sus4 |
          d2:sus4 | d2:sus4 | d2:sus4 |
          g2:m | g2:m | g2:m | d2:6 |
          f4 bes:6 | bes2:6 | d2:m | d2:7 | g2:m | g2:m |
          d1:sus4 | es1 | e1:m |
          f4:6 bes2:6 d4:m | g1:m |
        }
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
