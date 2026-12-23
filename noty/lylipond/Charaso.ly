\version "2.24.0"
\header {
        title = "Charašó"
        subtitle = "Pochod sportovců"
        composer = "Vano Muradeli"
        poet = "Alexandr Žarov, český text Jiří Kafka a Jiří Aplt"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 70–72. Místy dvojhlas, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo "Pochodem" 4=116
        \autoBeamOff
  \partial 4 es8. d16 |
  \repeat volta 3 {
    es4 d es g | bes,2 ~ bes,8 r bes8. g16 | es4 c' bes es | f2 ~ f8 r f8. e16 |
    f4 e f as | bes,2 ~ bes,8 r d8. f16 | c'2. bes8. as16 | g2 ~ g8 r es8. d16 |
    es4 d es g | bes,2 ~ bes,8 r g8. as16 | bes4 es as bes | c'2 ~ c'8 r c'8. as16 |
    f4 es' d' c' | bes2 ~ bes8 r g8. es16 | c'2. bes8. g16 | es2 ~ es8 r es8. es16 |
    es4 as8. c'16 es'4 d'8. c'16 | es'4 bes8. bes16 bes4 as8. g16 |
    c'4 f8. f16 f4 as8. g16 | bes4 es8. es16 es8 r es8. es16 |
    es4 as8. c'16 es'4 es8. es16 | es4 g8. bes16 es'4 bes8. bes16 |
    bes4 d8. f16 c'4 bes8. as16 | es'2 ~ es'8 r es8. es16 |
    es4 as8. c'16 es'4 es8. es16 | es4 g8. bes16 es'4 bes8. bes16 |
    bes4 d8. f16 c'4 bes8. as16 |
  }
  \alternative {
    { es'2 ~ es'8 r es8. d16 | }
    { es'2 ~ es'8 r r4 \bar "|." }
  }
}

text = \lyricmode {
Do -- bře je spor -- tov -- cem být, ská -- kat, plo -- vat, sou -- tě -- žit,
s~pís -- nič -- kou se pro -- běh -- nout po le -- sích da -- le -- kých.
Do -- bře je pi -- lo -- tem být, pí -- seň stro -- je sly -- šet hřmít,
poz -- dra -- vit svou rod -- nou zem z~o -- bla -- ků vy -- so -- kých.
Jen ať slu -- níč -- ko plá, cha -- ra -- šó, cha -- ra -- šó,
ať si řve bou -- ře zlá, cha -- ra -- šó, cha -- ra -- šó,
na zem ať slé -- tne sníh, sáh -- ne -- me po ly -- žích,
spor -- tov -- cům vždy -- cky je cha -- ra -- šó.
Na zem ať slé -- tne sníh, sáh -- ne -- me po ly -- žích,
spor -- tov -- cům vždy -- cky je cha -- ra -- šó. Do -- bře
šó.
}

accompaniment = \chordmode {
  \partial 4 bes4:7 |
  \repeat volta 3 {
    es1 | es1 | es1 | bes1 |
    bes1:7 | bes1:7 | bes1:7 | es2. bes4:7 |
    es1 | es1 | es1:7 | as2. c4:7 |
    f2:m d2:7 | g2:m es2 | bes1:7 | es2 es2:7 |
    as2. bes4:7 | es2. c4:7 |
    f2.:m bes4:7 | es2. es4:7 |
    as1 | es1 |
    bes1:7 | es2 es2:7 |
    as1 | es1 |
    bes1:7 |
  }
  \alternative {
    { es2. bes4:7 | }
    { es1 | }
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
