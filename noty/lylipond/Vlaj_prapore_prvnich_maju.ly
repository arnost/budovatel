\version "2.24.0"
\header {
        title = "Vlaj, prapore prvních májů!"
        composer = "Georgi Dimitrov"
        poet = "L. Pipkov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 144–145. Tisk je čtyřhlasá sborová úprava
% bez akordových značek; zde jen sopránový (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Vesele" 4=112
        \autoBeamOff
        \partial 4 b8. a16 |
        g4. d8 c'4 b8[( d']) | a4 a r c'8. b16 |
        a4. e8 e'4 d'8[( c']) | b2 r4 g8. g16 |
        f'4. f'8 e'4 c' | e'8[( d']) d'4~ d'8 r c'8. d'16 |
        e'4 d' c' d' | e'2~ e'8 r g8. g16 |
        f'4. f'8 e'4 c' | e'8[( d']) d'4~ d'8 r c'8. d'16 |
        e'4 d' c' b8[( g]) | a2~ a8 r \bar "|."
}

text = \lyricmode {
Pra -- po -- re všech prv -- ních má -- jů, nad vla --
stí vlaj do mra -- ků! Ne -- pří --
te -- li od -- po -- ví -- me si -- lou
na -- šich bo -- dá -- ků! Ne -- pří --
te -- li od -- po -- ví -- me si -- lou
na -- šich bo -- dá -- ků!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new Voice { \melody }
        >>
        \midi { }
}
