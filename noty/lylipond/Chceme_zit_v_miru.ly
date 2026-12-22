\version "2.24.0"
\header {
        title = "Chceme žít v míru!"
        composer = "Jaroslav Hurt"
        poet = "Milan Vlček"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 20–21; melodie = 1. hlas (horní), spodní hlasy vynechány.
% V 7. taktu tisk uvádí v dolním hlase výdrž g'2~g'8 s poznámkou „po II, při opakování“;
% v zápisu je jako druhý hlas, MIDI hraje horní hlas.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key c \major \tempo "Rázně" 4=112
        \autoBeamOff
  \partial 8*3 c8 d e |
  \repeat volta 2 {
    g4 g | g e | d c | r8 c d e | g4 g | a c' |
    \tag #'layout {
      << { \voiceOne g4 r | r4 }
         \new Voice { \voiceTwo g2~^"po II, při opakování" g8 r } >> \oneVoice
    }
    \tag #'midi { g4 r | r4 }
    a8 g | f4 a | d f | e g |
  }
  \alternative {
    { r4 c'8 b | a4 a | b c' | d' r | r8 c d e | }
    { r8 c' c' d' | }
  }
  e'4 e' | d' d' | c'2~ | c'8 r b c' | d'4-> b8 c' | d'4-> b8 c' | d'8 d' c'8. b16 | a4 b8 a |
  g4 g | a g | d2~ | d8 r b c' | d'4-> b8 c' | d'4-> b8 c' | d'8 d' c' b | a8 r b a |
  g4 g | a b | g2~ | g8 c d e | g4 g | g e | d c | r8 c d e |
  g4 g | a c' | g2~ | g8 r a g |
  f4 a | d f | e g | r8 c' c' d' | e'4 e' | d' d' | c'2~ | c'8 r r4 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Chce -- me žít v~mí -- ru s~ce -- lým svě -- tem
a po -- koj -- ně dál pra -- co -- vat.
Lep -- ší zí -- třek dát svým dě -- tem,
ze -- mi na -- ši bu -- do -- vat. My chce -- me
ke zra -- dě bra -- tří slo -- van -- ských.
Nač se bát, kaž -- dý z~nás s~če -- lem hr -- dě vztý -- če -- ným
na svém mí -- stě bu -- de stát.
Kdy -- by snad ně -- kdo brát chtěl nám svo -- bo -- du a zem,
od -- po -- věď mů -- žem mu dát.
My má -- me svo -- je věr -- né strá -- že a bu -- dem brá -- nit ze -- mi svou.
Po -- tře -- ba když se u -- ká -- že, pů -- jde -- me s~Ru -- dou ar -- má -- dou.
}

textB = \lyricmode {
\repeat unfold 3 { \skip 1 }
\set stanza = "2."
há -- jit svá jen prá -- va
a věr -- ně stát ve sli -- bech svých,
ne -- zlá -- ká nás zisk ni slá -- va
}

accompaniment = \chordmode {
  \partial 8*3 c4. |
  \repeat volta 2 {
    c4 e:m | d:m7 g:7 | c2 | c | c4 e:m | f2 |
    c2 | c4 a:7 | d2:m | g:7 | c |
  }
  \alternative {
    { c4 a:m | a2:m | b4:m d:7 | g d:m7 | g2:7 | }
    { c8 c:7 f f:m | }
  }
  c2 | g:7 | c | c | g | gis:dim | a:m | d:7 |
  g2 | cis:dim | d:7 | d:7 | g | gis:dim | a:m | d:7 |
  g4 e:m | a:m d:7 | g d:m7 | g2:7 | c4 e:m | d:m7 g:7 | c2 | c |
  c4 e:m | f2 | c | c4 a:7 |
  d2:m | g:7 | c | c8 c:7 f f:m | c2 | g | c | c |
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
