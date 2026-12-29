\version "2.24.0"
\header {
        title = "Píseň nové armády"
        composer = "Lajos Vass"
        poet = "László Sugár, český text L. Kubišta"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 378–379.
% Od „I dílny, i dílny“ v tisku místy dvojhlas; zapsán horní hlas, kromě taktů
% „Se soustruhy si zpíváme při práci“, kde nápěv nese spodní hlas (horní hlas tam
% drží „Zpí-vá-me“), a taktů „úklady strojí spolčení cizáci“, kde horní hlas drží
% výdrž „Hej“ (f2 přes dva takty) a nápěv je ve spodním hlase. Na začátku taktu
% „spolčení“ je ve spodním hlase pomlka, slabika „spol“ stojí pod celou notou f2 –
% zde zapsána jako čtvrťová f2.
% Takt „jako pěšáci. Hurá!“: v tisku za es2 8. es2 16 ještě šestnáctinová pomlka
% (takt by byl o šestnáctinu delší) – pomlka vynechána.

melody = \fixed c' {
        \clef treble
        \numericTimeSignature \time 4/4 \key es \major \tempo "Veselým pochodem" 4=120
        \autoBeamOff
  aes4 aes8. es16 aes4 bes | c'4 c'8 es' bes bes f4 |
  aes4 bes8 c' bes4 aes8 es | f2 f4 r4 | aes4 aes8. es16 aes4 bes |
  c'4 c'8 es' bes8. bes16 f4 | aes4 bes8 c' bes4 es'8 es' |
  c'2 c'4 r8 c' | es'2 bes4 r8 c' | f'2 c'4 r8 c' |
  es'4 c'8 es' aes'8. f'16 c'8 es' | c'8 bes g c' bes4 es'8. es'16 |
  aes4 aes8. es16 aes4 bes | aes4 c'8 es' bes16 bes8. f4 |
  aes4 bes8 c' bes4 es'8 es' | c'2 c'4 r8 es' |
  f'4 f'8 es' c'4 bes | f'4 c'8 es' bes bes f4 |
  aes4 bes8 c' bes4 c'8 es' | f'2 f'4 r4 \bar "|."
}

text = \lyricmode {
  Čer -- ván -- ky ru -- dé zá -- ří nám z~vý -- cho -- du,
  ví -- těz -- ně vzchá -- ze -- jí v~dál -- ce.
  Ar -- má -- da no -- vá brá -- ní všem svo -- bo -- du,
  chrá -- ní svou zem pro -- ti vál -- ce.
  I díl -- ny, i díl -- ny si chrá -- ní -- me všich -- ni, let -- ci
  ja -- ko pě -- šá -- ci. Hu -- rá!
  Se sou -- stru -- hy si zpí -- vá -- me při prá -- ci,
  se sou -- dru -- hy do -- bře bdí -- me,
  ať ú -- kla -- dy stro -- jí spol -- če -- ní ci -- zá -- ci,
  svou zkvet -- lou zem u -- há -- jí -- me.
}

accompaniment = \chordmode {
  aes2. es4 | aes2 bes2:7 |
  bes2:7 es4 aes4 | f1:m | aes2. es4 |
  aes2 bes2:7 | bes2.:7 es4 |
  aes1 | aes1 | bes2:7 f2:m |
  c2:m f4:m c4:m | aes2 es2 |
  aes2. es4 | aes2 bes2:7 |
  bes2.:7 es4 | aes1 |
  f2:m bes2 | f4:m c4:m bes2 |
  f2:m bes4 f4:m | bes1 |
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
