\version "2.24.0"
\header {
        title = "Píseň gardistů"
        composer = "Kim Sun-Nam"
        poet = "Lim-Hua, český text J. Urban"
        arranger = "upravil J. Kapr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 109–110. Tisk je sborová úprava (J. Kapr);
% zde jen horní (melodický) hlas. Dvoutaktová instrumentální předehra, instrumentální běhy v nižším
% hlase a ozvěna nižšího hlasu „(stát, v boji stát)“ v 4. taktu vynechány.
% Značky „C 5/2“ a „G 5/4“ přepsány jako c:sus2 a g:sus4.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key c \major \tempo "Živě" 4=126
  c'4. d'16( c') g4 g | e4 e8 g c4 c | c8. d16 e8 g a4 e | gis2.( c'8) r8 |
  c'4. d'16( c') a4 a | gis4 gis8 gis e4 e | c8. d16 e8 g a4 e' | d'2~ d'8 r8 r4 |
  e'4 e'8. e'16 a8 a a4 | e'4 e'8. e'16 a8 a a4 | d'8. d'16 d'8 d' g8. a16 g8 g | g2. r4 |
  c'4. d'16( c') g4 g | e4 e8 a a4 c | c8. d16 e8 g a4 e' | d'2~ d'8 r8 r4 |
  g4. c'8 e'2 | e'4 d'8 c' g2 | g8. a16 g8 a g4 e' | c'2. r4 \bar "|."
}

text = \lyricmode {
  Dán byl roz -- kaz: vždy vpře -- du bý -- ti,
  ja -- ko před -- voj v_bo -- ji stát, __
  přes ho -- ry a přes mo -- ře jí -- ti,
  stá -- le smě -- le vpřed se brát. __
  Svo -- bo -- du chce -- me mít, ví -- těz -- ství jdem si vzít.
  Dá -- me vla -- sti rá -- di ži -- vot svůj.
  Vů -- le v_nás je o -- ce -- li tvrd -- ší.
  Stá -- le smě -- le vpřed se brát. __
  Náš je cíl: z_Ko -- re -- je své mí -- ti pev -- ný li -- du stát.
}

accompaniment = \chordmode {
  c1 | c1:6 | c1:6 | c1:aug |
  f2 a2:m | e1:7 | a2:m d2:7 | g1 |
  c2:7 c2:6 | c2:7 c2:6 | f2:6 g2:6 | g1:6 |
  f2:6 g2:m | c1:6 | a2:m d2:7 | g1 |
  c1:sus2 | c2.:sus2 e4:m | g2:sus4 g2:6 | c1:sus2 |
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
