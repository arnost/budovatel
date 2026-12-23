\version "2.24.0"
\header {
        title = "Letecká (Pochod letců)"
        composer = "Julius Chait"
        poet = "Pavel German"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 30–31; překladatel v tisku neuveden, tempo neoznačeno.
% Zvolání „jen výš!“ (t. 28–29) je v tisku v závorce jako nepovinný horní hlas – jen v zápisu, v MIDI ne.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major
        \once \omit Score.MetronomeMark \tempo 4=112
        \autoBeamOff
  r8 d e g | b4. d8 | d e e g | b4 b |
  r8 d e g | b4. d8 | d e e d | c'2~ |
  c'8 gis a b | c'4. b8 | a gis a ais | b4 g |
  r8 fis g b | b4 a | a8 fis g e | d2~ |
  d8 r d4 | e8 d r d | fis e r d | b4 g |
  r4 r8 b | b4 ais8 b | c'4 b | e2~ | e8 r r e |
  c'4 b8 a | a4 gis8 a |
  b4
  \tag #'layout {
    << { \voiceTwo g4 | r4 r8 d8 }
       \new Voice = "v1" { \autoBeamOff \voiceOne r8 \parenthesize d'8 | \parenthesize d'2 } >> \oneVoice
  }
  \tag #'midi { g4 | r4 r8 d8 } |
  cis4 e8 g | b4 a8. a16 | g2~ | g8 r r4 \bar "|."
}

text = \lyricmode {
My zro -- di -- li se k~nej -- smě -- lej -- ším či -- nům,
chcem vzdu -- chu pro -- stor pře -- mo -- ci ce -- lý
a ce -- lý ve -- smír do -- bý -- ti svým sy -- nům,
jak pro -- le -- tář -- ská čest to -- mu ve -- lí.
Jen vý -- še a vý -- še a vý -- še,
nad Pa -- mír i nad Kav -- kaz,
a vr -- tu -- le kaž -- dá si zpí -- vá:
My chrá -- ní -- me So -- vět -- ský svaz.
}

zvolani = \lyricmode { jen výš! }

accompaniment = \chordmode {
  g2 | g | g | g | g | g | g | d:7 |
  d:7 | d:7 | d:7 | g | g | d | a:7 | d |
  d | g | c4 d:7 | g2 |
  g | g | e:7 | a:m | a:m |
  d:7 | d:7 | g | g |
  a:7 | d:7 | g | g |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \with { alignAboveContext = "mel" } \lyricsto "v1" \zvolani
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
