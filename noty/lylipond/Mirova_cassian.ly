\version "2.24.0"
\header {
        title = "Mírová"
        composer = "Nina Cassian"
        poet = "Nina Cassian, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 316–317.
% Od t. 17 (F dur) v tisku dvojhlas/akordy; zde jen horní (melodický) hlas.
% Druhé zakončení je v tisku nadepsáno „⊕ CODA“ (s textem „tí.“); znak ⊕ stojí v tisku
% i nad taktem 16 („Braň mír!“) – zde provedeno jako repetice s 1. a 2. zakončením.

melody = {
        \clef treble
        \time 4/4 \key as \major \tempo "Pochodem" 4=112
        \autoBeamOff
  \partial 4 c'4 |
  \repeat volta 2 {
    f'2. c'4 | f'2. c'4 | f'4 as'4 g'4 es'4 | f'8. es'16 f'4. es'8 f'8 g'8 |
    as'8. g'16 as'8. bes'16 c''4 c''4 | c''2. as'4 | c''2. as'4 | bes'8. des''16 c''8. bes'16 c''4 c''4 |
    f''2. c'4 | f'2. c'4 | f'4 as'4 g'4 es'4 | f'8. es'16 f'4. es'8 f'8 g'8 |
    as'8. g'16 as'8. bes'16 c''8. es'16 f'8 g'8 | as'8-- bes'-- c''-- des''-- es''4-- c''4 |
    es''8. es''16 es''4 r4 e''4 | f''1 \bar "||"
    \key f \major
    f''2. c''8( bes') | a'4 f'4 g'8. g'16 a'8. bes'16 | a'4 a'4 r4 f'8. d''16 | c''1 |
    e''2. cis''8( b') | a'4 a'4 b'8. b'16 cis''8. d''16 | cis''4 cis''4 r4 a'8. fis''16 | e''1 |
    f''8. f''16 f''4 r4 e''8. c''16 | d''8. d''16 d''4 r4 c''8. a'16 | bes'4 a'4 g'4 f'4 | e'4 f'4 g'4 c'4 |
    c''2. a'4 | f'4 f'4 bes'4 d''4 | c''4 c''4 r8 c''8 d''8 e''8 |
  }
  \alternative {
    { f''2. c'4 }
    { \key as \major f''2.^\markup { \musicglyph "scripts.coda" "Coda" } r4 \bar "|." }
  }
}

text = \lyricmode {
Chraň mír, chraň mír a pik -- le žhá -- řů zmař,
ať vlád -- ne so -- bě lid, ne vrah, ne tmář.
Chraň mír, chraň mír a pik -- le žhá -- řů zmař.
Zpěv zní a svor -- ně sto -- jí při so -- bě
náš děl -- ník, rol -- ník, pi -- o -- nýr
a ve -- de -- ni jsou Sta -- li -- nem.
Braň zem, svou rod -- nou zem. Braň mír!
Vel -- ké dí -- lo bu -- du -- jí si li -- dé z_měst a vsí,
sil -- ná chrab -- rá ar -- má -- da nám stře -- ží po -- me -- zí.
Bdě -- me dál, stůj -- me ja -- ko val,
chraň -- me mír pro mat -- ky, pro dě -- ti,
ať pís -- ně ra -- dost -- né jak ptá -- ci se roz -- le -- tí. Chraň tí.
}

accompaniment = \chordmode {
  \partial 4 c4:7 |
  \repeat volta 2 {
    f2.:m c4:7 | f2.:m c4:7 | f2:m es2 | des2. es4:7 |
    as2. c4:7 | f2.:m des4 | as1 | f2:m c2:7 |
    f2.:m c4:7 | f2.:m c4:7 | f2:m es2 | des2. es4:7 |
    as2. es4:7 | as1 | as2. c4:7 | f1 |
    f2. c4:7 | f2 c2:7 | f2. bes4 | f1 |
    a2. e4:7 | a2 e2:7 | a1 | c1:7 |
    f2. a4:m | d2.:m a4:m | g2:m bes2 | c1 |
    f1 | f2 bes2 | f2 f8 c4.:7 |
  }
  \alternative {
    { f1 }
    { f2.:m s4 }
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
