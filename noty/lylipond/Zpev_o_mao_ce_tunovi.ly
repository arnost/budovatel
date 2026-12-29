\version "2.24.0"
\header {
        title = "Zpěv o Mao Ce-tunovi"
        composer = "úprava J. Kapr"
        poet = "český text V. Sýkora"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 90–91. Čínská píseň v úpravě J. Kapra pro trojhlasý sbor
% (1. S.T., 2. A, 3. B). Přepsán jen hlas s textem (takty 1–5 horní hlas 1. osnovy, od taktu 6 její dolní hlas),
% bez dvoutaktové úvodní předehry sboru (bez textu). Akordy podle značek nad osnovou; „F“ a „C“ s číslicí 5 jako prosté kvintakordy.
% Takt 3 („k ži-vo-tu no-vé-mu“): v tisku d''8 bez tečky (takt o šestnáctinu kratší); doplněno na d''8.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key bes \major \tempo "Allegro moderato" 4=96
        \autoBeamOff
  \repeat volta 3 {
    bes8 bes f' d c2 |
    f8 c16 d bes8 g f2 |
    bes8 bes4 f8 d'8. c16 d4 |
    f8 d16 c bes8 g16 bes c2 |
    c8. bes16 c8 f bes, a16 g f4 |
    bes8 g16 f d8 c16 d f2 |
    c'8. d16 bes8 g f'2 |
  }
  \alternative {
    { bes,8 g16 f d8 c16 d f2 }
    { bes8 g16 f d8 c16 d f4. c'16 d | f1\fermata \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Zpí -- vá ce -- lá zem, jdem s~Ma -- o Ce -- tu -- nem
k~ži -- vo -- tu no -- vé -- mu, jimž roz -- kve -- te na -- še zem.
Pí -- sně na -- še nás po -- ve -- dou za Ma -- o Ce -- tu -- _ nem,
za vůd -- cem nás všech,
za Ma -- o Ce -- tu -- _ nem.
}

textB = \lyricmode {
\set stanza = "2."
Kam Ma -- o vkro -- čí, hned kvě -- ty roz -- kve -- tou,
ti, kte -- ří tr -- pě -- li, hned hla -- vy své poz -- ved -- nou,
z~chu -- do -- by a u -- tr -- pe -- ní den se v~šťast -- ný pro -- mě -- ní
pro ce -- lič -- kou zem,
za Ma -- o Ce -- tu -- _ nem.
}

textC = \lyricmode {
\set stanza = "3."
V~bu -- douc -- nost svou jdem, za Ma -- o Ce -- tu -- nem,
děl -- ní -- ci s~rol -- ní -- ky šťast -- nou zem si bu -- du -- jem.
Ne -- bu -- de už bí -- dy, hla -- du, teď bu -- de dost rý -- že všem,
blí -- že k~slun -- ci jdem
\repeat unfold 7 { _ }
za Ma -- o Ce -- tu -- _ nem. Ho -- _ hé!
}

accompaniment = \chordmode {
  \repeat volta 3 {
    bes2 f | bes1 | bes2 bes:aug | g2:m c |
    f2:7 bes | g2:m f | es2 d:m |
  }
  \alternative {
    { g2:m bes }
    { g2:m bes4 f:7 | bes1 }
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
