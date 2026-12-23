\version "2.24.0"
\header {
        title = "Zpěv národa"
        composer = "Karel K. Chvalovský"
        poet = "E. Prkno"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 136–137. Sólo a pak sbor (v tisku
% dvojhlasý, zde horní hlas), který opakuje druhou polovinu sloky. Sólový hlas „Hurá“
% nad sborem pro 4. sloku vynechán.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key g \major \tempo "Mírně rychle" 4=100
        \autoBeamOff
  \repeat volta 4 {
    g4^\markup { \small "Solo" } g8 g | fis8 e fis g | e2~ | e4 r |
    b4 b8 b | a8 g a b | g2~ | g4 r |
    b4 b8 b | b8 fis g a | g4 b8 b | b8 e fis g |
    fis4 b8 b | b8 a g fis | e4 b | b4 r \bar "||"
    c'4^\markup { \small "Sbor" } e'8 e' | e'8 e' d' c' | b4 e'8 e' | e'8 e' d' c' |
    b4 b8 b | b8 b c' b | e'2~ | e'4 r |
  }
}

text = \lyricmode {
\set stanza = "1."
Můj ná -- rod mi -- lo -- val vždy mír,
můj ná -- rod má rád prá -- ce vír,
ať si ho kdo chce lí -- čí
jak ná -- rod ho -- lu -- bi -- čí,
bí -- ti se u -- mí ja -- ko bo -- ha -- týr!
Ať si ho kdo chce lí -- čí
jak ná -- rod ho -- lu -- bi -- čí,
bít u -- mí se jak bo -- ha -- týr!
}

textB = \lyricmode {
\set stanza = "2."
Můj lid vždy pís -- ně mi -- lo -- val,
rád zpí -- val, hrál i tan -- co -- val,
kdo je -- ho pro -- bu -- dil hněv,
ten sly -- šel ta -- ko -- vý zpěv,
že na vě -- ky si naň pa -- ma -- to -- val.
}

textC = \lyricmode {
\set stanza = "3."
Ví -- tr již sta -- le -- tí od -- vál,
náš lid se do -- ma pá -- nem stal,
pil -- ně svou zem bu -- du -- je,
k_prá -- ci si proz -- pě -- vu -- je,
z_věr -- ných sy -- nů sta -- ví si pev -- ný val.
}

textD = \lyricmode {
\set stanza = "4."
Ci -- zác -- ký kdy -- by do -- bro -- druh
vál -- ky pla -- men vnes v_náš luh, _
tu na -- še puš -- ky poč -- nou hrá -- ti
ta -- ko -- vou skoč -- nou,
že hned kaž -- dé -- mu pře -- jde zrak i sluch.
}

accompaniment = \chordmode {
  \repeat volta 4 {
    e2:m | b2:7 | e2:m | e2:m |
    g2 | d2:7 | g2 | g2 |
    b2:7 | b2:7 | e2:m | e2:m |
    b2:7 | b2:7 | e2:m | e2:m |
    a2:m | a2:m | e2:m | e2:m |
    b2:7 | b2:7 | e2:m | e2:m |
  }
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
          \new Lyrics \lyricsto "one" \textC
          \new Lyrics \lyricsto "one" \textD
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
