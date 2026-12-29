\version "2.24.0"
\header {
        title = "Tam u Volhy, u řeky"
        composer = "Valentin Makarov"
        poet = "J. Belinskij, český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 58–60. Sbor je v tisku vícehlasý, zde jen horní (melodický) hlas;
% v t. 11 je slabika „svou“ jen ve spodním hlase (horní má pomlku), zde vzata ze spodního hlasu.

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key f \major \tempo "Rychle, radostně" 4=132
\repeat volta 3 {
  \repeat volta 2 {
    c8->^"SOLO" c c8. bes16 a8 bes c4 | d8^"SBOR" c16( d) a4. r8 r4 |
    c8->^"SOLO" c c8. bes16 a8 bes c4 | d8^"SBOR" c16( d) a4. r8 r4 |
    bes8-.^"SOLO" bes-. c-.-> c-. bes-. bes-. g-.-> g-. | bes8-. bes-. c8.-> c16-. bes8-. bes-. g-> g-. |
    a8--^"Část sboru" g16( a) d,4 a'8 g16( a) d,4 | a'8^"Celý sbor" g16( a) c2~ c8 r |
  }
  \mark \markup \small \italic "Refrén"
  a8-- a bes4-> a\( e'8\) r | a,8-- a bes4-> a8 a\( e'8\) r |
  a,8-- a bes-> bes a a e' g, | a8 a bes4-> a8( c) e r |
  d8^"Ženské hlasy" d es4 d c8 r | d8 d es4 d8 d c r |
  d8-. d-. d-. d-. d-. d-. d-. d-. | d8-. d-. d-. d-. d-. d-. d-. d-. |
  e1( | a,8->) r r4 r r8 e\( | a8->\) r r4 r2 |
}
\mark \markup \small \italic "Konec"
c8 c c8. bes16 a8 bes c r | d8 d d c a c d r |
\time 3/4 e8 e f8.-> d16 d8 bes | \time 2/4 a8 f g c | \time 4/4 f2~ f8 r r4 \bar "|."
}

text = \lyricmode {
Tam u Vol -- hy, u ře -- ky, u ře -- ky
ště -- stí ro -- ste na vě -- ky, na vě -- ky.
Hr -- dě mů -- žem svě -- tu hlá -- sat, na -- še stav -- ba, to je krá -- sa,
zá -- zrak náš, zá -- zrak náš, zá -- zrak náš!
Be -- ton u -- klá -- dej, ne -- če -- kej, po -- spí -- chej,
be -- ton do -- bře u -- klá -- dej, svou lás -- ku prá -- ci dej!
Všich -- ni zpí -- vej -- te, s~ná -- mi se za -- směj -- te,
ja -- ko z~ru -- kou Sta -- cha -- no -- va ros -- te na -- še stav -- ba no -- vá!
Ech! E -- ech!
Za ště -- stím jdou ná -- ro -- dy, z~pouš -- tí bu -- dou za -- hra -- dy,
po -- sta -- ví -- me na ře -- ce dvě pře -- hra -- dy!
}

textb = \lyricmode {
Dá svou sí -- lu hla -- di -- na, hla -- di -- na
o -- ce -- lo -- vým tur -- bi -- nám, tur -- bi -- nám.
Stro -- jů pí -- seň roz -- le -- tí se, na -- še svět -- la roz -- sví -- tí se
v~dě -- di -- nách, v~dě -- di -- nách, v~pu -- sti -- nách!
}

accompaniment = \chordmode {
  \repeat volta 3 {
    \repeat volta 2 {
      f1 | bes4 d2.:m | f1 | bes4 d2.:m |
      bes1 | bes1 | a4 d4:m a4:7 d4:m | g4:7 c2. |
    }
    f4 bes f c | f4 bes f c | f4 bes f c | f4 bes f c |
    bes4 f:7 bes f | bes4 f:7 bes f | bes1 | bes1 |
    e1 | a1 | a1 |
  }
  f1 | d1:m | a4:m bes2 | f4 c:7 | f1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" {
             \autoBeamOff
             \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
             \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textb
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
