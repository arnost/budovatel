\version "2.24.0"
\header {
        title = "Vetřelcům nastav zbraň"
        composer = "S. Obretenov"
        poet = "V. Krstev, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 154–155. Tisk je čtyřhlasá úprava pro smíšený sbor;
% zde jen nápěv: v úvodu (t. 1–4) mužské hlasy „Vetřelcům nastav zbraň!“ (odpověď sopránu „Nastav zbraň!“
% v t. 2–3 vynechána), dál horní hlas.

melody = \relative c' {
        \clef treble
        \time 2/4 \key g \minor \tempo "Pevně" 4=104
        d8. c16 d4~ | d2 | d8. c16 d4~ | d2 |
        bes'4 bes8. c16 | d4 bes8. a16 | g2 | f2 |
        bes4 bes8. a16 | g4 f8 es | d2 | d'2 |
        \repeat volta 2 {
          es4 es8 d | c8[( bes]) a g | c4.( bes16[ a]) | g2 |
          f4 f8. f16 | bes4 a8. a16 | g2~ | g2 |
        }
        \mark \markup { \small "Coda" }
        d'8. c16 d4 | d2 | d2 | g2\fermata \bar "|."
}

text = \lyricmode {
Ve -- třel -- cům na -- stav zbraň!
Du -- ní náš krok, bub -- ny ví -- ří.
Do bo -- jů na -- ši již mí -- ří.
Vzpo -- meň -- me jen straš -- li -- vých hrůz,
vzpo -- meň -- me na fa -- šis -- mus.
Ve -- třel -- cům na -- stav zbraň!
}

textII = \lyricmode {
Ve -- třel -- cům na -- stav zbraň!
Od zá -- pa -- du již k~nám mí -- ří
ne -- pří -- tel zlý, hrů -- zu ší -- ří.
Však li -- do -- vý ví -- těz -- ný řád
ne -- pří -- te -- le bu -- de hnát!
}

textIII = \lyricmode {
Ve -- třel -- cům na -- stav zbraň!
Za kaž -- dý zlo -- čin se mstí -- me,
sta -- teč -- no -- stí zví -- tě -- zí -- me!
Vy -- so -- ko zdvih -- ně -- me svůj štít,
za rod -- nou vlast jdem se bít!
}

accompaniment = \chordmode {
        g2:m g:m g:m g:m
        g2:m g:m bes f
        bes2 c:m d d
        \repeat volta 2 {
          c2:m c:m c:m es
          f2:7 bes4 f:7 g2:m g:m
        }
        g2:m g:m d:7 g:m
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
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
