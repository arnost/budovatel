\version "2.24.0"
\header {
        title = "Brigádníci"
        composer = "Georgi Dimitrov"
        poet = "K. Bosev, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 145–147. Tisk je čtyřhlasá sborová úprava
% bez akordových značek; zde jen sopránový (melodický) hlas. V refrénu drží spodní hlasy dlouhé tóny
% na vlastní text („Republice — naší rodné —“), to je vynecháno.
% V 16. taktu není u třetí noty (d'') odrážka, podle předchozího dis'' by platil křížek; zde d''.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Svěžím pochodem" 4=116
        \autoBeamOff
        \partial 4 d8. d16 |
        b4 g c' b8.[( ais16]) | b4 g r e8. e16 |
        c'4 a e' d'8.[( cis'16]) | d'2~ d'4 \breathe b8. c'16 |
        d'4 g f'4. f'8 | e'4 e' r e'8. fis'16 |
        g'4 d' fis'8[( e']) d'[( cis']) | d'2~ d'4 b8. c'16 |
        d'4 g f'4. f'8 | e'4 e' r e'8. fis'16 |
        g'4 d' fis'8[( e']) d'[( c']) | b2~ b4
        \repeat volta 2 {
          e'8. d'16 |
          c'4 d2 d'8. c'16 | b4 d2 c'8. b16 |
          a4 gis a b | c'4( dis' d') e'8. d'16 |
          c'4 d2 d'8. c'16 | b4 d2 c'8. b16 |
          a4 d d'4. c'8 | b2~ b4
        }
}

text = \lyricmode {
S~nad -- še -- ním a s~chu -- tí __ k~prá -- ci a s~pra --
po -- ry nad hla -- vou __ jde -- me
vol -- ni ja -- ko ptá -- ci, jde -- me
s~pís -- ní já -- sa -- vou. __ Jde -- me
vol -- ni ja -- ko ptá -- ci, jde -- me
s~pís -- ní já -- sa -- vou. __
Re -- pu -- bli -- ce na -- ší rod -- né, na -- ší
vlá -- dě li -- do -- vé, __ bri -- gád -- ní -- ci, za svo --
bod -- né dny své dej -- te srd -- ce své. __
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
