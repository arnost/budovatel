\version "2.24.0"
\header {
        title = "My všichni"
        composer = "V. Černík"
        poet = "V. Černík"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 40–41; píseň ze soutěže ROH. Jen melodie (1. hlas).

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo "Rázným pochodem" 4=116
        \autoBeamOff
  bes,4 es8 f g4. g8 | as8 as g fis g4 es |
  bes,4 g8 as bes4. bes8 | c'8 c' bes a bes4 r |
  es4 c'8 c' d'4. c'8 | c'8 bes bes a c'4 bes |
  g4 g8 g c'4. g8 | f8 f g f bes4 r |
  bes,4 es8 f g4. g8 | as8 as g fis g4 es |
  bes,4 g8 as bes4. bes8 | c'8 c' bes a bes4 r |
  es4 c'8 c' d'4. c'8 | c'8 bes bes as c'4 bes |
  g4 g8 g bes4. es8 | g8 g f f es4 r \bar "|."
}

text = \lyricmode {
\set stanza = "1."
My vši -- chni zná -- me spra -- ve -- dli -- vou ze -- mi,
v~níž ra -- dost -- no je žít i pra -- co -- vat,
kde hos -- po -- dář je, mi -- lo -- va -- ný vše -- mi,
kde pra -- por prá -- ce mů -- že hr -- dě vlát.
A za tu ze -- mi, za ty šťast -- né dě -- ti,
my do po -- lí a ša -- chet ko -- pat jdem,
nám pí -- seň prá -- ce nad hla -- va -- mi le -- tí
a ja -- ko chléb nám vo -- ní rod -- ná zem.
}

textB = \lyricmode {
\set stanza = "2."
Ra -- dost -- ným chva -- tem roz -- šu -- mí se lá -- ny,
když vy -- kve -- tou v~nich pe -- stré šát -- ky žen.
Ne -- zlom -- nou ví -- rou zvo -- ní kla -- div rá -- ny.
Tak zdra -- ví ven -- kov ho -- ši z~to -- vá -- ren.
Kdo po -- znat chceš tu u -- šlech -- ti -- lou ze -- mi,
kde ra -- dos -- tí je žít i pra -- co -- vat,
kde rov -- nost vlád -- ne me -- zi lid -- mi vše -- mi:
po -- moz i ty tu ze -- mi bu -- do -- vat!
}

accompaniment = \chordmode {
  es1 | as2 es | es1 | as2 es |
  as1 | es1 | c2:m as | f2:7 bes:7 |
  es1 | as2 es | es1 | as2 es |
  as2 bes:7 | es1 | c4:m es:aug es2 | bes2:7 es |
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
