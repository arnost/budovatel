\version "2.24.0"
\header {
        title = "Armáda míru"
        composer = "Serafim Tulikov"
        poet = "G. Rublov, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 34–35. Refrén je v tisku dvoj- až trojhlasý, zde jen
% horní hlas sboru; výkřiky „ej!“ a „e“ části sboru nad ním (g'', e'', d'', fis'') jsou vynechány, „ech“ zůstává v textu.
% V 7. taktu má tisk místo posledního a' šestnáctiny na výběr a (malá nota v závorce).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \major \tempo "Pochodem" 4=116
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  fis4 a8. fis16 b4. fis8 | a8. g16 fis8. a16 e4 fis |
  b,4 d8. fis16 b4. d'8 | cis'8. cis'16 b8. cis'16 fis2 |
  e4 g8. b16 e'4. d'8 | cis'8. a16 b8. cis'16 d'4 a8. d16 |
  b8. b16 a8. b16 e8 fis16([ g]) a8. a16 | d2 ~ d8 r
  \mark \markup \italic "Refrén" d'8^"Sbor" c' |
  b8. c'16 d'4 ~ d'8 d' c' b | a8 r d4 b a |
  e8. e16 b4 ~ b8 b a a | d'4( e') d' c' |
  b8. c'16 d'4 ~ d'8 c' b a | e4 e b b |
  a8. b16 cis'4 ~ cis'8 b a e' | d'2 ~ d'8 r r4 \bar "|."
}

text = \lyricmode {
Mí -- ro -- vou prá -- ci brá -- ní -- me svou pě -- stí,
své slav -- né dí -- lo kaž -- dý u -- há -- jí!
Ar -- má -- da mí -- ru, svo -- bo -- dy a ště -- stí
nám v~ce -- lém svě -- tě s~lás -- kou ří -- ka -- jí.
Za slu -- neč -- ný mír a za svůj lid, ech,
šli jsme ví -- těz -- ství si vy -- do -- být!
Vel -- ký Sta -- li -- ne, tví sy -- no -- vé, ech,
chrá -- ní mír a prá -- ci ze -- mě své.
}

accompaniment = \chordmode {
  d2 b2 | a2. fis4:7 |
  b1:m | a2 fis2:7 |
  e1:m | a2 d2 |
  g4 a2. | d1 |
  g1 | d2 b2:7 |
  e2.:m a4:7 | d1 |
  g2. b4:7 | e1:m |
  fis2.:m a4:7 | d1 |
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
