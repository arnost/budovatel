\version "2.24.0"
\header {
        title = "Přísaha míru"
        composer = "Aram Chačaturjan"
        poet = "G. Rublov, český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 60–63. Refrén (sbor) je v tisku vícehlasý, zde jen horní (melodický) hlas.
% Forma podle tisku: sloka – refrén 2× (1. a 2. volta) – D. S. na další sloku; po poslední sloce místo 2. volty „Konec“.
% MIDI hraje celou píseň se třemi slokami.

przPickup = \relative c' { r2 r8 b8 cis d | }
przSloka = \relative c' {
  e4. fis8 g4 e8. g16 | b4 b r8 b,8 cis dis | e4. fis8 g4 e8 g | d'1 |
  e,4 dis8. e16 c'4 b8 a | g4 e8. g16 b4 g | a4 g8. fis16 a4 g8 fis | e8( dis) e g b2 |
  e,4 dis8 e e'4 d8 c | b4 g8 e b'4 g | fis4 fis8. fis16 fis4 eis8 fis | b4 fis8. g16 e2 |
}
przRefren = \relative c'' {
  d2~ d8. e16 d8. cis16 | d2 b4 g8. a16 | b2~ b8. c16 b8. ais16 | b2 g |
  g2~ g8 e fis g | a2 r8 fis g a |
}
przVoltaI = \relative c'' { ais4 fis fis8( d'4) cis8 | b4 c cis d | }
przVoltaII = \relative c'' { ais4 fis d'4. cis8 | b2~ b8 b,^"SOLO" cis dis | }
przKonec = \relative c'' { ais4 fis fis'2~ | fis4 fis b,2~ | b8 r r4 r2 | }

melody = {
  \clef treble
  \time 4/4 \key g \major \tempo "Pochodovým tempem" 4=112
  \tag #'layout {
    \przPickup \bar "||" \mark \markup { \musicglyph "scripts.segno" }
    \przSloka \bar "||"
    \repeat volta 2 { <>^"SBOR" \przRefren }
    \alternative {
      { \przVoltaI }
      { \przVoltaII \textEndMark \markup \small \italic "D. S." }
    }
    \bar "||" \mark \markup { \musicglyph "scripts.segno" \small \italic " Konec" }
    \przKonec \bar "|."
  }
  \tag #'midi {
    \przPickup
    \przSloka \przRefren \przVoltaI \przRefren \przVoltaII
    \przSloka \przRefren \przVoltaI \przRefren \przVoltaII
    \przSloka \przRefren \przVoltaI \przRefren \przKonec
  }
}

text = \lyricmode {
My bo -- ju -- jem dnes za ště -- stí svě -- ta, my zbu -- du -- jem všem zlům vál -- ky hráz!
Dej slo -- vo, sou -- dru -- hu, boj do -- veď k~cí -- li, ať ze -- mi ne -- spá -- lí o -- heň a mráz,
ať v~po -- hro -- mách ne -- ztra -- tí všech -- ny sí -- ly, dej slo -- vo, sou -- dru -- hu, buď jed -- ním z~nás!
V~bo -- ji zví -- tě -- zí -- me, svě -- tu mír my po -- sta -- ví -- me,
v~ten di -- vo -- ký čas kdo -- ko -- li z~nás za prav -- du ži -- vot slo -- ží,
}

textb = \lyricmode {
\repeat unfold 61 { \skip 1 }
mí -- ru pří -- sa -- há -- me, ú -- to -- kům se ne -- pod -- dá -- me,
vždyť ne -- mů -- že být moc -- něj -- ší
\repeat unfold 8 { \skip 1 }
štít, než svor -- ný lid! My za -- hře
štít, než svor -- ný lid!
}

przChPickup = \chordmode { s1 | }
przChSloka = \chordmode {
  e1:m | b1 | e1:m | b1 | a1:m | e1:m | a1:m | e2:m b4 e4:m |
  a1:m | e1:m | fis1 | b2 e2:m |
}
przChRefren = \chordmode { g1 | g1 | g1 | e1:m | c1 | a1 | }
przChVoltaI = \chordmode { fis1:7 | b4:7 a4:m cis4:7 d4:7 | }
przChVoltaII = \chordmode { fis1:7 | b1:m | }
przChKonec = \chordmode { fis1:7 | fis2:7 b2:m | b1:m | }

accompaniment = {
  \tag #'layout {
    \przChPickup \przChSloka
    \repeat volta 2 { \przChRefren }
    \alternative { { \przChVoltaI } { \przChVoltaII } }
    \przChKonec
  }
  \tag #'midi {
    \przChPickup
    \przChSloka \przChRefren \przChVoltaI \przChRefren \przChVoltaII
    \przChSloka \przChRefren \przChVoltaI \przChRefren \przChVoltaII
    \przChSloka \przChRefren \przChVoltaI \przChRefren \przChKonec
  }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" {
             \autoBeamOff
             \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
             \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textb
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
