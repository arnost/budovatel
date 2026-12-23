\version "2.24.0"
\header {
        title = "Kluci úderníci"
        composer = "Jan Kapr"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 146–150. V tisku je předehra
% a mezihra (zde pomlky) a od „Hola hej“ dvoj- až trojhlasá sazba ve dvou osnovách,
% zde jen horní (melodický) hlas. Malé noty pro 2. sloku vynechány. Volání „Juch!“
% je v tisku nota s křížkovou hlavičkou.

melody = \fixed c' {
        \clef treble
        \time 3/8 \key d \minor \tempo "Rychlý valčík" 4. = 64
        \autoBeamOff
  R4.*3 | r8^\markup { \small "Solo (chlapec)" } a bes |
  \repeat volta 2 {
    \mark \markup { \musicglyph "scripts.segno" }
    c'8. a16 c'8 | bes8 g bes | a8 d r | r8 e f | g4 g8 |
    r8 f8. e16 | d8 r16 f a8~ | a8 a8. bes16 | c'8 a c' | bes8 g bes |
    a4 f8 | r8 a b | c'8. b16 a8 | b8. a16 gis8 | a8 r r |
    r8^\markup { \small "(Chlapci)" } c' d' | c'8 r16 c c8 | c8 g bes | a8 f r |
    r8 c' d' | c'8. c16 c8 | c8 g bes | a4. |
    r8 a bes | c'8 a c' | bes8 g bes | a8 d r | r8 e f | g4 g8 | r8 f g | a8 bes a |
    r8^\markup { \small "(Dívky)" } d'\fermata b\fermata \bar "||"
    \time 2/4 \key d \major \tempo "(v tempu)" 4 = 96
    a4. fis8 | d4. fis8 | e8. a16 a8 a | r4 fis8 a |
    g8 a b r | b4 a8. g16 | fis8 a d' r | r4 d'8 b |
    a4. fis8 | d4. fis8 | e8 a a a | r4 g8 a |
    b8 g a b | cis'4 e' |
    \time 3/8
    d'4. | R4. | R4. | r8^\markup { \small "Solo" } a bes |
  }
  \key d \minor
  c'8 a c' | bes8 g bes | a4 d8 | r8 e f | g4 g8 |
  r8 f8. e16 | d8. f16 a8 | r8^\markup { \small "(Všichni)" } a bes | c'8 a c' | bes8 g bes |
  a4 f8 | r8 a b | c'8. b16 a8 | b8. a16 gis8 | a8 r4 |
  r8 c' d' | c'8. c16 c8 | c8 g bes | a4 f8 |
  r8 c' d' | c'8. c16 c8 | c8 g bes | a8 r4 |
  r8 a bes | c'8. a16 c'8 | bes8 g bes | a4 d8 | r8 e f | g4 g8 | r8 f g |
  \tempo "trochu zvolnit" 4. = 56
  a8 bes a |
  r8 d'\fermata b\fermata \bar "||"
  \time 2/4 \key d \major \tempo "v tempu" 4 = 96
  a4. fis8 | d4 fis8 r | e8. a16 a8 a | r4 fis8 a |
  g8 r b r | b4 a8 g | fis8 a d'4~ | d'8 r d' b |
  a8 r r fis | d4 fis | e8 a a a | r4 g8 a |
  b8. g16 a8 b | cis'8 e'4. | d'8 r r4 |
  \tag #'layout { \xNote a'8 r r4 }
  \tag #'midi { r2 } \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Je -- dnou zrá -- na, když slu -- níč -- ko spa -- lo,
ti -- chem bou -- ří au -- to ves -- ni -- cí,
ná -- hle jak by se vše ro -- ze -- smá -- lo:
z_dí -- len při -- je -- li ú -- der -- ní -- ci.
„Ho -- la hej, vstá -- vej -- te, už jsme ta -- dy!“
zpí -- va -- jí v_o -- kna všech sta -- ve -- ní.
„Jde -- me o -- pra -- vit tra -- kto -- rů va -- dy,
o -- še -- tří -- me je -- jich zra -- ně -- ní.“
Ho -- la hou, už jsou tu ú -- der -- ní -- ci,
hned do prá -- _ ce jdou vši -- chni ja -- ko kat,
ho -- la hou, je slá -- va na ves -- ni -- ci,
tyh -- le klu -- ky vi -- dí kaž -- dý rád.
\set stanza = "2."
Pí -- seň
}

