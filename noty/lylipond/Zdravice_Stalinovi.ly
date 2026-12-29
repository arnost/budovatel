\version "2.24.0"
\header {
        title = "Zdravice Stalinovi"
        composer = "György Kurtág"
        poet = "Rezső Baros, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 348–349. Tisk je dvouhlasá sborová úprava
% (horní a dolní osnova) bez akordových značek; zde jen melodie (horní hlas).
% Repetice od začátku platí pro tři sloky, „Konec“ se zpívá po poslední sloce.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \major \tempo "Prostě, radostně" 4=96
        \autoBeamOff
        \repeat volta 3 {
          e2 fis4 gis | gis4 gis8 b fis4. e8 |
          \time 2/4 dis8[( cis]) b,4 |
          \time 4/4 e4 e fis fis | gis1 | a2 b4 d' |
          cis'4 cis'8 e' b4 b | fis'4 cis'2 b4 | a4 a gis8[( b]) fis4 |
          e2 e'4 e' | e'4 d' cis'2 | e2 e'4 e' | e'4 d' a2 |
          b4. cis'8 a4 gis8 fis | e4 b8[( cis']) a4 a | cis'1 | cis'1 |
        }
        cis'1^\markup { \italic "Konec" } | d'1 | cis'1 \bar "|."
}

text = \lyricmode {
  Vstříc to -- bě já -- sa -- vě vzlé -- tá pí -- seň,
  to -- bě zpí -- vá zem. Střá -- sli jsme bí -- du a tí -- seň,
  ži -- jem teď mla -- dým ži -- vo -- tem.
  Li -- dé z~měst a vsí, z~ú -- va -- lů, z~pod -- le -- sí
  s~lá -- skou ří -- ka -- jí jed -- no slo -- vo Sta -- lin!
  Sta -- lin náš!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats { \new Voice { \melody } }
        \midi { }
}
