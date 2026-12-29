\version "2.24.0"
\header {
        title = "Radostná píseň republice"
        composer = "Ljubomir Pipkov"
        poet = "Mladen Isajev, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 138–139. Tisk je od 3. řádku dvojhlasý,
% hlasy se střídají v napodobování. Zapsán je hlas, který vede nápěv: v taktech 9–16 dolní hlas
% (horní tam drží výdrž d'' na „Hej“), jinde horní hlas. Text dolního hlasu je na stránce písně.

melody = \fixed c' {
        \clef treble
        \time 2/2 \key g \major \tempo "Vesele, živě" 2=100
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a2 | d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a2 |
        a4 b4 d'4 c'4 | b4 a8[( g8]) a4 a4 | a4 b4 d'4 c'4 | b4 a8[( g8]) e'4 e'4 |
        d4^\markup { \italic "dolní hlas" } a,4 d4 e4 | d4 c8[( b,8]) a,2 | d4 a,4 d4 e4 | d4 c8[( b,8]) a,2 |
        a,4 b,4 d4 c4 | b,4 a,8[( g,8]) a,4 a,4 | a,4 b,4 d4 c4 | b,4 a,8[( g,8]) e4 e4 |
        d'4^\markup { \italic "horní hlas" } a4 d'4 e'4 | d'4 c'8[( b8]) a2 | d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a2 |
        a4 b4 d'4 c'4 | b4 a8[( g8]) a4 a4 | a4 b4 d'4 c'4 | b4 a8[( g8]) e'4 e'4 |
        d'1 | d'8 d'8 a8 b8 c'8 d'8 e'4 | d'1 | d'8 d'8 a8 b8 c'8 d'8 e'4 |
        a4 a8 a8 a8[( b8]) c'4 | d'1 | a4 a8 a8 a8[( b8]) c'4 | d'4 d'4 c'4 b8[( c'8]) |
        d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a2 | d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a2 |
        a4 b4 d'4 c'4 | b4 a8[( g8]) a4 a4 | b4 b4 d'4 c'4 | b4 a8[( g8]) e'4 e'4 |
        d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a4 a4 | d'4 a4 d'4 e'4 | d'4 c'8[( b8]) a4 a4 |
        a4 b4 d'4 c'4 | b4 a8[( g8]) d'2 | d'4 e'4 fis'4 fis'4 | d'4 e'4 fis'2 \bar "|."
}

text = \lyricmode {
Bal -- ká -- ne ty rod -- ný náš, ju -- nác -- kou drž s~ná -- mi stráž!
Svo -- bo -- den pěj pí -- seň dí -- ků za li -- do -- vou re -- pub -- li -- ku.
Bal -- ká -- ne ty rod -- ný náš, ju -- nác -- kou drž s~ná -- mi stráž!
Svo -- bo -- den pěj pí -- seň dí -- ků za li -- do -- vou re -- pub -- li -- ku.
Ru -- dá hvěz -- do sviť nám, sviť, v~prá -- ci dej nám ví -- tě -- zit.
Na -- še vlast buď věč -- ným má -- jem, re -- pub -- li -- ka věč -- ným rá -- jem.
Hej, živ buď sou -- druh Di -- mi -- trov, hej, živ buď sou -- druh Di -- mi -- trov,
hej, zpí -- vá náš Bal -- kán, hej, zpí -- vá Bal -- kán, sou -- dru -- zi, vpřed.
Zpě -- vem zvuč -- te, po -- ho -- ří, ře -- ky, plá -- ně, po -- mo -- ří,
v~rod -- né ze -- mi ne -- ní ca -- ra, sou -- dru -- zi, zní pí -- seň ja -- ra.
Do -- kud slun -- ce bu -- de ho -- řet, a ši -- ro -- ce Čer -- né mo -- ře
vl -- nou o břeh bu -- de bít, bez ca -- rů my bu -- dem žít!
}

accompaniment = \chordmode {
        d1 | g4 c4 d2:7 | d1 | g4 c4 d2 |
        a2:m d2 | g4 c4 d2 | a2:m d2 | g4 c4 a2:7 |
        d1 | g4 c4 d2 | d1 | g4 c4 d2 |
        d1 | g4 c4 d2 | d1 | g4 c4 a2:7 |
        d1 | g4 c4 d2:7 | d1:7 | g4 c4 d2:7 |
        d1:7 | g4 c4 d2 | d2 a2:m | g2 c2 |
        d1 | d1 | d1 | d1 |
        a2:m d2 | g2 d2 | a2:m d4 a4:m | g2 c2 |
        d1 | d4 a4:m d2 | d1 | d4 a4:m d2 |
        d2 a2:m | a4:m g4 d4 a4:m | d1 | e2:m a2:m |
        d1 | d4 a4:m d2 | d4 a4:m d2 | d4 a4:m d2 |
        d4 a2.:m | e2:m d2 | d1 | d4 a4:m d2 |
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
