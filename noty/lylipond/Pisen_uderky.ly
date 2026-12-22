\version "2.24.0"
\header {
        title = "Píseň úderky"
        composer = "Bedřich Bičiště"
        poet = "M. Šmíd a Bedřich Bičiště"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 26–27; v refrénu melodie = 1. hlas (horní),
% spodní hlasy vynechány. Tempo v tisku neuvedeno.

melody = \relative c' {
        \clef treble
        \time 4/4 \key c \minor \tempo 4=104
        \autoBeamOff
  c4 c8 c g'8 g4. | g4 f8 es f d4. | es4 f g8 as r g | g4 f8 es d4 r |
  es4 es8 es bes'8 bes4. | bes8. as16 as8 g as4 g8 f | g4 g c8 c b c | d4 r r2 |
  es4 d8 c d4 c8 b | c4 g as8 f r4 | es8 d es f g as g es | d4 r r2 |
  c4 c8 c g'8 g fis g | c4 as f8 d4. | g4 g8 g c c b c | d4 r r2 \bar "||"
  \key c \major
  c4^"Refrén" g2 e4 | f8 e f g a f4. | a4 f2 d4 | e8 d e f g4 r |
  g4 e2 cis4 | d8 cis d e f4 a | g8 a b c d4 b8 a | g2. r4 |
  c4 d2 c4 | c8 b a c b4 r | a4 b2 a4 | gis8 a b c d4 g, |
  e'8 e4. d8 d4. | c8 b c d e4 c8 a | c8 g4. a8 f4. | e4 d g g |
  e'8 e4. d8 d4. | c8 b c d e4 c8 a | c8 g4. a8 f4. | g4 a8[( b]) c2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Dí -- vá se na nás ti -- sí -- ce o -- čí,
zda -- li pad -- nem, či svě -- tem -- li hnem,
kaž -- dý z~nás le -- vou ráz -- ně vy -- kro -- čí,
neb je tře -- ba še -- třit kaž -- dým dnem.
Čas le -- tí vpřed, a kdo ne -- jde kva -- pem,
tra -- tí dar -- mo, co mu ži -- vot dal,
kdo před mo -- zo -- ly pr -- chá, ne -- ní chla -- pem,
ten lás -- ku k~prá -- ci je -- nom lhal!
Bri -- gá -- da na -- še, he -- slo ra -- zí:
ne -- bát se, zkou -- šet, ris -- ko -- vat,
kaž -- dé -- ho ště -- stí do -- pro -- vá -- zí,
s~ži -- vo -- tem kdo po -- rve se rád.
Ti -- síc -- krát svou věc pro -- hra -- jem,
ti -- síc -- krát bu -- dou se nám smát,
jen v~bo -- ji, v~bo -- ji vy -- ro -- stem a do -- zra -- jem,
na nás če -- ká mla -- dý stát,
jen v~bo -- ji, v~bo -- ji vy -- ro -- stem a do -- zra -- jem,
na nás če -- ká mla -- dý stát!
}

textB = \lyricmode {
\set stanza = "2."
Ú -- der -- ník vě -- ří v~sí -- lu svých pa -- ží,
krá -- čí v~če -- le a má je -- den cíl:
prá -- ce se ne -- bát, brá -- nit s~ku -- rá -- ží,
zač se hor -- ník o -- de -- dáv -- na bil!
Nám v~pod -- ze -- mí na kost sva -- ly ztu -- hly,
ne -- zdo -- lá nás žád -- né zlo -- by vír!
Dá -- me své re -- pu -- bli -- ce ví -- ce u -- hlí,
svou pra -- cí za -- jis -- tí -- me mír!
}

accompaniment = \chordmode {
  c1:m | f2:m g:7 | c2.:m c4:7 | f4:m7 f:7 bes2 |
  es2 c8:m g4.:m | as2 des4:m bes:7 | es4 g:m as d:7 | g1 |
  c2:m f:m | c4:m c f2:m | as2 es | g1 |
  c4:m f:m c:m c:7 | f1:m | es4 g:m as d:7 | g1 |
  c1 | f1:m | g1:7 | c2 g:m |
  a1:7 | d1:m | c2 d:7 | g1 |
  c1 | c4 fis:dim g2:7 | f1 | d2:7 g:7 |
  c2 e:7 | a2:m d:7 | c2 g:7 | c4 g:7 c g:7 |
  c2 gis:dim | a2:m d:7 | c2 bes:m | g2:7 c |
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
