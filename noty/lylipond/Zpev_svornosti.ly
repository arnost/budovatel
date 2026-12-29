\version "2.24.0"
\header {
        title = "Zpěv svornosti"
        composer = "Al. Manole"
        poet = "Maria Ranteş, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 322–324.
% V tisku sbor s klavírní osnovou; zde jen horní (melodický) hlas. Vynechány ozvěny
% mužských hlasů („v míru zkvétá“, „rodná zem, rodná zem, tam jsou“, „Jak skály jsme silni a“,
% „S ním nepřestávejme bdít“).
% Na konci repetice zpět na začátek (pro 2. sloku), počáteční znaménko repetice tisk nemá.

melody = {
        \clef treble
        \time 4/4 \key f \major \tempo "Ne příliš rychle" 4=96
        \autoBeamOff
  \repeat volta 2 {
    \partial 4 c''4 |
    c''4. a'8 f'4 f'4 | d''8. c''16 bes'8. a'16 bes'4 g'8. g'16 |
    c''4 c''4 c''8. bes'16 a'8. g'16 | f'4 g'4 a'4 r8 a'8 |
    a'4 a'4 a'4 a'4 | a'8. g'16 f'8. e'16 f'4 d'8. a'16 |
    g'4 c''4 c''8. b'16 c''8 d''8 | e''4 d''4 c''4 r8 bes'8 |
    c''4. a'8 f'4 f'4 | d''8. c''16 bes'8. a'16 bes'4 g'8. g'16 |
    c''4 c''4 c''8. bes'16 a'8. g'16 | f'4 g'4 a'4 r8 a'8 |
    a'4 a'4 a'4 a'4 | d''8. cis''16 d''8. e''16 f''4 d''8. d''16 |
    c''4 a'4 bes'8. a'16 g'8. f'16 | e'4 a'4 d'4 r8 c'8 \bar "||"
    \tempo "Più mosso (ad libitum)" 4=112
    c'4^\markup { \italic "Refrén" } e'8. g'16 bes'4 a'8. gis'16 | a'4 a'4 r4 f'4 |
    e'4 g'8. bes'16 d''4 c''8. b'16 | c''2 r4 c''4 |
    f''4 e''8. d''16 c''4 bes'8. a'16 | d''4 d''4 r4 d''4 |
    c''4 c''8. c''16 d''4 c''8. bes'16 | a'2 r4 c''4 |
    f''4 e''8. d''16 cis''4 e''8. e''16 | g''4 f''4 r4 \tempo "Meno" 4=96 d''4 |
    c''4 a'8. bes'16 c''4 d''8. e''16 | f''2.\fermata
  }
}

text = \lyricmode {
Ty tam jsou sta -- ré roz -- míš -- ky a vá -- dy,
dnes ži -- je svor -- ně děl -- ník s_rol -- ní -- kem
a vši -- chni při -- lo -- ží -- me ru -- ce k_dí -- lu.
Tak v_mí -- ru zkvé -- tá na -- še rod -- ná zem.
Ty tam jsou kruš -- ná, pla -- ho -- či -- vá lé -- ta,
svou dři -- nou kr -- mi -- li jsme bo -- há -- če,
lid hos -- po -- da -- ří pro se -- be a na svém
a nik -- do ne -- jí dar -- mo ko -- lá -- če.
Jak ská -- ly jsme sil -- ni a svor -- ni
a prá -- ce je náš dob -- rý štít,
vždyť s_ná -- mi je, sou -- dru -- zi, Sta -- lin
a s_ním ne -- přes -- tá -- vej -- me bdít.
Vždyť s_ná -- mi je, sou -- dru -- zi, Sta -- lin
a s_ním ne -- přes -- tá -- vej -- me bdít.
}

accompaniment = \chordmode {
  \repeat volta 2 {
    \partial 4 f4 |
    f4. a8:m d2:m | bes4 d4:7 g2:m | c1:7 | f4 c4:7 f4 f8 a8:7 |
    a2:7 d4:m a4:7 | a4:7 d2.:m | c4 e4:7 a4:m d4:7 | c4 g4 a4:m a8:m c8:7 |
    f1 | bes4 d4:7 g2:m | c1:7 | f4 c4 f4 f8 a8:7 |
    a1:7 | d2.:m bes4 | f2. bes4 | a2:7 d4:m d8:m c8:7 |
    c1:7 | f1 | c1:7 | f1 |
    f1 | bes1 | f2 bes4 c4:7 | f2. c4:7 |
    f4 d4:m a2 | g2.:m e4:7 | f2. c4:7 | f2.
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
        \unfoldRepeats
        <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { }
}
