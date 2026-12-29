\version "2.24.0"
\header {
        title = "Nová vesnice"
        composer = "Bert Augustin Dahmen"
        poet = "Johannes R. Becher, česky Erich Sojka"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 245–246. 1. sloka a v 1. voltě 2. sloka,
% po repetici 3. sloka a ve 2. voltě 4. sloka. „rall.“ a „a tempo“ v 1. voltě podle tisku.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \major \tempo 4=104
        \autoBeamOff
  r2 r8 a8 a g |
  \repeat volta 2 {
    a4 d e8 f g a | bes4 bes4. a8 f e | d4 d d8 f e d | a2 r8 a b cis' |
    d'4 d bes8 bes a g | c'4 c' r8 bes a f | d4 bes a4. a8 | f4-- e-- d4. r8 |
  }
  \alternative {
    {
      \tag #'midi { \tempo 4=88 }
      r4^\markup { \italic "rall." } c4
      \tag #'midi { \tempo 4=104 }
      f8^\markup { \italic "a tempo" } g a a | d'4. d'8 bes4 g | c'4 c' r8 bes a g | f4 r8 e d e f g |
      a2 r8 a b cis' | d'4 d' bes8 bes a g | c'4 c' r8 bes a f | d4 bes a4. a8 |
      f4 e d2~ | d4 r r8 a a g |
    }
    {
      r4 c4-- f-- g-- | aes4-- aes-- g8 f bes c' | des'1~ |
      des'4 r r8 des' c' aes | f4 g a!8 bes a g | f1~ | f4 r r2 \bar "|."
    }
  }
}

text = \lyricmode {
  \set stanza = "1."
  Ten den, kdy ves -- ni -- ča -- né ze svých cha -- lup
  ven vy -- šli slav -- ně o -- svo -- bo -- dit se,
  ten den, kdy ve -- šli do zá -- me -- ckých sá -- lů,
  se le -- skla slav -- nost -- ně i or -- ni -- ce.
  \set stanza = "2."
  A jak by zno -- vu zem se na -- ro -- di -- la,
  když po ní teď, už vol -- né, bez pá -- nů
  trak -- to -- rů no -- vých za -- hu -- če -- la sí -- la
  a plu -- hy za -- kou -- sly se do lá -- nů. __
  \set stanza = "3."
  A v~den, kdy
  \set stanza = "4."
  Pán ne -- vlád -- ne, už po -- druh ne -- ní bit. __
  Sám vlád -- ne si dnes vol -- ný, sil -- ný lid. __
}

textB = \lyricmode {
  \repeat unfold 3 { \skip 1 }
  rol -- ník, svo -- bod -- ný a šťast -- ný,
  si na svá po -- le vy -- jel k~prv -- ním žním
  a zpí -- val pí -- seň o ú -- ro -- dě vlast -- ní,
  tu do -- brá ze -- mě zpí -- va -- la si s~ním.
}

accompaniment = \chordmode {
  s2. d4:m |
  \repeat volta 2 {
    d2:m g:m | g2:m g8:m a4.:7 | d2 g:m | a1:7 |
    d2:m g4:m c:7 | f2 bes4 f | g2:m a:7 | d4:m a d2:m |
  }
  \alternative {
    {
      f1 | d4.:m d8:7 g2:m | c1:7 | f4 bes g2:m |
      a1:7 | d2:m c:7 | f2 a:7 | d4:m g:m a2:7 |
      d4:m a:7 d2:m | d1:m |
    }
    {
      f2. c4:7 | aes2 des | des1 |
      des1 | des4 c2. | f1 | f1 |
    }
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
