\version "2.24.0"
\header {
        title = "Písnička na vojně"
        composer = "Radim Drejsl"
        poet = "Miroslav Kroh"
}

melody =  \relative c' {
        \clef treble
        \time 4/4 \key f \major \tempo "Živě" 4=126
\partial 4. c8^"Sólo" d e |
\repeat volta 3 {
f4 g8 f e4 a | d,2 r8 d e fis | g a4 g8 fis4 d | g2 r8 g a g |
c2. d4 | a4 r r f8 g | a4 bes a8 g f e | d4 r r2 |
f'4^"Sbor" f f e8 d | c2 r8 c d e | f4 f f e8 d | c2~ c8 r r4 |
bes4 bes bes8 g4 c8 | a4 a a8 f4 d'8 | bes4 bes bes8 g c4 |
a8 g f g a f a d | bes4 bes bes8 g4 c8 |
}
\alternative {
  { a4 a a8 f c'4 | bes bes r8 bes g c | f,4 r r2 | r2 r8 c^"Sólo" d e | }
  { a4 a a8 f4 d'8 | bes4 bes bes8 g c4 | f,4 r r2 | bes4 bes bes8 g4 c8 |
    a4 a a f8 c' | bes4 bes r8 bes g c | f,4 r r2^\markup { \italic "(zvolání:) „Budíček!“" } | r2 r8 c^"Sólo" d e | }
  { a4 a a8 f c'4 | bes bes r8 bes g c | f,2~ f8 r r4 \bar "|." }
}
}

text = \lyricmode {
\set stanza = "1."
Když ro -- ta na po -- chod vy -- ra -- zí,
pís -- nič -- ka vo -- já -- ky pro -- vá -- zí
a v_je -- jich ú -- smě -- vu
dá se ce -- lá ze -- mě do zpě -- vu.
S_pís -- nič -- kou, se zbra -- ní
vo -- ják se ka -- ždé -- mu u -- brá -- ní,
z_na -- šich ka -- sá -- ren zní zpěv ce -- lý den až do se -- tmě -- ní,
a -- ni jed -- né chví -- le ne -- ní, a -- by ne -- zně -- la
pí -- seň ve -- se -- lá, vždy -- cky o -- zve se zas!
}

textB = \lyricmode {
\set stanza = "2."
\repeat unfold 3 { \skip 1 }
na -- ve -- čer u -- sí -- ná,
s_pís -- nič -- kou svět -- ni -- ce zha -- sí -- ná,
pře -- mýš -- lí, zda ten den
skon -- čí pře -- ce je -- nom po -- pla -- chem.
Za je -- jich hla -- va -- mi
jde ti -- še pís -- nič -- ka chod -- ba -- mi,
služ -- by dot -- kne se, spá -- nek od -- ne -- se, ml -- čky po -- zdra -- ví
bdě -- lé strá -- že u zá -- sta -- vy, hm, hm, "–" "–" "–"
\repeat unfold 11 { \skip 1 }
\set stanza = "2."
Když ro -- ta
hm, hm, "–" "–" "–" "–" "–" "–" "–" "–" "–"
i když ne -- ní tu, bdí do ú -- svi -- tu, po -- tom o -- zve se zas:
}

textC = \lyricmode {
\set stanza = "3."
\repeat unfold 3 { \skip 1 }
svět -- ni -- ce pro -- bu -- dí,
vy -- ra -- zí ra -- dost -- ně ze hru -- dí
zpěv vlas -- ti má -- jo -- vý,
vo -- já -- ci mu v_pí -- sni od -- po -- ví.
Bu -- dí -- ček, tram -- po -- ty,
ty věč -- né po -- pla -- chy u ro -- ty,
ce -- sta za -- vá -- tá, pří -- skok do blá -- ta nás ne -- od -- ra -- dí,
za -- zpí -- vá -- me za -- se rá -- di, a -- by vždy zně -- la
\repeat unfold 41 { \skip 1 }
\set stanza = "3."
A když se
pí -- seň ve -- se -- lá, v_mí -- ru zpí -- va -- la nám!
}

accompaniment = \chordmode {
s4.
\repeat volta 3 {
f2 a:7 | d2.:m d4:7 | g2:m d:7 | g1:m |
c1:7 | f2. g4:m | a1:7 | d2.:m c4:7 |
f1 | c:7 | f2. bes4 | c1:7 |
g2:m7 c | f1 | g2:m7 c |
f1 | g2:m7 c |
}
\alternative {
  { f1 | g2:m7 c | f1 | s1 | }
  { f1 | g2:m7 c:7 | f1 | g2:m7 c:7 |
    f1 | g2:m7 c:7 | f1 | s1 | }
  { f1 | g2:m7 c:7 | f1 }
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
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
        \midi { \tempo 4=126 }
}
