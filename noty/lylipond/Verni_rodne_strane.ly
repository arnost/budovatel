\version "2.24.0"
\header {
        title = "Věrni rodné straně"
        composer = "Béla Tardos"
        poet = "Béla Tardos, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 352–353.
% Refrén je v tisku dvojhlasý s klavírní osnovou, zde jen horní hlas.
% Malé noty pro další sloky vynechány: osminové e'' v závorce na konci 3. taktu (předtaktí
% pro 2. sloku „i chrabré matky Koreje“) a malé h' v 5. taktu.
% Volty jsou v tisku označeny „1. 3.“ a „4.“ (2. sloka v označení chybí), zde 1.–3. a 4.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \minor \tempo "Volným pochodem" 4=104
        \autoBeamOff
        \repeat volta 4 {
          \key a \minor
          r2 r4 r8 e8 | a4 a c' a | b4 c' d' e' | f'4 e' d' c' |
          b4 a e8 r r g | a4 a c' a | b4 c' d' e' | f'4 e'8 d' c'4 b |
          a4 c' a r \bar "||"
          \key a \major
          cis'2^\markup { \italic "Refrén" } cis'4 a | fis'4 fis'8 fis' e'4 cis' |
          a4 a8 b cis'4 b8 a | b2. b4 | fis'4. fis'8 e'4 a |
          d'8 d'4. cis'4 fis8 gis | a4 a cis'8 b a e | fis2. fis4 |
          fis'4. fis'8 e'4 a | d'8 d'4. cis'4 cis'8 d' |
        }
        \alternative {
          \volta 1,2,3 { e'4 cis' e'8 d' cis' b | a2. r4 | }
          \volta 4 { e'4 cis' e'8 e' e' e' | cis'1\fermata \bar "|." }
        }
}

text = \lyricmode {
  My nad svou ze -- mí bdí -- me vša -- dy, ú -- der -- ná je na -- še pěst.
  A s~ban -- ké -- ři si ví -- me ra -- dy, trou -- fá -- me si je s~ces -- ty smést.
  Věr -- ni jsme své rod -- né stra -- ně, stou -- pá -- me s~ní za slun -- cem.
  Smrt zrád -- cům ne -- sli -- bu -- jem pla -- ně, když u -- de -- ří na na -- ši zem,
  smrt zrád -- cům ne -- sli -- bu -- jem pla -- ně, když
  u -- de -- ří na na -- ši zem.
  u -- de -- ří na na -- ši zem.
}

accompaniment = \chordmode {
  \repeat volta 4 {
    s2 s4. a8:m | a1:m | d2.:m a4:m | d2.:m a4:m |
    e4:m a4:m e2:m | a1:m | d2.:m a4:m | d2:m a4:m e4:m |
    a4:m d2:m e4:7 |
    a1 | d2 a2 |
    d2 a2 | e1 | d2 a2 |
    d8 d4.:m a4 d4 | a2 e4. cis8:m | fis1 |
    d2 a2 | d2 fis2:m |
  }
  \alternative {
    \volta 1,2,3 { a4 e2.:7 | a1 | }
    \volta 4 { a4 e2.:7 | a1 | }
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
