\version "2.24.0"
\header {
        title = "Hymna 9. září"
        composer = "Ljubomir Pipkov"
        poet = "Božidar Božilov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 131–132. Tisk je čtyřhlasá sborová úprava
% bez akordových značek; zde jen sopránový (melodický) hlas. Obě volty mají v tisku jen tři doby,
% doplněno pomlkou.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Slavnostně" 4=80
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \partial 8 d8 |
        d'4 d'8. c'16 b4 b8. a16 | g4 fis8. e16 d4. d8 |
        g4 a8. b16 a4 a8. a16 | b4 a8. g16 a4. d8 |
        d'4 d'8. c'16 b4 b8. a16 | g4 fis8. e16 d4. d8 |
        d'2 e'2 | d'8[( c'8]) c'8 b8 d'4 d'8. d'16 |
        d'2 f'2 | e'8[( d'8]) d'8 c'8 d'4 d'8 d8 |
        b4 a8. a16 g4. d8 \bar "||" |
        \repeat volta 2 {
          d4^\markup { \italic "Refrén" } d8. d16 b4 a8. a16 | b4 c'8. c'16 e'4 d'8. d16 |
          d4 d8. d16 b4 a4 | b4 c'8. c'16 e'4 d'8. d'16 |
          d'2 e'2 | d'8 c'8 c'8 b8 d'4. d'8 |
          d'2 f'2 | e'8 d'8 d'8 c'8 d'4. d8 |
        }
        \alternative {
          { b4 a8. a16 g4 r4 | }
          { b4 a8. a16 g4 r4 \bar "|." }
        }
}

text = \lyricmode {
Ó, de -- vá -- tý zá -- ří, ty dni po -- vstá -- ní, kdy
vstal s~hně -- vem lid pro -- ti svým ty -- ra -- nům, ó,
dni smě -- lých du -- ší, ty sta -- teč -- ný dni, ó,
svát -- ku nej -- krás -- něj -- ší, svět -- lý
svát -- ku, vlád -- nou -- cí všem na -- šim os -- tat -- ním dnům. Ó,
de -- vá -- tý zá -- ří, ó, de -- vá -- tý zá -- ří, nechť
pla -- me -- ny tvé nám na vě -- ky zá -- ří, buď zá -- ří,
svět -- lým o -- bra -- zem, buď zá -- ří, v~bo -- ji ví -- tě -- zem pro
ná -- rod i zem. ná -- rod i zem.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
