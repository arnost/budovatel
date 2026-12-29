\version "2.24.0"
\header {
        title = "Hrdinové lidu"
        composer = "M. Goleminov"
        poet = "D. Poljanov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 141–143. Tisk je čtyřhlasá sborová úprava
% bez akordových značek; zde jen melodie (sopránový hlas). V trioletových úsecích („Jdem přes dávné
% otrocké zákony vpřed…“) drží soprán nad ostatními hlasy „Jen dál“ (dlouhé fis''), tam je zapsán
% horní z hlasů, které zpívají hlavní text. V 16. a 19. taktu chybí v tisku šestnáctina (b' r8 r8 | b'16),
% zde druhá pomlka s tečkou. Po Da Capo se zpívá 2. sloka a pak „Konec“.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Rozhodně" 4=100
        \autoBeamOff
        \partial 16 fis16 |
        b4 b8. cis'16 d'4 cis'8. e'16 | b4.( a8) b4 r8. d'16 |
        cis'4 b8. b16 e'8[( d']) cis' b | d'4( cis') r b |
        \repeat volta 2 {
          g'2 fis'4 b | g'4 g'8. g'16 fis'4 e'8. e'16 |
          fis'8. e'16 d'8. e'16 fis'8. e'16 d'4 |
        }
        \alternative {
          { e'4 d'8. cis'16 d'4 b | }
          { e'4 d'8. cis'16 d'4 fis | }
        }
        b4( a) b fis | d'4 cis'8. e'16 d'8[( cis']) b8. b16 |
        g'2 fis'4 r8. b16 | g'4 g'8. g'16 fis'4 \tuplet 3/2 { r4 b8 } |
        \tuplet 3/2 { b8 b b } \tuplet 3/2 { cis' cis' cis' } \tuplet 3/2 { d' d' d' } \tuplet 3/2 { e' r b } |
        \tuplet 3/2 { e' d' cis' } \tuplet 3/2 { d' cis' a } b8 r r8. b16 |
        g'2 fis'4 r8. b16 | g'4 g'8. g'16 fis'4 \tuplet 3/2 { r4 b8 } |
        \tuplet 3/2 { e' d' cis' } \tuplet 3/2 { d' cis' a } b8 r r8._\markup { \italic "Da Capo" } \bar "||"
        b16^\markup { \italic "Konec." } | g'2 fis'4. e'8 | fis'1~ | fis'8 r r4 r2 \bar "|."
}

text = \lyricmode {
My e -- po -- chy vzpou -- ry jsme sy -- ny, jíž
duch zá -- ří do na -- šich dní, v~níž
od -- vě -- ké tem -- no -- ty stí -- ny náš
ro -- zum na -- vždy za -- pla -- ší
svou po -- chod -- ní. V~níž
svou po -- chod -- ní. V~řa --
dách krá -- čí vpřed hr -- din -- ské le -- gi --
o -- ny, bez báz -- ně jdem vpřed. Jdem
přes dáv -- né o -- troc -- ké zá -- ko -- ny vpřed. Jdem
přes mo -- ře kr -- ve a běd. Bez báz -- ně my
s~pý -- chou jdem vpřed. Dál
přes mo -- ře kr -- ve a běd.
Je náš prv -- ní máj!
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
