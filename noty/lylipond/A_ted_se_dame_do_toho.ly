\version "2.24.0"
\header {
        title = "A teď se dáme do toho"
        subtitle = "Píseň ze soutěže ROH"
        composer = "Saša Razov"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 16–17.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key d \major \tempo "Pochodem" 4=112
        \autoBeamOff
  a4 a8. fis16 | g4 g8. e16 | fis4 fis8. d16 | e4 e8. cis16 |
  d4 a'8 fis | e4 e8 fis | d4 r | R2 |
  b'4 b8. g16 | a4 a8. fis16 | g4 g8. e16 | fis4 fis8. dis16 |
  e4 b'8 g | e4 fis8 g | e4 r | r8 e fis g |
  a4 a | a a | d2 | a4. g8 | fis4 fis | b b | e,4 r |
  r8 d d e | fis4 fis | fis fis | a2 |
  d,4 d8 e | fis4 d8 e | fis4 e8 d | a'4 r |
  r8^"Refrén" fis fis g \bar "||"
  a4 a8. b16 | a8 g fis e | d4 d | r8 fis fis g |
  a4 a8. b16 | a8 g fis e | d4 r | r8 d d d |
  d'4 d8. e16 | d8 e d b | a4 a | r8 a a a |
  bes4 bes | bes8 f! d f | a4 r | r8 fis fis g |
  a4 a8. b16 | a8 g fis e | d4 d | r8 fis fis g |
  a4 a8. b16 | a8 g fis e | d2~ | d8 d d d |
  d'4 d8. e16 | d8 e d b | a4 a | r8 fis fis g |
  a4 a8. b16 | a8 g fis e | d2~ | d8 d d d |
  d'4 d8. e16 | d8 e d b | a4 a | r8 fis fis8. g16 |
  a4 a8. b16 | a8 g fis e | d4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Nač bys má mi -- lá si vě -- ne -- ček vi -- la, když
teď si tě ne -- mo -- hu vzít?
Já smím, mé děv -- če, dnes pro -- za -- tím je -- ště
jen s~lo -- pa -- tou na ran -- de jít,
ne -- my -- sli dnes na mi -- lo -- vá -- ní a na sva -- teb -- ní kvas,
sta -- čí jen tep -- lé po -- u -- smá -- ní,
až pů -- jdeš do prá -- ce ved -- le nás.
A teď se do to -- ho dá -- me pl -- nou pa -- rou,
vez -- mem si krum -- páč a mal -- tu, o -- lo -- vo,
zbou -- rá -- me nej -- dřív tu ba -- ra -- biz -- nu sta -- rou
a za -- čnem sta -- vět z~grun -- tu na no -- vo.
O -- hni -- vé tří -- sky nám bu -- dou lí -- tat z~trá -- mu,
dě -- kov -- ná pí -- seň ke slun -- ci po -- le -- tí, __
ka -- ždý z~nás mu -- sí být sta -- vi -- te -- lem chrá -- mu,
kde lid -- stva prá -- ci nám lá -- ska po -- svě -- tí. __
Kaž -- dý z~nás mu -- sí být sta -- vi -- te -- lem chrá -- mu,
kde lid -- stva prá -- ci nám lá -- ska po -- svě -- tí.
}

textB = \lyricmode {
\set stanza = "2."
Ko -- lik je plá -- če a ko -- lik je bo -- lu a
ko -- lik je v~ži -- vo -- tě ran!
Ty půj -- dem má mi -- lá vy -- ho -- jit spo -- lu
a spla -- tí -- me ži -- vo -- tu daň.
My~v mla -- dých ru -- kou sí -- lu má -- me a v~srd -- cích ru -- dý květ,
a když to všech -- no li -- dem dá -- me,
mu -- sí -- me vy -- kou -- pit z~bí -- dy svět.
}

accompaniment = \chordmode {
  d2 | a:7 | d | a:7 |
  d2 | a:7 | d | d |
  g2 | b:7 | e:m | b:7 |
  e2:m | e:m | a:7 | a:7 |
  d2 | d | d | d | d | b:7 | a:7 |
  a2:7 | d | b:m | d |
  d2 | d | d | a:7 |
  a2:7 |
  d2 | a:7 | d | d |
  d2 | a:7 | d | d:7 |
  g2 | g | d | d |
  bes2 | bes | a:7 | a:7 |
  d2 | a:7 | d | d |
  d2 | a:7 | d | d:7 |
  g2 | g | d | d |
  a2:7 | a:7 | d | d:7 |
  g2 | g | d | d |
  a2:7 | a:7 | d |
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
