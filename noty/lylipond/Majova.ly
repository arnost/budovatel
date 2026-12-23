\version "2.24.0"
\header {
        title = "Májová"
        composer = "Václav Dobiáš"
        poet = "Vilém Závada"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 153–154. Tisk nemá
% označení tempa. Závěrečný tón ve 2. voltě je v tisku oktáva d1/d2,
% v MIDI hraje jen horní tón.

melody =  \relative c' {
        \clef treble
        \time 2/4 \key d \major \tempo 4=100
        \autoBeamOff
d8 d e a, | fis'4 a | g8 a bes4 | a4 r |
fis8 fis gis cis, | a'4 cis | b8 cis d4 | cis4 r |
\mark \markup \small "Refrén"
\repeat volta 2 {
  b4 b | d4. b8 | a8 g fis g | a2 |
  g8 fis e fis | g4 a |
}
\alternative {
  { fis2~ | fis4 r }
  { \tag #'layout { <d d'>2~ | <d d'>4 r }
    \tag #'midi { d'2~ | d4 r } }
}
\bar "|."
}

text = \lyricmode {
Mi -- lá, mo -- je mi -- lá, do -- bře je mi
na té na -- ší krás -- né rod -- né ze -- mi.
Já -- sej, zpí -- vej, náš pra -- po -- re, vlaj,
sla -- ví -- me dnes Prv -- ní máj. máj.
}

accompaniment = \chordmode {
d4 a | d2 | a2:6 | d2 |
fis4:m cis | fis2:m | e2 | a2 |
\repeat volta 2 {
  g2 | g2 | d2 | d2 |
  a2 | a2 |
}
\alternative {
  { d2 | d2 }
  { d2 | d2 }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
