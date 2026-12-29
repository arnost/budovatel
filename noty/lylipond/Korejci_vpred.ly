\version "2.24.0"
\header {
        title = "Korejci, vpřed"
        composer = "Pak Chan Gu"
        poet = "Li Čan, český text L. Kubišta"
        arranger = "úprava V. Muradelli"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 102. Refrén je v tisku akordický, zde jen horní hlas.

melody = \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Pochodem" 4=116
        R1*2 |
        \repeat volta 3 {
          c2 f4. f8 | g4 g8. c16 c2 | c,2 f4. f8 | g4 g8. c16 c2 |
          f2 d4 e8( d) | c4 g c bes | a( g) f e | d c8. c16 c2 |
          c2 f4. f8 | g4 g8. c16 c2 | c,2 f4. f8 | g4 g8. c16 c2 |
          f2 e4 f8( e) | f( e) a,8. a16 a2 | a8 a4 c8~ c4 a8( d) | c4 c c2 | \break
          \mark \markup { \italic "Refrén" }
          c,2 f4. a16( g) | f4 d8. d16 f2 | g2 c4. c16( a) | g4 d8. d16 g2 |
          f'2 e4 f8( e) | f( e) a,8. a16 a2 | d2 c4 c8.( d16) | f4 f f2 |
        }
}

text = \lyricmode {
V~zlou chví -- li, v~čas před bo -- jem,
ve -- lí ti tvá rod -- ná zem:
Braň prav -- du před na -- du -- tým
ci -- zá -- kem in -- ter -- ven -- tem!
Nám srd -- ce hněv roz -- ji -- třil,
těm slá -- va, kdo chra -- brý byl.
Zem vo -- lá od -- váž -- ný lid:
Vpřed Ko -- rej -- ci, vpřed se bít!
V~boj vo -- lá ko -- rej -- ská zem,
z~to -- vá -- ren na fron -- tu jdem.
Sou -- dru -- hu, stisk -- ni svou zbraň,
mír rod -- né ze -- mě braň!
}

accompaniment = \chordmode {
        s1*2 |
        \repeat volta 3 {
          f1 | g2:m c:7 | f1 | g2:m c:7 |
          c1:7 | c1 | f1 | c1:7 |
          f1 | g2:m c:7 | f1 | g2:m c:7 |
          f1 | f2. a4:7 | d4:m a2.:m | c1:7 |
          f1 | f2 d:m | g2:m c4. d8:7 | g1:m |
          f1 | f1 | bes2 c:7 | f1 |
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
