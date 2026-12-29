\version "2.24.0"
\header {
        title = "Hymna rumunských bojovníků za mír"
        composer = "Schwartzmann"
        poet = "Eugen Frunză, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 340–341 (rumunský text s. 342).
% Sloka jednohlasá, refrén pro smíšený sbor (S. A. / T. B.), zde jen horní hlas (soprán).
% 1. volta sloky má v tisku jen tři doby (g1 půlová + předtaktí „Bdi“) – ponecháno podle tisku.
% Závěrečné volty refrénu jsou v tisku označeny 𝄋; 1. volta vede zpět na začátek (2. sloka),
% 2. volta (rall.) je závěr.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key g \minor \tempo "Volným pochodem" 4=100
        \autoBeamOff
  \partial 4 d4 |
  \repeat volta 2 {
    \repeat volta 2 {
      d'4 c'8. bes16 c'4 bes8. a16 | bes4 a8. g16 a4 d8. d16 |
      g4 a8. a16 bes4 c'8. c'16 | d'2. d'4 |
      g'4 c'8. d'16 es'4 d'8. c'16 | f'4 bes8. c'16 d'4 c'8. bes16 |
      a4 a8. bes16 c'4 bes8. a16 |
    }
    \alternative {
      {
        \partial 2. g2 d4 |
      }
      { g2~ g8 f^\markup { \italic "Refrén" } g a | }
    }
    bes4. c'8 d' bes c' d' | es'4 es'~ es'8 g a bes | c'4. d'8 es' c' d' es' |
    f'2~ f'8 d' es' f' | g'4 f' es'8. d'16 c'8 b! | c'4( d') es'8 c' d' es' |
    f'4 g' f'8 es' d' c' | f'2~ f'8 d' es' f' | g'4 f' es'8. d'16 c'8 b! |
    c'4( d') es'8 c' d' es' |
  }
  \alternative {
    { f'4 g' f'8 es' d' c' | bes2~ bes4 d4 | }
    {
      \tag #'midi { \tempo 4=84 }
      f'4^\markup { \italic "rall." } g' f'8 f' g' a' |
      \tag #'midi { \tempo 4=66 }
      bes'2.\fermata r4 \bar "|."
    }
  }
}

text = \lyricmode {
  Náš zpěv ob -- le -- těl všech -- ny vís -- ky a mě -- sta
  a děl -- ni -- cký lid zbur -- co -- val.
  Vstříc k~mí -- ru a k~vý -- slu -- ní nás ve -- de ce -- sta,
  hřmí v~dál -- ce, však stůj -- me jak val. Bdi
  zem. __ Pa -- li -- či vál -- ky bo -- jí se a
  zbro -- jí, __ vě -- dí, že sil -- něj -- ší jsme kaž -- dým dnem. __
  Ho -- to -- vi buď -- me k~ve -- li -- ké -- mu bo -- ji,
  bij -- me se chrab -- ře s~vel -- kým Sta -- li -- nem. __
  Ho -- to -- vi buď -- me k~ve -- li -- ké -- mu bo -- ji,
  bij -- me se chrab -- ře s~vel -- kým Sta -- li -- nem. __ Svůj
  chrab -- ře s~vel -- kým Sta -- li -- nem.
}

textB = \lyricmode {
  \skip 4
  sou -- dru -- hu, věr -- ně a měj na pa -- mě -- ti,
  co slí -- bil jsi svým pod -- pi -- sem,
  chraň zlát -- nou -- cí lá -- ny a spá -- nek svých dě -- tí,
  chraň lí -- bez -- nou svou rod -- nou
}

accompaniment = \chordmode {
  \partial 4 s4 |
  \repeat volta 2 {
    \repeat volta 2 {
      g2:m d2:7 | g2:m d2 |
      g4:m d4 g4:m c4:m | d1 |
      g2 c2:m | f4 bes2. | d1 |
    }
    \alternative {
      {
        \partial 2. g2:m d4 |
      }
      { g2:m g8:m f4.:7 | }
    }
    bes1 | es1 | f1:7 |
    bes1 | es4 bes4 es4 g4:7 | c4:m g4:7 c2:m |
    bes4 es4 f2:7 | bes1 | es4 bes4 es4 g4:7 |
    c4:m g4:7 c2:m |
  }
  \alternative {
    { bes4 es4 f2:7 | bes1 | }
    { bes4 es4:7 f2:7 | bes1 | }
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
