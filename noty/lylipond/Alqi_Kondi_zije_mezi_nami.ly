\version "2.24.0"
\header {
        title = "Alqi Kondi žije mezi námi"
        composer = "Dhora Leka"
        poet = "český text Kamil Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 412–413. Pomlka na začátku taktů
% refrénu je v tisku nezřetelná; zapsána jako osminová s tečkou, aby takt vycházel.
% Poslední takt refrénu je v tisku neúplný (a8 r8) – zachováno.

kratky = \set Timing.measureLength = #(ly:make-moment 1/4)
normalni = \set Timing.measureLength = #(ly:make-moment 2/4)

melody = {
        \clef treble
        \time 2/4 \key c \major \tempo "Volně ale pevně" 4=80
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy tieMelismaBusy)
        \partial 4 e'4 |
        a'4 c''4 | e''2~ | e''8 r8 f''4 | d''4 f''4 | e''2 |
        a'8 r8 e'4 | gis'4 a'4 | c''4 b'4 | d''4 c''4 | a'2~ | a'8 r8 e''4 |
        c''4 d''4 | e''4 e''4 | f''4 e''4 | d''2 | b'2~ | b'8 r8 d''4 |
        e''4 f''4 | e''2 | dis''2 | e''2~ | e''8 r8 e'4 | a'4 c''4 |
        e''2~ | e''8 r8 f''4 | d''4 f''4 | e''2 | a'2~ | a'8 r8 e''4 |
        dis''4 c''4 | b'4 c''4 | a'4 gis'8[( a'8]) | b'2~ | b'8 r8 a'4 |
        c''4 b'4 | d''4 c''4 | d''4 f''4 | e''2~ | e''8 r8 d''4 |
        e''4 f''4 | e''4 d''4 | c''4( b'4) | a'2~ | a'8 r8 r4 |
        \repeat volta 2 {
          \mark \markup { \italic "Refrén" }
          r8. a'16 a'8. a'16 | c''4. b'8 | d''4. c''8 | a'4 a'4 |
          r8. e''16 e''8. e''16 | a''4. g''8 | f''4. g''8 | e''4~ e''8 r8 |
          r4 e''8. e''16 | d''4 c''8. c''16 | d''8. c''16 b'4 | b'4~ b'8 r8 |
          r8. c''16 c''8. d''16 | e''4. d''8 | b'4. c''8 | a'2~ |
          \kratky a'8 r8 \normalni
        }
}

text = \lyricmode {
Když zprá -- va zlá k~nám do -- šla zdá -- li,
stín na vše pad jak čer -- ná stráž.
A zár -- mu -- tek nás v~srd -- cích pá -- lí,
že pa -- dl Al -- qi náš.
A bo -- les -- tí se o -- ko lesk -- ne
a do -- jat sl -- zí kaž -- dý _ z~nás
a po -- hnu -- tím se lá -- me hlas
a srd -- ce bu -- ší tesk -- _ ně.
A mlá -- dež ža -- lo -- zpěv ti zpí -- vá,
žes pro smrt, Al -- qi Kon -- di, zrál,
však ve tmách se již ro -- ze -- dní -- vá,
vždyť s~ná -- mi, Al -- qi, ži -- ješ dál.
}

accompaniment = \chordmode {
        \partial 4 s4 |
        a2:m | a2:m | a2:m | d2:m | a2:m |
        a2:m | e2 | e2 | e2 | a2:m | a2:m |
        a2:m | a2:m | a2:m | d2:m | d2:m | d2:m |
        a2:m | a2:m | b2:7 | e2 | e2 | a2:m |
        a2:m | a2:m | d2:m | a2:m | a2:m | a2:m |
        b2:7 | b2:7 | b2:7 | e2 | e4 a4:m |
        a2:m | a2:m | d2:m | a2:m | a2:m |
        a2:m | a2:m | e2:7 | a2:m | a2:m |
        \repeat volta 2 {
          a2:m | a2:m | d2:m | a2:m |
          a2:m | a2:m | d2:m | a2:m |
          e2:7 | e2:7 | e2:7 | e2:7 |
          a2:m | a2:m | e2:7 | a2:m |
          \kratky a4:m \normalni
        }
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
