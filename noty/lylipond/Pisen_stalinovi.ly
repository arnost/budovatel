\version "2.24.0"
\header {
        title = "Píseň Stalinovi"
        composer = "Asen Karastojanov"
        poet = "Božidar Božilov"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 123. Refrén je v tisku dvojhlasý, zde jen horní hlas.
% T. 14: horní hlas má v tisku jen 3½ doby (bis'4. bez další noty, spodní hlas končí osminou fisis'),
% zde doplněna osminová pauza.

melody = \relative c' {
        \clef treble
        \time 4/4 \key e \major \tempo "Maestoso" 4=76
        \autoBeamOff
  e8. e16 e8. b16 gis'8. gis16 fis8. e16 | fis2( cis4) r |
  b8. b16 dis8. fis16 a8. a16 gis8. fis16 | b2 gis4 r |
  e8. e16 e8. e16 a8. gis16 a8. b16 | cis4( e2 cis4) |
  b8. b16 b8. gis16 a8. gis16 fis8 gis16([ a)] | b2~ b4 r \bar "||"
  e4. dis8 cis4. dis8 | e8 e dis cis b4. r8 |
  cis4. b8 a4. b8 | cis8 cis bis cis dis4 b |
  \repeat volta 2 {
    gis'4. fis8 e4. dis8 | cis8 cis dis cis bis4. r8 |
    cis8 cis b a gis fis gis([ b)] |
  }
  \alternative {
    { cis4 dis e( b) }
    { cis2 dis | e2. r4 \bar "|." }
  }
}

text = \lyricmode {
  Pís -- ně zpí -- vá pra -- cu -- jí -- cí lid
  v~na -- šich rod -- ných ho -- rách na Bal -- ká -- nu,
  o svo -- bo -- dě, v~níž je slad -- ko žít,
  o sta -- lin -- ském, věč -- ném již rá -- nu.
  Kéž nás Sta -- lin ve -- de stá -- le vpřed,
  v~prá -- ci, v~bit -- vách ať se zo -- ce -- lí -- me.
  Sta -- li -- no -- vi chce -- me věr -- ni být,
  ja -- ko je -- mu byl věr -- ný Di -- mit -- rov!
  Di -- mit -- rov!
}

accompaniment = \chordmode {
  e1 | fis | b:7 | e |
  a1 | a | e2 b:7 | b1:7 |
  e2 a | a e | cis fis:m | fis4:m gis2 b4:7 |
  \repeat volta 2 {
    e1 | a4 b:7 gis2 | cis4:m b:7 e2 |
  }
  \alternative {
    { a4 b:7 e2 }
    { a2 b:7 | e1 }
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
