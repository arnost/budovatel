\version "2.24.0"
\header {
        title = "Živ buď soudruh Stalin"
        composer = "F. Kutev"
        poet = "Asen Bosev"
        arranger = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 121–122. Úvod je v tisku dvojhlasý (sbor v t. 12–13
% odpovídá ozvěnou „geniální, v boji“), od t. 18 smíšený sbor; zde jen horní hlas.
% T. 27: v tisku b bez posuvky, podle značky B (bes dur) a t. 28 zde bes. T. 42: půlová nota v sopránu
% bez tečky (takt by měl jen tři doby), zde d''2. Druhé znamení segno před posledním taktem („Sláva!“)
% je opsáno z tisku, slovní pokyn k němu v tisku chybí.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key g \major \tempo "Maestoso" 4=80
        \autoBeamOff
  \repeat volta 2 {
    g4. d8 | g4 a | a g | c b | d4. c16([ d)] | e4 d |
    c4 b8([ c)] | a2 | r4 b8. b16 | g'4 fis | e d |
    d4 b | r4 cis8. cis16 | d4. d8 | e4 d8([ e)] | fis2~ | fis2 \bar "||"
    g4.^"Sbor" g8 | g4 fis | d e | b8([ c)] d4 | e4. d8 | g4 d |
    c4 b | a2 | r4 f8. f16 | bes4. bes8 | c4 bes | es d |
    r4 e8. e16 | f4. d8 | e4 f | fis2 |
  }
  \time 4/4
  \mark \markup { \musicglyph "scripts.segno" }
  \repeat volta 2 {
    d2 d4 e8 fis | g2 fis | e2( d4 e | b2) a |
    b2. cis4 | d2 fis | e2 d | a'1 |
  }
  d,2. d4 | g2. fis8([ g)] | a2 g4 fis | e1 |
  r2 r4 f8. f16 | c4. c8 f4. f8 | g1 | r2 r4 bes,8. bes16 |
  es4. es8 f4 es | as4 g r d,8. d16 | d4. d8 e4 g | a2. r4 \bar "||"
  \mark \markup { \musicglyph "scripts.segno" }
  b2 b\fermata \bar "|."
}

text = \lyricmode {
  Živ buď dlou -- ho sou -- druh Sta -- lin, Sta -- lin jas -- ný
  čer -- vá -- nek, Sta -- lin, vůd -- ce ge -- ni --
  ál -- ní, v~bo -- ji, v~mí -- ru, Sta -- lin rek.
  Živ buď dlou -- ho sou -- druh Sta -- lin, lás -- ku da -- li
  jsme mu svou, když jsme slav -- ně pří -- sa -- ha -- li
  di -- mit -- rov -- skou pří -- sa -- hou.
  Živ buď dlou -- ho sou -- druh Sta -- lin, smě -- lý o -- rel, kte -- rý vzlét.
  K~jas -- ným zítř -- kům, k~vel -- kým cí -- lům ve -- de Sta -- lin ce -- lý svět,
  k~jas -- ným zítř -- kům, k~vel -- kým cí -- lům ve -- de Sta -- lin ce -- lý svět!
  Slá -- va!
}

textII = \lyricmode {
  Živ buď dlou -- ho sou -- druh Sta -- lin, vůd -- ce, kte -- rý
  u -- čí lid sta -- vět dí -- lo ko -- mu --
  nis -- mu, v~němž se bu -- de šťast -- ně žít.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    g2 | g | g | c4 g | g2 | g |
    a2:m | d | g | g | c4 e |
    fis2 | fis | b:m | a | d | d |
    g2 | g | g | g | c | g |
    d4:7 g | d2 | g4:m f:7 | bes2 | f4 bes | es bes |
    g2:m | bes | e4:dim bes | d2:7 |
  }
  \repeat volta 2 {
    d1 | g2 d | a1 | b2:m d |
    g2. fis4:7 | b1:m | d:7 | a |
  }
  d1 | g | d | a |
  d1:m | f | c | bes |
  es2 bes4 es | as4 es2 d4 | d2 c4 g | d1:7 |
  g1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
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
