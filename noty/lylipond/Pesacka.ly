\version "2.24.0"
\header {
        title = "Pěšácká"
        composer = "Miloš Sedmidubský"
        poet = "Miloš Sedmidubský"
}

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \minor \tempo "Pochodem, pevně" 4=116
  \tag #'layout { <a, d f>4 q q q }
  \tag #'midi { r1 }
  \bar ".|:"
  a,4 d2 e4 | f2 d4 e8 f | g4 g f g |
  \tag #'layout { << { \voiceOne a4 r r a } \new Voice { \voiceTwo a2 s2 } >> \oneVoice }
  \tag #'midi { a4 r r a } |
  c'2 g4 a8 bes | a4 g f d | g f e d |
  \tag #'layout { << { \voiceOne e4 r r2 } \new Voice { \voiceTwo e2 s2 } >> \oneVoice }
  \tag #'midi { e4 r r2 } \bar "||"
  \key d \major
  a2^\markup { \italic "Refrén" } b4 a | d8 e fis2 fis4 | b2~ b8 a g fis | e4 r r2 |
  fis2 cis4 e | d e fis gis | a2 b4 e | a2 r |
  a4 r b a | d8 e fis4 r fis | b2 fis4 a | g4 r r g8 b |
  e'2~ e'8 d' cis' b | a4 g fis b | a4. a8 b4 a | fis4 r r a8 d' |
  e'2~ e'8 d' cis' b | a4 g fis b | a4. a8 b4 a | d'4 r r2 \bar "|."
}

text = \lyricmode {
\repeat unfold 4 { \skip 1 }
\set stanza = "1."
Pě -- šá -- ci, vzhů -- ru, vy -- ra -- zí -- me na po -- chod,
my s~pí -- snič -- kou se ne -- le -- ká -- me a -- ni hor a vod.
S~ú -- smě -- vem jde -- me dál, nás pí -- seň ve -- de vpřed,
náš po -- chod ne -- za -- sta -- ví sníh a -- ni mráz.
Zbraň na -- še sa -- mo -- pal a s~ní jas -- ný hled,
kdo by s~ná -- mi chtěl si ně -- co za -- čít, sám si zlo -- mí vaz,
kdo by s~ná -- mi chtěl si ně -- co za -- čít, sám si zlo -- mí vaz.
}

accompaniment = \chordmode {
  d1:m
  d1:m | d1:m | c1 | f1 |
  c1 | a2:7 d2:m | g1:m | a1 |
  d1 | d1 | b1 | e1:m |
  fis1 | b1:m | a2/e e2:7 | a1 |
  d1 | d1 | b1:7 | e1:m |
  g1 | d2 b2 | a1 | d1 |
  g1 | d2 b2 | a1:7 | d1 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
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
