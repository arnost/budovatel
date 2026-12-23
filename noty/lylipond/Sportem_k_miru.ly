\version "2.24.0"
\header {
        title = "Sportem k míru"
        composer = "Bohumil Mališka"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 100–101. Tisk nemá označení tempa.
% Refrén je v tisku sazba s akordy pod melodií, zde jen horní (melodický) hlas.
% V t. 12 (ji-ný) má tisk pod melodií (e'2 a'4) druhý hlas e'4 a'2, vynechán.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key d \minor
        \set Score.tempoHideNote = ##t \tempo 4=112
        \autoBeamOff
  d4. e8 f4 d | bes4 bes r2 | a4 d8. e16 f4 e | d4 r r2 |
  d4 r8 e f4 a | d'4 d' r2 | c'8 g4. c'4 bes | a4 r r2 |
  \repeat volta 2 {
    f'4 f' e'8 d'4. | c'2 g | f4 f g8 f4. | e2 a4 r |
    d4 r8 e f4 d | bes4 bes r r8 bes | c'4 bes a g | d4 r r2 |
  }
  \key d \major
  d8^"Refrén" d d d4 d8 d4 | fis8 fis fis fis4 fis8 fis4 | a8 a g fis e4 a | d4 r r2 |
  fis8 fis fis fis fis fis4. | b8 b g b d' d'4. | e'4 e' d' b | a2-> a-> | d'4-> r r2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Hej, kdo chceš si mlá -- dí na dlou -- ho u -- cho -- vat,
hej, kdo chceš své ze -- mi do -- brou prá -- ci dát,
ne -- buď na krok lí -- ný, za -- čni ži -- vot ji -- ný,
pod mí -- ro -- vou vlaj -- kou pojď s~ná -- mi spor -- to -- vat!
Nám je sport zá -- ba -- vou a k~prá -- ci prů -- pra -- vou,
pří -- sli -- bem je šťast -- ných let.
Pro -- ti vál -- ce štva -- ní moc -- nou je nám zbra -- ní
sport přá -- te -- lí ce -- lý svět.
}

textB = \lyricmode {
\set stanza = "2."
Hej, kdo máš rád ži -- vot a boj tě ne -- bo -- lí,
hej, vy -- běh -- ni s~ná -- mi k~le -- sům, do po -- lí.
Sport nás ve -- de k~dí -- lu, sport je ces -- tou k~mí -- ru,
z~dí -- len, z~po -- lí, ze škol dnes pí -- seň hla -- ho -- lí.
}

accompaniment = \chordmode {
  d1:m g:m d2:m gis4:dim7 a:7 d2:m a:7
  d1:m bes c:7 f2 a:7
  \repeat volta 2 {
    d2:m c:7 f a:7 d:m bes:7 a1:7
    d1:m g:m c2 f4 g:m d1:m
  }
  d1 b:m g2 a d1
  b1:m g e4:m e:m g gis:dim7 fis2:m a:7 d1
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