textB = \lyricmode {
\skip 8 \skip 8
ú -- der -- ky hla -- ho -- lí ná -- vsí,
u -- mí zlá -- kat mlá -- dež, do -- spě -- lé.
Ryt -- mus prá -- ce je sly -- šet až za vsí,
co na tom, že je dnes ne -- dě -- le?
„Ho -- la hej, my vám svou prá -- ci dá -- me
a vy nám za -- se po -- šle -- te chléb,
vždyť my spo -- leč -- né he -- slo přec má -- me:
u nás ni -- kdo ne -- smí hla -- do -- vět!“
\repeat unfold 40 { \skip 8 }
\set stanza = "3."
Když se na -- ve -- čer kraj za -- tměl stí -- nem,
ú -- der -- ní -- ci prá -- ci skon -- či -- li:
„Však to do dí -- len včas ješ -- tě stih -- nem,“
a hned v_sá -- le se roz -- to -- či -- li.
Až do půl -- no -- ci mu -- zi -- ka hrá -- la,
ce -- lá ves při -- šla jim dě -- ko -- vat.
„Dí -- ky, sou -- dru -- zi, za va -- ši prá -- ci,
bu -- dem dlou -- ho, dlou -- ho vzpo -- mí -- nat.“
Ho -- la hou, ach klu -- ci ú -- der -- ní -- ci,
do -- ved -- li jste všem stro -- jům ži -- vot dát,
za to však, za to však na ves -- ni -- ci,
všech -- na dív -- čí srd -- ce po -- lá -- mat.
Juch!
}

accompaniment = \chordmode {
  d4.:m | a4.:7 | d4.:m | a4.:7 |
  \repeat volta 2 {
    d4.:m7 | es4.:7 | d4.:m6 | d4.:m | g4.:m |
    a4.:7 | d4.:m | d4.:m | f4. | c4.:7 |
    f4. | d4.:m | a4.:m | e4.:7 | a4.:m |
    a4.:m | c4.:7 | c4.:7 | f4. |
    f4. | c4.:7 | c4.:7 | f4. |
    a4.:7 | d4.:m | es4.:7 | d4.:m6 | d4.:m | g4.:m | g4.:m6 | a4.:7 |
    a8:7 b:m g |
    d2 | e2:7 | a2:7 | a4:7 dis:dim7 |
    a2:7 | a2:7 | d2 | d4 g:7 |
    d2 | e2:7 | a8 a4.:7 | b2:7 |
    e2:m | a2:7 |
    d4. | a4.:7 | d4.:m | a4.:7 |
  }
  d4.:m7 | es4.:7 | f4. | d4.:m | g4.:m |
  a4.:7 | d4.:m | c4.:7 | f4. | c4.:7 |
  f4. | d4.:m | a4.:m | e4.:7 | a4.:m |
  a4.:m | c4.:7 | c4.:7 | f4. |
  f4. | c4.:7 | c4.:7 | f4. |
  a4.:7 | d4.:m7 | es4.:7 | d4.:m6 | d4.:m | g4.:m | g4.:m6 |
  a4.:7 |
  a8:7 b:m g |
  d2 | e2:7 | a2:7 | a4:7 dis:dim7 |
  a2:7 | a2:7 | d2 | d4 g:7 |
  d2 | e2:7 | a4 a:7 | b2:7 |
  e2:m | a2:7 | d2 | d2 |
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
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
