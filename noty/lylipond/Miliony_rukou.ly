\version "2.24.0"
\header {
        title = "Miliony rukou"
        subtitle = "Miliony rąk"
        composer = "Edward Olearczyk"
        poet = "Krzysztof Gruszczyński, česky Erich Sojka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 78–79. V tisku dvojhlas, zde jen horní (melodický) hlas.
% V refrénu zpívá spodní hlas „V řadách jednotných, jednotných kráčí už“ dřív, horní hlas (melodie) nastupuje
% po pomlce „V řadách jednotných kráčí už“ – podložen je text horního hlasu.

melody = \relative c' {
        \clef treble
        \time 4/4 \key g \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 8 d8 |
  g4 fis e r8 d | g4 a b r8 d, | g4. d8 g4 b | e2 d4 r8 b |
  d4 c e,4. a8 | c4 b d,4. g8 | b4. b8 a4 g | fis4( g) a r8 d, |
  g4 fis e r8 d | g4 a b r8 d, | g4. d8 g4 b | e2 d4 r8 b |
  d4 c e r8 a, | c4 b d r8 g, | b4. a8 e4 fis | a2 g4 d8. d16 |
  e4 e8. g16 a4 fis8. d16 | b'4 g r d8. d16 | e4 fis8. g16 a4 b8. c16 |
  d2 r4 g,8. g16 | e'4 e8. e16 d4 c8. b16 | d4 c r b8. c16 | d4 b8. g16 d4 e8. fis16 |
  g2 r4 g8. g16 | e'4 e8. e16 d4 c8. b16 | d4 c r b8. c16 | d4 b8. g16 d4 e8. fis16 |
  g2 r4 r8 \bar "|."
}

text = \lyricmode {
Je ru -- kou sto a mi -- li -- on, však jed -- no srd -- ce pou -- ze.
Jdem sta -- vět dům, stát li -- do -- vý, den já -- sa -- vý jdem vzbou -- zet.
Zpěv ra -- dost -- ný, krok ti -- sí -- ců je sou -- druž -- ský a rá -- zný.
Jdem bu -- do -- vat svět zá -- ři -- vý, jdem ú -- kol pl -- nit krá -- sný.
Svě -- ta no -- vé -- ho zá -- kla -- dy kla -- dem,
mě -- sty, ves -- ni -- ce -- mi zní náš hlas.
V~řa -- dách jed -- not -- ných krá -- čí už mlá -- dež,
na -- še prá -- ce a zpěv po -- jí nás.
V~řa -- dách jed -- not -- ných krá -- čí už mlá -- dež,
na -- še prá -- ce a zpěv po -- jí nás.
}

textB = \lyricmode {
Sen dlou -- hých let nám kří -- dla dal a sí -- lu na -- ší pě -- sti.
Jdem sta -- vět dům, dům slu -- neč -- ný, my ú -- der -- ní -- ci ště -- stí.
Zem roz -- kvé -- tá kol do -- ko -- la a krás -- ní v~jar -- ní tou -- ze.
Je ru -- kou sto a mi -- li -- on, však jed -- no srd -- ce pou -- ze.
}

accompaniment = \chordmode {
  \partial 8 s8 |
  g2 c | g4 d g2 | g2 e:m | c2 g4. e8:7 |
  a2:m a4.:m d8:7 | g1 | e2:m7 a | d1:7 |
  g2 c | g4 d g2 | g2 e:m | c2 g |
  a2.:m d4 | g1 | e2:m7 a | d2:7 g |
  c4 a:m d2 | g1 | c2 d |
  g1 | c2 e:7 | a2.:m d4:7 | g2 d:7 |
  g1 | c2 e:7 | a2.:m d4:7 | g2 d:7 |
  g2 s4.
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
