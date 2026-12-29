\version "2.24.0"
\header {
        title = "Công nhân Viêt-Nam"
        subtitle = "Vietnamská revoluční píseň"
        composer = "Văn Cao"
        poet = "český text M. Kubr"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 442–443.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \major \tempo "Marcia con moto" 4=108
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionMelismaBusy)
\partial 4 a,4 |
d4 d8 e8 | fis4 a8 b8 | a4 a8 b8 | a4 d'4 | fis4 e8 fis8 | e4 fis4 | d2~ | d4 a,4 |
d4 d8 e8 | fis2 | d'8 d'8 b8 b8 | a4. a8 | d4. d8 | d4 d4 | a2~ | a4 a,4 |
fis8. fis16 fis8. fis16 | fis8 r8 d4 | e8. e16 e8. e16 | e8 r8 d4 | a8. a16 a8. a16 | b4.( a8) | fis2~ | fis8 r8 a,4 |
fis8. fis16 fis8. fis16 | fis8 r8 d4 | e8. e16 e8. e16 | e8 r8 d4 | b8. b16 b8. b16 | d'4.( b8) | a2~ | a4 a4 |
b4 b8 fis8 | fis4 fis4 | d'4 d'8 b8 | a2 | fis4 fis8 e8 | fis4 a4 | a2~ | a4 a,4 |
fis4. e8 | d4 a,4 | a4 a8 g8 | fis4 fis8 g8 | a4 fis4 | e4 a,4 | d2~ | d2 | d'4 d'4 |
d'4 b8 d'8 | b4 d'4 | a2 | b4. a8 | b4 d'4 | d'2~ | d'2 | b4 b4 | b4 a8 b8 | fis4 a4 |
a2 | fis4 fis4 | fis4 \tuplet 3/2 { e8([ fis8 e8]) } | d2~ | d4 r4 \bar "|."
}

text = \lyricmode {
My ve snu jsme vi -- dě -- li bo -- ha -- tou zem a ta by -- la svo -- bod -- ná.
Tam na dě -- ti své u -- smí -- val se den a ví -- tr zpí -- val nám.
Však v~do -- bu bo -- lest -- nou se změ -- nil ten -- to sen,
když při -- plu -- la loď z~dál -- ky.
Hlas zbra -- ně zlo -- věst -- né pak dlou -- ho kra -- jem zněl,
tvář bí -- dy do -- bře zná -- me.
Ty ča -- sy však kon -- čí pro ce -- lý svět!
Boj vol -- nost vrá -- tí všem a tí -- ha dlou -- hých u -- tr -- pe -- ní
bu -- de smut -- nou vzpo -- mín -- kou.
Střel -- bu sly -- šet je blíž a blíž, rá -- no sví -- tá nám.
Za Viet -- nam jde -- me ži -- vot dát, za ví -- těz -- ný lid!
}

accompaniment = \chordmode {
s4
d2 d2 fis2:m b2:m e2:7 a2:7 d2 d2
d2 d2 g2 d2 e2:7 e2:7 a2:7 a2:7
d2 d2 e2:m6 e2:m6 d2 a2 d2 d2
d2 d2 e2:m6 e2:m6 e2:7 e2:7 a2:7 a2:7
b2:m fis2:m b2:m fis2:m e2:9 e2:9 a2:7 a2:7
d2 d2 a2:7 b2:m fis2:m a2:7 d2 d2 g2
g2 g2 d2 g2 g2 d2 d2 b2:m b2:m fis2:m
fis2:m e2:9 a2:7 d2 d2
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
