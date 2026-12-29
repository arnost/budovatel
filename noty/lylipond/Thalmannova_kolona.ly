\version "2.24.0"
\header {
        title = "Thälmannova kolona"
        composer = "Paul Dessau"
        poet = "Gudrun Kabisch, česky J. Sládek"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 236–237. V tisku akordová sazba (melodie nahoře)
% bez akordových značek; zapsán jen horní, melodický hlas. Repetice od 1. taktu, poslední průchod končí
% značkou „Konec“ (v MIDI poslední průchod bez předtaktí).

bodyA = {
    g4 g a8. a16 g8. a16 | b4 b r d8. d16 |
    g4 g b8. b16 a8. a16 | g2 r4 d8. d16 |
    a4 b c'8. c'16 d'8. c'16 | b4 b r a8. g16 |
    fis4 g a8. a16 b8. cis'16 | d'2 r4 d4 |
    g2^\markup { \italic "Refrén" } g4 g | g2 r4 g |
    a2 b4 c' | b2 r4 g |
    c'4 c'8.[ g16] c'4 d'8[ e'] | d'2. r4 |
    d'1-^ |
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo 4=112
        \autoBeamOff
  \partial 4 d8.\f d16 |
  \tag #'layout {
    \repeat volta 3 { \bodyA d'4-.^\markup { \italic "Konec" } r r d8. d16 | }
  }
  \tag #'midi {
    \repeat volta 3 { \bodyA }
    \alternative { { d'4-. r r d8. d16 | } { d'4-. r r2 \bar "|." } }
  }
}

text = \lyricmode {
  \set stanza = "1."
  Na špa -- něl -- ském ne -- bi hvěz -- dy bled -- nou,
  zá -- ko -- py nám zja -- snil rá -- na svit.
  Teď je nu -- tno jen se po -- roz -- hléd -- nout
  a k~no -- vé -- mu bo -- ji vy -- ra -- zit.
  Vpřed za do -- mov můj a za dál -- nou zem,
  my svo -- bo -- du vy -- bo -- ju -- jem, vol -- nost.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
