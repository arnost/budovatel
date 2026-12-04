\version "2.24.0"
\header {
        title = "Rozkvetlý den"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

% v MIDI jen melodie: z dvojhlasu (akordů) spodní hlas, který nese nápěv, horní je přidaný hlas
spodniHlas = #(define-music-function (m) (ly:music?)
  (map-some-music
    (lambda (x)
      (if (music-is-of-type? x 'event-chord)
          (let* ((els (ly:music-property x 'elements))
                 (notes (filter (lambda (e) (music-is-of-type? e 'note-event)) els))
                 (rest (filter (lambda (e) (not (music-is-of-type? e 'note-event))) els)))
            (if (> (length notes) 1)
                (begin (set! (ly:music-property x 'elements) (cons (car notes) rest)) x)
                #f))
          #f))
    m))

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key c \minor \tempo "Radostně, ne rychle" 4=100
c8. es16 c8 r r2 | bes8. c16 bes2. | as8 g f g as4 bes | g2. r4 |
as8 g f g as4 bes | g2 es4 r | es8 d c d es4 f | d2. r4 |
\repeat volta 2 {
\key c \minor
c'8. es16 c2. | bes8. c16 bes2. | as8 g f g as4 bes | g2. r4 |
as8 g f g as4 bes | g2 es4 r | es8 d c d es4 f | d2. r4 |
\key c \major
e2 d4 c | g'2 r8 g a b | c4 g f e | g2 r8 g a b |
c4 g f e | a g a g | f a g f8 e | d2. r4 |
<e g>2 <d a'>4 <c a'> | <g' b>2 r8 <g b> <a c> <b d> |
<c e>4 <g c> <f a> <e g> | <g b>2 r8 <g b> <a c> <b d> |
<c e>4 <g c> <e g> <c e> | <f a>8 <a c>4 q8 ~ q4 <f a> | d4 f f b, |
\tag #'layout { << { \voiceTwo d8 c d e } \new Voice { \voiceOne g2 } >> \oneVoice }
\tag #'midi { d8 c d e } g8 <g b> <a c> <b d> |
<c e>4 <g c> <e g> <c e> | <f a>8 <a c>4 q8 ~ q4 <f a> | d4 f f <g d'> |
}
\alternative {
  { c1 ~ | c4 r r2 }
  { c1 ~ | c1 ~ | c4 r r2 \bar "|." }
}
}

text = \lyricmode {
Bez chle -- ba nej -- de jíst a bez vo -- dy ne -- jde pít,
bez ra -- do -- sti ne -- lze zpí -- vat a bez lás -- ky ne -- jde žít.
Ať pr -- ší, či je mráz, ze ži -- vo -- ta vždyc -- ky má
je -- nom ten, kdo ži -- vot ži -- je, než ten, kte -- rý ne -- vní -- má,
že ka -- ždý den za -- čí -- ná tmou, kon -- čí slun -- cem,
sta -- čí se je -- nom tro -- chu po -- roz -- hléd -- nout, ko -- lik je ko -- lem krás,
dým z~to -- vá -- ren a hou -- fy dě -- tí nad pí -- skem,
ti -- sí -- cem vě -- cí ži -- vot roz -- kvé -- tá a roz -- ví -- jí se,
roz -- ví -- jí se v~nás, ti -- sí -- cem vě -- cí ži -- vot roz -- kvé -- tá
a roz -- ví -- jí se v~nás. v~nás.
}

textB = \lyricmode {
\repeat unfold 28 { \skip 1 }
Co při -- jde, až li -- dé za -- po -- me -- nou co je žal,
člo -- vě -- ku pak víc ne -- zbu -- de, než a -- by se stá -- le smál
na ka -- ždý den, kte -- rý mu kouk -- ne do o -- ken
se bu -- de mu -- set z~do -- mu po -- roz -- hléd -- nout, ko -- lik je ko -- lem krás,
den do -- ko -- řán je bo -- ha -- tý tak ja -- ko lán,
}

accompaniment = \chordmode {
c1:m c:m7 as2 bes:7 es1 as2 bes:7 es1 es2 c:m6 g1
\repeat volta 2 {
c1:m c:m7 f2:m7 bes:7 es1 f2:m7 bes:7 es1 es2 c:m6 g1
c1 g:7 c g:7 c a:7 d:m7 d2:m g:7
c1 g:7 c g:7
c1 f d2:m g:7 c1 c1 f d2:m7 g:7
}
\alternative {
  { c2 a4:m f c1 }
  { c1 c c }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textB
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \spodniHlas \removeWithTag #'layout \melody }
        >>
        \midi { }
}
