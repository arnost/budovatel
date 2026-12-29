\version "2.24.0"
\header {
        title = "Partyzánský pochod"
        composer = "Kim Sun-Nam"
        poet = "Pak San-Un, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 106. Tisk je klavírní úprava; zde jen horní
% (melodický) hlas. Instrumentální úvod (2 takty) vynechán. V taktech „Raznou a mocnou silou chrání
% svou zemi milou“ je horní hlas v tisku v závorce o oktávu výš (a'' fis''), zde hlavní poloha;
% výdržný hlas (ráz-nou, si-lou, chrá-ní, mi-lou na celých notách) vynechán.

melody = \relative c' {
        \clef treble
        \time 4/4 \key a \major \tempo "Pochodem" 4=116
        \repeat volta 3 {
          e4 e e2 | cis'4 cis cis2 | cis4 b8( e) cis4 b8( e) | cis2( a4) r |
          b4 b b2 | b4 e,8.( fis16) b2 | b4 a8.( cis16) b4 a8.( cis16) | b2( a4) r |
          fis'2 fis | fis4 e8( cis) fis2 | e2 e | e4 cis8( b) e2 |
          e,4 e e2 | cis'4 cis cis2 | cis4 b8( e) cis4 b8( e) | cis2( a4) r |
          a2 a~ | a8 a fis a fis4 cis' | a2 a~ | a8 a fis a fis4 cis' |
          e2 e,4 e' | e4.( fis8) e4 r | e2 e,4 e' |
        }
        \alternative {
          \volta 1,3 { e2( a,4) r }
          \volta 2 { e'2( a,4) r }
        }
        \bar "|."
}

text = \lyricmode {
Nad hla -- vou vla -- je nám s~hvěz -- dou pra -- por náš,
hr -- din -- ný par -- ty -- zán věr -- ně sto -- jí stráž.
Vol -- nou, jed -- not -- nou tou -- ží vlast svou mít,
par -- ty -- zán za vlast svou smě -- le zná se bít.
Ráz -- nou a moc -- nou si -- lou chrá -- ní
svou ze -- mi mi -- lou, svůj ži -- vot dá -- vá
rád vla -- sti své. své.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          a1 | a1 | a4 b:sus4 a b:sus4 | a2:aug fis:m |
          e1 | e1:6 | e4 a:6 e a:6 | e2 a |
          d1 | d1 | e1:m | e1:m |
          e1:m | a1 | a4 b:sus4 a b:sus4 | a1 |
          fis1:m | fis1:m | fis1:m | fis1:m |
          e1:sus4 | e1:sus4 | e1:sus4 |
        }
        \alternative {
          \volta 1,3 { e2:sus4 a }
          \volta 2 { e2:sus4 a }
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
