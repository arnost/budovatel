\version "2.24.0"
\header {
        title = "Vaše láska, vy matky a ženy"
        composer = "podle staré písně"
        poet = "F. Petřík"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 260–261, bez předehry smyčců.
% Refrén (do Fine) – sloka („Verse 1 a 2 strofa“) – D.C. al Fine.

refren = \fixed c' {
  c'4 a8 g f4 g8 a | d4 d r d8 d |
  d'4 bes8 bes g4 f8 f | e2 r4 c8 c |
  c4 d8 e f4 g8 a | d4 bes r a8 g |
  c'4 d'8 c' bes4 a8 g | a2 r4 c8 c |
  c4 d8 e f4 g8 a | d4 bes r a8 g |
  c'4 c8 c bes4 a8 g | f2.
}

sloka = \fixed c' {
  a,4 |
  d4 d8 e f( e) d( f) | a4 a r a, |
  d4 d8 f a g f e | d2 r4 c |
  c'4 c'8 bes a4 a8 g | a4.( g8) f4 \breathe e |
  d4 d8 d g4 bes8 bes | a2 r4 r8 a,8 |
  d8 d r d f4 e8 e | d4 d r a,8( a,) |
  d4 d8 f a g f e | d2 r4 c |
  c'4 c'8 bes a4 a8 g | a4.( g8) f4 \breathe e8( e) |
  d4 d8 d g4 bes8( bes) | a2.
}

melody = {
        \clef treble
        \time 4/4 \key f \major \tempo "Volně" 4=84
        \autoBeamOff
  \partial 4 c'8^\markup { \italic "Refrén" } c'8 |
  \refren
  \tag #'layout { \textEndMark \markup { \italic "Fine" } \bar "||" }
  \sloka
  \tag #'layout { \bar "|." \textEndMark \markup { \italic "D.C. al Fine" } }
  \tag #'midi { c'8 c'8 \refren \bar "|." }
}

text = \lyricmode {
Va -- še lás -- ka, vy mat -- ky a že -- ny, nad zlou
tmou do -- ve -- de zví -- tě -- zit, s_od -- va --
hou po -- sta -- ví -- te nám ze -- mi, v_kte -- ré bu -- de -- me
jen v_mí -- ru žít, s_od -- va -- hou po -- sta -- ví -- te nám
ze -- mi, v_kte -- ré bu -- de -- me jen v_mí -- ru žít.
Za -- zní -- li ja -- ko před ro -- ky du -- tý krok od --
dí -- lů se všech stran, vál -- ka zno -- vu po -- ve -- de
kro -- ky a stra -- šli -- vá smrt se -- vře dlaň, pak,
že -- ny, po -- zor na ta voj -- ska, kte -- rá se na
ce -- stách hro -- ma -- dí, po -- slech -- ně -- te, co srd -- ce
ří -- ká, jež va -- ru -- je vás a bdí.
}

refrenChords = \chordmode {
  f4 a4:m d2:m | d4:m7 bes2. |
  bes4 g4:m c4:7 d4:m | c1 |
  f4 c4:7 f4 c4 | bes4 g2.:m |
  c4 bes4 c4:7 c4 | f1 |
  c4 c4:7 f2 | d4:m7 g2:m c4 |
  c4 c4:7 c2 | f2.
}

slokaChords = \chordmode {
  a4 |
  d1:m | d2:m a2:m |
  d2.:m a4 | d2:m c2 |
  f2. a4:m | d2.:m a4 |
  d2:m g2:m | a1 |
  d2.:m a4 | d2:m a2 |
  d2.:m a4 | d2:m c2 |
  f1 | d2.:m a4 |
  d2:m g2:m | a2.:7
}

accompaniment = {
  \chordmode { \partial 4 s4 } \refrenChords \slokaChords
  \tag #'midi { s4 \refrenChords }
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \removeWithTag #'midi \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new ChordNames \removeWithTag #'layout \accompaniment
          \new Voice { \removeWithTag #'layout \melody }
        >>
        \midi { }
}
