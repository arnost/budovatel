\version "2.24.0"
\header {
        title = "Pochod dělnických sportovců"
        composer = "Jaroslav Hurt"
        poet = "Jaroslav Toman"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 102–103.
% Tisk má na koncích frází malé rytmické varianty pro jednotlivé sloky (držená nota místo čtvrťové s pauzou):
% „zpět“ ve 2. a 3. sloce c'2~c'8, „svět“ ve 3. sloce c'2~c'8, „kladiva“ ve 3. sloce a'2~a'8,
% „zářivá“ (uprostřed) ve 3. sloce f'4 r4. Noty odpovídají 1. sloce.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key f \major \tempo "Rázně a vesele" 4=116
        \autoBeamOff
  \partial 4 c8 f |
  \repeat volta 3 {
    a4 c' | a4 g | g4 f | r4 f8 e | d4 e | f4 g | c4 r | r4 c8 f |
    a4 c' | a4 g | f4 d | e4 f | g4 a | e4 d | c4 r | r4 c8 d |
    e4 e | r4 d8 e | f4 f | r4 e8 f | g4 g | f4 g | a4 r | r4 c8 f |
    a4 c' | a4 g | g4 f~ | f8 r e d | c4 f | a4 g | f2~ | f8 r c d |
    e4 e | r4 d8 e | f4 f | r4 e8 f | g4 g | f4 g | a4 r | r4 c8 f |
    a4 c' | a4 g | g4 f~ | f8 r e d | c4 f | a4 g |
  }
  \alternative {
    { f2~ | f8 r c f | }
    { f2~ | f8 r r4 \bar "|." }
  }
}

text = \lyricmode {
Pro nás ne -- ní prá -- ce dři -- nou, jde -- me vpřed a ni -- kdy zpět!
Dnes -- ka zpí -- vá -- me si ji -- nou pí -- seň, než znal sta -- rý svět.
Na -- še srd -- ce bu -- ší v~hru -- di prud -- ce ja -- ko kla -- di -- va,
je -- jich tlu -- kot k~ži -- tí vzbu -- dí po -- ko -- le -- ní zá -- ři -- vá,
na -- še srd -- ce bu -- ší v~hru -- di prud -- ce ja -- ko kla -- di -- va!
Je -- jich tlu -- kot k~ži -- tí vzbu -- dí po -- ko -- le -- ní zá -- ři -- vá.
Jed -- no ží!
}

accompaniment = \chordmode {
  \partial 4 s4
  \repeat volta 3 {
    f2 f4 c:7 f2 f bes4 c:7 f g:7 c2 c
    f2 f4 cis:dim7 d2:m a4:7 d:dim c2 g:7 c c
    c2:7 c:7 f f c:7 c:7 f f
    f2 a:7 d:m gis:dim7 f c:7 f f
    c2:7 c:7 f f c:7 c:7 f f
    f2 a:7 d:m gis:dim7 f c:7
  }
  \alternative {
    { f2 f }
    { f2 f }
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
