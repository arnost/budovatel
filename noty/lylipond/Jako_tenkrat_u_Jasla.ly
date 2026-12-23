\version "2.24.0"
\header {
        title = "Jako tenkrát u Jasla"
        composer = "Jan Zdeněk Bartoš"
        poet = "Jan Zdeněk Bartoš"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 118–119. Místy je v tisku dvojhlas,
% zde jen horní (melodický) hlas; výkřik „hej!“ je v tisku nota s křížkovou hlavičkou.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo "Pevně" 4=108
        \autoBeamOff
  \repeat volta 2 {
    bes,8 c es r f r es8. f16 | g2 es4 r8 g | f4 r8 f bes4 r8 bes | g2~ g4 r |
    bes,8 c es r f r es8. f16 | g2 es4 r8 g | a4 r8 a bes4 r8 bes | g2~ g8 g g g |
    as4 g8 as c'4 bes8 as | g4 es' bes r8 bes | a4 gis8 a d'4 c' |
    bes2 r4 \tuplet 3/2 { bes8 c' d' } | es'4 f'8. es'16 d'4 r |
    c'4 d'8. c'16 bes4 r | as8. g16 as8 bes c' as g f |
    bes4 r r \tuplet 3/2 { bes8 c' d' } | es'4 f'8. es'16 d'4 r |
    c'4 d'8. c'16 bes4
    \tag #'layout { \xNote g'4 }
    \tag #'midi { r4 } |
    as8. g16 as8 bes c' r d' r | es'4 r r2 |
  }
}

text = \lyricmode {
\set stanza = "1."
Sto -- jí -- me na strá -- ži mí -- ru,
hu -- rá, hu -- rá, hu -- rá,
zkra -- chu -- je, kdo chr -- lí sí -- ru,
hu -- rá, hu -- rá, hu -- rá!
Dne -- ska už za ru -- ce dr -- ží se ce -- lý svět
a svou sí -- lu do -- bře zná!
Ve -- li -- ký So -- vět -- ský svaz,
to je ta hráz,
kde pa -- li -- čům slá -- va po -- has -- la,
ne -- pří -- tel zlá -- me si vaz,
buď kaž -- dý z_nás, hej,
ja -- ko ten -- krát u Ja -- sla!
}

textB = \lyricmode {
\set stanza = "2."
Děl -- nic -- ké ba -- ta -- li -- o -- ny,
hu -- rá, hu -- rá, hu -- rá!
pra -- cu -- jí -- cích mi -- li -- o -- ny,
hu -- rá, hu -- rá, hu -- rá!
Jdou s_ná -- mi brá -- nit a bu -- do -- vat ži -- vot tvůj
má ot -- či -- no pře -- krás -- ná!
}

accompaniment = \chordmode {
  \repeat volta 2 {
    es2 bes:7 | es1 | bes1:7 | es1 |
    es2 bes:7 | c1:m | d1 | g1:m |
    bes1:7 | es1 | d2 d:7 |
    g1:m | c2:m g:m |
    as2 es | bes1:7 |
    es1 | c2:m g |
    as2 c:7 |
    f2.:m bes4:7 | es1 |
  }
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
