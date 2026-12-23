\version "2.24.0"
\header {
        title = "Pochod nových sportovců"
        composer = "Jaroslav Hurt"
        poet = "Michal Sedloň"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 104–105. Tisk nemá označení tempa.
% Akordová značka v t. 13 je v tisku malým písmem „es“ (es moll), ponecháno podle tisku.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key es \major
        \set Score.tempoHideNote = ##t \tempo 4=112
        \autoBeamOff
  r4 es8 f | g4 g | as4 c' | bes4 g~ | g8 r as g | f4 c | r4 f8 g | es4 bes, |
  r4 es8 f | g4 g | as4 c' | bes4 r | r4 bes8 c' | d'4 bes | f4 c' | bes8 r r4 |
  r4 es8 f | g4 g | as4 c' | bes4 g | r4 as8 g | f4 c | r4 f8 g | es4 bes, |
  r4 es8 f | g4 g | as4 bes | c'4 r | r4 bes8 as | g4 g | f4 d' | bes4 r |
  r4^"Refrén" bes,8. bes,16 | es2~ | es8 r f8. g16 | es4 r | r4 bes,8 bes, | es4 es | es'4 c' | bes2~ |
  bes8 r bes,8 bes, | es4 es | r4 f8 g | es4 r | r8 c' bes as | g2 | f2 | es4 r | r4 es8 es |
  \repeat volta 2 {
    c'4 c' | r4 d'8 d' | bes4 r | r4 c'8. bes16 | as8 r g as | c'8 r bes8. as16 | g4 r | r4 es8 es |
    c'4 c'~ | c'8 r d' d' | bes4 r | r4 bes8 g | f4 e8 f | g8 f g8. a16 | bes4 r |
    r4 bes,8. bes,16 | es2~ | es8 r f f | g2~ | g8 r bes as | g4 bes8 g | f4 bes |
  }
  \alternative {
    { es'4 r | r4 es8 es | }
    { es'4 r | R2 \bar "|." }
  }
}

text = \lyricmode {
Na -- še vlast je ja -- ko vče -- lín, __ ky -- pí prá -- ce ru -- chem smě -- lým.
K~bu -- do -- vá -- ní tře -- ba sil, a -- by kaž -- dý zdra -- vý byl.
Slad -- ký med však škod -- nou vá -- bí, bě -- da to -- mu, kdo je sla -- bý.
Přej -- de škůd -- ce od -- va -- ha, sport nám k~sí -- le po -- má -- há.
Chrá -- nit mír, __ krás -- nou zem, po -- ko -- le -- ní bu -- dou -- cí, __
kaž -- dý z~nás je při -- pra -- ven, jsme no -- ví spor -- tov -- ci.
Pojď -- te s~ná -- mi, sou -- dru -- zi, z~ú -- řa -- dů, z~to -- vá -- ren, z~ven -- ko -- va.
K~o -- bra -- ně vás __ při -- pra -- ví ta na -- še no -- vá tě -- lo -- vý -- cho -- va!
Chrá -- nit mír, __ na -- ši zem, __ nej -- vyš -- ším buď nám pří -- ka -- zem.
Pojď -- te zem.
}

accompaniment = \chordmode {
  s2 es bes:7 es es4 c:7 f:m c:7 f:m bes:7 es2
  es2 es4 c:m f:m bes:7 es2 c4:m es:m bes2 f:7 bes bes:7
  es2 bes:7 es es4 c:7 f:m c:7 f:m bes:7 es2
  es2 es:7 es:7 as as es f:7 bes
  bes2 es4 as es bes:7 es as es bes:7 es2 c4:m f bes2
  bes2 es4 as es bes:7 es2 as es bes:7 es es4 es:7
  \repeat volta 2 {
    as4 c:7 f:m d:7 g2:m g4:m c:7 f2:m bes:7 es es4 es:7
    as4 c:7 f:m d:7 g2:m g4:m c:7 bes2 c4:m f:7 bes2
    bes2 es es4 as g2 g es bes:7
  }
  \alternative {
    { es2 es }
    { es2 es }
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
