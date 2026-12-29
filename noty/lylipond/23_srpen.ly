\version "2.24.0"
\header {
        title = "23. srpen"
        composer = "Mircea Alexe"
        poet = "T. Uba, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 274–277. Tisk je zpěv (v refrénu dvojhlas)
% s klavírem; zde jen horní (melodický) hlas a akordové značky. V t. 24 („řád.“) má tisk jen
% půlovou notu a čtvrťovou, doplněno na půlovou s tečkou podle klavíru. Kodu (⊕) tisk zpívá
% po poslední sloce, zde jako poslední volta.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \minor \tempo 4=112
        \autoBeamOff
        \repeat volta 3 {
          c4 f8. aes16 c'4. bes8 | c'8. bes16 aes8 g8 f2 |
          ees4 aes8. c'16 ees'4 des'4 | c'2. r4 |
          f4 a8. c'16 f'4. ees'8 | f'8 ees'8 des'8 c'8 des'8 c'8 bes4 |
          c'4 bes8 aes8 g4 aes8 bes8 | c'2. r4 |
          f8 f8 a8. c'16 f'4. ees'8 | f'8 ees'8 des'8 c'8 des'8 c'8 bes4 |
          c'4 bes8 aes8 g4 aes8 g8 | f2 r4 ees4 \bar "||"
          aes4^\markup { \italic "Refrén" } c'8. bes16 aes8 r8 g4 | f4 des'8. c'16 bes8 r8 aes4 |
          g4 ees'8. des'16 c'8 r8 bes8 r8 | aes8 r8 c'8 r8 bes8 r8 ees4 |
          aes4 c'8. bes16 aes8 r8 g4 | f4 des'8. c'16 bes8 r8 aes4 |
          g4 ees'8. des'16 c'8 r8 bes8 r8 | aes2 r8 aes8 bes8 c'8 |
          des'4 des'4 f'4 ees'8. des'16 | c'4 c'4 ees'4 c'8. aes16 |
          bes4 bes4 c'4 d'4 | ees'2. ees4 |
          aes4 c'8. bes16 aes8 r8 g4 | f4 des'8. c'16 bes8 r8 aes4 |
          g4 ees'8. des'16 c'8 r8 ees8 r8 |
        }
        \alternative {
          { aes2. r4 | }
          { aes2.^\markup { \italic "Coda" } bes8 c'8 | des'4\< ees'4 f'4 g'4\! | aes'2.\fermata r4 \bar "|." }
        }
}

text = \lyricmode {
Mrač -- na a dým nad kra -- jem hor -- na -- tým,
ob -- zo -- ry za -- stře -- né.
Sta -- lin -- ské gar -- dy při -- šly s~let -- ním ú -- svi -- tem
o -- svo -- bo -- dit na -- ši zem.
Nic ne -- po -- ří -- di -- ly se so -- vět -- ským vo -- já -- kem
bo -- jův -- ky roz -- prá -- še -- né.
My šli bo -- jo -- vat a chrab -- ře ser -- vát,
svou ma -- teř -- skou stra -- nou ve -- de -- ni.
Náš lid z~měs -- ta vsí se sta -- li -- nov -- ci tu
zpe -- če -- til zbra -- tře -- ní.
Sta -- lin -- ský vzlet nás vpřed ve -- de k~bo -- ji.
Svět ať si zbro -- jí na -- po -- řád.
Náš hr -- din -- ný lid je ho -- tov se bít
za mou -- drý a šťast -- ný řád.
řád. Za mou -- drý a šťast -- ný řád.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          f1:m | c2:7 f2:m | aes2 ees2 | aes1 |
          f1 | f2 bes2:m | f2:m c2:7 | f1:m |
          f1 | f2 bes2:m | f2:m c2:7 | f2.:m ees4 |
          aes2. c4:7 | des2. bes4:7 | ees1 | aes2 ees2:7 |
          aes2. c4:7 | des2. d4:dim | ees1 | aes2.. aes8:7 |
          des1 | aes1 | bes1:7 | ees1 |
          aes2. c4:7 | des2. d4:dim | ees1 |
        }
        \alternative {
          { aes1 | }
          { aes1 | ees1:7 | aes1 | }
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
