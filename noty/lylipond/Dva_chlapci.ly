\version "2.24.0"
\header {
        title = "Dva chlapci"
        subtitle = "Častuška"
        composer = "Alfred Gradstein"
        poet = "Helena Kołaczkowska, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 210–211. V tisku dvojhlas; hlasy se střídají:
% slova sloky („Založili se dva chlapci“) zpívá horní hlas, odpověď („plácli do dlaní“, „ten se ože-“) spodní hlas,
% druhý hlas k tomu zpívá „ram pam“. Zde je zapsán vždy hlas se slovy sloky, „ram pam“ vynecháno.
% Sloky 1.–3. na repetici, 4. sloka má vlastní pokračování.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Živě a vesele" 4=104
        \autoBeamOff
  \repeat volta 3 {
    b8 d' d' b | a8. b16 c'8 a | d8. d16 e8 fis | g2 |
    b8 d' d' b | a8. b16 c'8 a | d8. d16 e8 fis | g8 b d'4 |
    e'8. c'16 b8 a | g2 | g8 d d b | a8. fis16 d8 d |
    d8. d16 c'8 c' | b4 d' | b8 d d b | a8. b16 a8 fis |
    a8. g16 fis8 e | d4 d |
  }
  b8 d' d' b | a8. b16 c'8 a | d8. e16 eis8 fis | g2 |
  a8. b16 c'8 a | b8. c'16 b8 g | a8. b16 c'8 a | b2\fermata |
  b8 a a c' | c'8. b16 b8 d' | d'8. c'16 c'8 e' | d'4 g' |
  e'8. e'16 d'8 c' | b8. b16 c'8 b | a8. a16 fis8 d | g8[( b]) d'4 |
  c'8 e' e'4 | d'8 g' g'4 | d'8. c'16 b8 a | g4 g \bar "|."
}

text = \lyricmode {
  \set stanza = "1." Za -- lo -- ži -- li se dva chlap -- ci, plác -- li do dla -- ní,
  že kdo dří -- ve skon -- čí prá -- ci, ten se o -- že -- ní,
  hej, hej, ten se o -- že -- ní.
  Je -- den chla -- pec mos -- ty kle -- nul v~ne -- u -- stá -- lém sho -- nu,
  dru -- hý za -- se do -- my sta -- věl z~že -- le -- zo -- be -- to -- nu.
  \set stanza = "4." Za -- lo -- ži -- li se dva chlap -- ci, chtě -- li že -- nit se,
  pro prá -- ci však za -- po -- mně -- li na děv -- čát -- ko své.
  A -- le o -- na ne -- če -- ka -- la, ne -- chmu -- ři -- la lí -- ce,
  na zá -- vo -- dě se z~ní sta -- la slav -- ná ú -- der -- ni -- ce.
  Slav -- ná ú -- der -- ni -- ce, slav -- ná ú -- der -- ni -- ce.
}

textB = \lyricmode {
  \set stanza = "2." Za -- lo -- ži -- li se dva chlap -- ci, plác -- li do dla -- ně,
  že kdo dří -- ve skon -- čí prá -- ci, děv -- če do -- sta -- ne,
  hej, hej, děv -- če do -- sta -- ne.
  Je -- den chla -- pec most po -- sta -- vil, po -- tom dru -- hý, tře -- tí,
  ne -- vši -- ml si při své prá -- ci, jak ty ro -- ky le -- tí.
}

textC = \lyricmode {
  \set stanza = "3." Za -- lo -- ži -- li se dva chlap -- ci, kaž -- dý byl jak buk,
  že kdo dří -- ve skon -- čí prá -- ci, půj -- de na svat -- bu,
  hej, hej, půj -- de na svat -- bu.
  Dru -- hý chla -- pec do -- my sta -- věl, po -- sta -- vil půl měs -- ta,
  že však na prá -- ci jen my -- slil, dny po -- čí -- tat pře -- stal.
}

accompaniment = \chordmode {
  \repeat volta 3 {
    g2 | a2:m | d2:7 | g2 |
    g2 | a2:m | d2:7 | g2 |
    c4 d4:7 | g2 | g2 | d2 |
    d2 | g2 | g2 | d2 |
    a2:m | d2 |
  }
  g2 | a2:m | d2 | g2 |
  d2:7 | g4. e8:m | a2:m | b2:7 |
  d2:7 | g2 | d4. d8:aug | g2 |
  c2 | g2 | d2 | g2 |
  c2 | g2 | d2:7 | g2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
          \new Lyrics \lyricsto "one" \textC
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
