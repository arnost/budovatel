\version "2.24.0"
\header {
        title = "Hymna prvního máje"
        composer = "Bojan Ikonomov"
        poet = "P. Matejev, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 136–137. Tisk je čtyřhlasá sborová úprava
% bez akordových značek; zde jen sopránový (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Slavnostně" 4=88
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \partial 4 a4 |
        d'2 a4 b4 | cis'4 b8. a16 fis4 e8. e16 | d8. d16 fis4 a4 g8 fis8 | e2 r4 a4 |
        d'2 a4 b4 | cis'4 b8. a16 fis4 fis8. fis16 | b8. b16 fis'4 e'4 cis'8. cis'16 | d'2 r4 fis4 |
        b4( d'4) cis'4 a4 | b2 fis4 g4 | a2 a4 fis4 | b4( fis'4) e'4 d'4 |
        cis'2 d'4 b4 | cis'2 r4 fis4 | g4( d'4) cis'4 b4 | a2 g4 a4 |
        b2 fis4 fis4 | b4( fis'4) e'4 d'4 | e'2 cis'4 b4 | cis'2 r4 \bar "|."
}

text = \lyricmode {
Sla -- ví slav -- nost lid v~krás -- ném má -- ji a
pra -- por má -- je po -- čal vlát. Šťast --
ní li -- dé se u -- smí -- va -- jí, vždyť
svo -- bod -- ný je je -- jich stát. V~ži --
lách na -- šich krev bi -- je vrou -- cí a
k~vý -- ším se zve -- dá náš duch. Ši --
rý pros -- tor nás ví -- tá zvou -- cí a
v~tvář va -- ne nám svě -- ží vzduch.
}

text_b = \lyricmode {
V~řa -- dách se -- vře -- ných jde -- me k~cí -- li
a zvu -- čí pís -- ně k~po -- cho -- dům, v~nás
ná -- rod náš, sou -- dru -- zi, sí -- lí
a k~ra -- dost -- něj -- ším ros -- te dnům. My
zvlád -- ne -- me pří -- rod -- ní sí -- ly
a ví -- tě -- zi v~prá -- ci chcem být, my
Bul -- har -- sko do -- ve -- dem k~cí -- li,
že v~pís -- ních sa -- mých bu -- de žít.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \text_b
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
