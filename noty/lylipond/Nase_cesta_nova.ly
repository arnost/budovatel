\version "2.24.0"
\header {
        title = "Naše cesta nová"
        composer = "Jiří Srnka"
        poet = "Jan Noha"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 96–97. V tisku dvojhlas, zde jen horní (melodický) hlas.
% Tisk nemá označení tempa.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \major
        \set Score.tempoHideNote = ##t \tempo 4=100
        \autoBeamOff \set melismaBusyProperties = #'()
  d8. e16 fis8 g | a8 fis r8 d16 e | fis8 g fis4 | e4. r8 |
  d8. e16 fis8 g | a8 fis r8 d16 e | fis8 g fis4 | e4. r8 |
  g4. a8 | b8 b a g | fis8 fis g4 | a4 r |
  e4. fis8 | g8 g fis e | fis8 e d4 | e4 r |
  a2 | d2 | e8. fis16 g8 a | fis4 r | d8. e16 fis8 g |
  a4 r | a8. a16 g8 fis | e8 a a r | a8. a16 g8 fis |
  e4 r | g8. a16 b8 cis' | d'4 b | a2 | fis2 |
  b4 g | fis4 e | a2 | R2 | g8. a16 b8 cis' | d'4 b |
  a2 | fis2 | b4 g | fis4 e | d4 r | R2 \bar "||"
  \key g \major
  \repeat volta 2 {
    d4^"Refrén" d | g4 g | a2 | b2 | c'4 b | a2 |
    g2~ | g4 r | d'4 d' | b4 d' | e'2 | d'2 |
    c'4 b | g2 | a2~ | a4 r |
  }
  \repeat volta 2 {
    c'4 d' | e'4 r | d'4 d'8. c'16 | b4 g | e'4 c' | b4 a |
  }
  \alternative {
    { b8. a16 b8 c' | d'4 r | }
    { b8. d'16 c'8 a | g2~ | g4 r \bar "|." }
  }
}

text = \lyricmode {
Če -- ská řeč je zpěv -- ná, mí -- rem na -- dě -- je -- mi,
ja -- ko hrad -- ba pev -- ná há -- jí -- me svou ze -- mi.
Na -- še ze -- mě vo -- ní ja -- ko rů -- že,
ob -- da -- ru -- je krá -- sou že -- ny, mu -- že.
Náš cíl: člo -- věk ra -- dost -- ný krá -- če -- jí -- cí vpřed,
sí -- la je -- ho od -- va -- hy mě -- ní ži -- vot, svět.
Sou -- tě -- ží -- me s~kaž -- dým rá -- di ve hře po -- cti -- vé,
ob -- há -- jí -- me svo -- ji ze -- mi v~prá -- ci nej -- dří -- ve.
Na -- še kro -- ky zpě -- vem mí -- ru zně -- jí, __
ví -- rou mi -- li -- o -- nů a na -- dě -- jí, __
v~ra -- do -- sti a bez ú -- na -- vy no -- vý ži -- vot
ště -- stí sta -- ví všem,
ště -- stí sta -- ví všem. __
}

accompaniment = \chordmode {
  d2 d d a
  d2 d d a
  e2:m a:7 d d
  e2:m a:7 e4 e:7 a2
  d2 b:m e4:m a d2 b:m
  fis2:m g a d4 g
  a2 e:m e4:m a:7 d2 b:m
  e2:m a:7 d b:7 e:m e4:m a:7
  d2 b:m e:m a:7 d4 g d2
  \repeat volta 2 {
    g2 e:m d g c d:7
    g2 g g e:m c g
    d4:7 g a2:7 d d
  }
  \repeat volta 2 {
    a2:m d:7 g e:m a:m d4/a d:7
  }
  \alternative {
    { g2 e:7 }
    { g4 d:7 g2 g }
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
