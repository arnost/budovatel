\version "2.24.0"
\header {
        title = "Píseň výstavby"
        composer = "Kurt Schwaen"
        poet = "Walther Victor, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 247–250. V tisku čtyřhlasá sazba (soprán a alt
% v houslovém, tenor a bas v basovém klíči) bez akordových značek a bez označení tempa; zapsán jen soprán.
% 1. a 2. sloka se zpívají na opakovaný díl, 3. sloka má vlastní, delší nápěv (s. 249–250).
% Tečkovaný oblouček v 9. taktu platí jen pro 2. sloku („zla-tým“).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key a \major \tempo 4=96
        \autoBeamOff
        \partial 4
        \repeat volta 2 {
    e4 | a4 e8. e16 a4 a8 b | cis'4 b a a8 b | cis'8[( a]) b cis' d'4 cis'8. cis'16 | b4 a r e |
    a4 e8 e a4 a8 b | c'!4 b8 b a4 a8 b | c'8[( a]) b cis'! d'4 cis'8. cis'16 | b4 a r a8 b |
    cis'4 b8 cis' d'[( cis']) d' e' | fis'4 e'8 d' cis'4 a8 b | cis'4 b8[( cis']) e'[( d']) cis' a | b4( cis') r e |
    a4 e8. e16 a4 a8 b | cis'4 b a e'8[( b]) | e'8[( a]) e' e' d'4 e'8 e' | e'2.
        }
    e4 | a4 e8. e16 a4 a8 b | cis'4 b8~ b a4 a8 b | cis'8[( a]) b cis' d'4 cis'8. cis'16 | b4 a r e8. e16 |
    a4 e8. e16 a4 a8 b | cis'4 b8 b a4 a8 b | cis'8[( a]) b cis' d'4 cis'8. cis'16 | b4 a r a8 b |
    cis'4 b8[( cis']) d'[( cis']) d' e' | fis'4 e'8[( d']) cis'4 a8 b | cis'4 b8 cis' e'[( d']) cis' a | b4( cis') r e |
    a4 e8. e16 a4 a8 b | cis'4 b a e'8[( b]) | e'8[( a]) e'[( cis']) e'4 e'8[( b]) | a'2. \bar "|."
}

text = \lyricmode {
  \set stanza = "1."
  V~mé pís -- ni se o -- zý -- vá no -- vý čas, kdy i prá -- ce i ži -- vot zní no -- vě.
  Dny han -- by už ko -- neč -- ně mi -- nu -- ly nás, kdy jen vl -- kem byl člo -- vě -- ku člo -- věk.
  A kdy v~po -- tu -- pě, te -- ro -- ru, vraž -- dě -- ní, lid ne -- směl svo -- bod -- ně vy -- de -- chnout.
  Slyš, bra -- tře můj, slo -- vo teď no -- vé znít: Buď člo -- vě -- kem, vztyč hla -- vu svou!
  \set stanza = "3."
  V~mé pís -- ni se o -- zý -- vá no -- vý čas, kte -- rý u -- kut je z~bí -- dy a stra -- stí,
  kte -- rý zro -- dil se z~ne -- zlom -- né jis -- to -- ty mas, no -- vý svět bu -- de teď na -- ší vla -- stí.
  Se vší krá -- sou svou, kte -- rá zdo -- bí jej, se vším bo -- hat -- stvím teď bu -- de náš.
  Jsi člo -- vě -- kem, svo -- bod -- nou pí -- seň pěj, Jsi člo -- věk, mí -- ru stráž.
}

textB = \lyricmode {
  \set stanza = "2."
  V~mé pís -- ni se o -- zý -- vá no -- vý čas, kdy lid v~ze -- mi si sám ho -- spo -- da -- ří.
  Jsou to -- vár -- ny tvo -- je, je tvůj s~po -- lí klas, už ti ne -- sa -- jí krev o -- tro -- ká -- ři.
  Ty už zla -- tým _ se ne -- kla -- níš te -- la -- tům, kte -- rá ne -- sou jen řin -- kot pout.
  Ty sám svůj si, bra -- tře, teď sta -- víš dům. Jsi člo -- věk a znáš ce -- nu svou.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
