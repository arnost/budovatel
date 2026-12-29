\version "2.24.0"
\header {
        title = "Jaro"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 148–149; autor hudby ani bulharského textu není uveden.
% Tisk je trojhlas: dva hlasy v horní osnově, třetí hlas v dolní osnově drží dlouhé tóny na vlastní text
% („Čeká tě… Odkud ty…“). Zde jen melodie: v t. 1–12 horní hlas, v t. 13–20, kde horní hlas drží d'',
% spodní hlas horní osnovy, který nese text.

melody = \fixed c' {
        \clef treble
        \time 7/16 \key g \major \tempo "Svižně lehce" 8=168
        \autoBeamOff
        \set Timing.beatStructure = 2,2,3
        d'8 d' c' b16 | d'8 g a g16 | d'8 d' c' b16 | g8 e' d'8. |
        d'16[( e']) f'8 e' d'16 | c'16[( d']) e'8 d' c'16 |
        b16[( c']) d'8 c' b16 | e'8 e' d'8. |
        d'16[( e']) f'8 e' d'16 | c'16[( d']) e'8 d' c'16 |
        b16[( c']) d'8 c' b16 | d'8 a a8. |
        a16[( b]) c'8 b a16 | g16[( a]) b8 a g16 | a16[( b]) c'8 b a16 |
        d'16[( d' c' b]) a8 g16 |
        a16[( b]) c'8 b a16 | g16[( a]) b8 a g16 | a16[( b]) c'8 b a16 |
        b8 g a8. \bar "|."
}

text = \lyricmode {
Ja -- ro je tu! Vrať se s~ja -- rem, čá -- pe, při -- leť zpát -- ky zas!
Če -- ká na tě hníz -- do sta -- ré za ko -- mí -- nem ce -- lý čas!
Pou -- tá nás přec sta -- rá lás -- ka, kaž -- dé ja -- ro při -- lé -- táš
zpát -- ky v~do -- mov do Bul -- har -- ska z~ji -- hu, kde se o -- hří -- váš,
zpát -- ky v~do -- mov do Bul -- har -- ska, v~do -- mov, kde se o -- hří -- váš.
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
