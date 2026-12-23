\version "2.24.0"
\header {
        title = "Jsme pro mír!"
        composer = "Serafim Tulikov"
        poet = "Alexandr Žarov, český text Kamil Bednář"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 50–51. Refrén je v tisku dvojhlasý, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Bojovně" 4=108
        \autoBeamOff
  b,8. b,16 d8. cis16 b,4 r | b,8. d16 e8. cis16 fis4 r |
  b4-- b-- a-- b-- | fis2 ~ fis8 r r4 |
  e8. e16 g8. fis16 e4 r | e8. g16 a8. fis16 b4 r |
  cis'4 cis' cis' b | fis2( a) \bar "||"
  \mark \markup \italic "Refrén"
  d'8. d'16 d'4 ~ d'8 r a4 | d'4 a d' cis' |
  b8. b16 b4 ~ b8 r fis4 | b4 fis b a |
  e4 e d' cis'8 b | a4 b g8([ fis]) e4 |
  d8 r r8. d16 a4. a8 | b4. b8 cis'2 |
  d'8. d'16 d'4 ~ d'8 r a4 | d'4 a d' cis' |
  b8. b16 b4 ~ b8 r fis4 | b4 fis b a |
  e4 e d' cis'8([ b]) | a4 b g8([ fis]) a4 |
  d'2 ~ d'8 r r4 \bar "|."
}

text = \lyricmode {
Vše -- chen svě -- ta lid s~ná -- mi bu -- de bdít,
chrá -- nit mír a svět!
Svor -- ný hlas náš slyš: ne -- str -- pí -- me již
no -- vé vál -- ky běd!
Jsme pro mír a na -- še pí -- seň do svě -- ta ať roz -- le -- tí se,
v~srd -- cích li -- dí ať ší -- ří sa -- mý jas!
Bez báz -- ně vpřed za mír!
Vá -- lek ať se lid -- stvo zba -- ví, ce -- lý svět ať mír jen sla -- ví,
na -- še vů -- le žu -- lo -- vá je hráz!
}

accompaniment = \chordmode {
  b4:m fis:7 b2:m | b4:m fis:7 b2:m |
  g2 d4 e:m7 | fis2.:7 b4:7 |
  e4:m b:7 e2:m | e4:m b:7 e2:m |
  cis1:7 | fis2 a:7 |
  d2. a4:7 | d4 a:7 d fis:7 |
  b2.:m fis4:7 | b4:m fis:7 b2:7 |
  e1:m | d4 b:m e:m a:7 |
  d1 | g2 a:7 |
  d2. a4:7 | d4 a:7 d fis:7 |
  b2.:m fis4:7 | b4:m fis:7 b2:m |
  e1:m | d4 b:m e:m a:7 |
  d1 |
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
