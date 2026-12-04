\version "2.24.0"
\header {
        title = "Srdce přátel blízká jsou"
        composer = "Radim Drejsl"
        poet = "Erich Sojka"
}

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key e \major
        \repeat volta 2 {
          \tempo "Pochodem" 4=116
          b4 b b8 gis4 b8 |
          cis8. cis16 b8 gis fis e fis4 |
          gis4 gis b8 gis4 b8 |
          cis,8 cis cis e fis e fis4 |
          gis8. gis16 fis8 e cis4. b8 |
          gis'4 gis b8 gis4 b8 |
          cis,8 cis cis e fis e fis4 |
          \time 2/4 gis8 gis gis b |
          \time 4/4 cis2.^\markup { \italic "poco ritenuto" } b8 r8 \bar "||"
          \tempo "Poněkud volněji" 4=100
          b,4 e fis4. gis8 |
          a8. a16 gis8 b fis4 e |
          e4 gis b4. cis8 |
          cis8 b e, fis gis2 |
          gis4 gis cis4. dis8 |
          e8. e16 dis8 cis b4 gis |
          e4 gis cis4. b8 |
          a8( gis) fis4 gis2 |
          gis4 gis cis4. dis8 |
          e8. e16 dis8 cis e4 b |
          cis4 a e'4. e8 |
          dis4. fis8 e2 |
        }
}

text = \lyricmode {
\set stanza = "1."
Bí -- lé o -- blá -- čky vlá -- hu ne -- sou od mo -- ří,
ře -- ka Jang -- tse -- kiang chle -- ba pla -- ví z_po -- ho -- ří,
pří -- te -- lo -- va pí -- seň po -- zdrav při -- ná -- ší,
kte -- rý k_srd -- cím ho -- vo -- ří, kte -- rý lás -- kou chví se.
Svě -- ta půl ta pí -- seň o -- be -- pí -- ná,
ne -- ztrá -- cí však vře -- lou no -- tu svou.
I když vzdá -- le -- ná je vel -- ká Čí -- na,
srd -- ce přá -- tel blíz -- ká jsou,
i když vzdá -- le -- ná je vel -- ká Čí -- na,
srd -- ce přá -- tel blíz -- ká jsou.
}

textb = \lyricmode {
\set stanza = "2."
Ja -- rem vo -- ní -- vá bí -- lý kví -- tek tře -- šňo -- vý,
ru -- dý čer -- vá -- nek rá -- no li -- dem na -- po -- ví
vrou -- cí pí -- seň z_dál -- ky, ži -- vot zvě -- stu -- je,
ži -- vot krás -- ný mí -- ro -- vý, bez hla -- du a vál -- ky.
}

accompaniment = \chordmode {
        \repeat volta 2 {
          e4 b cis:m b | cis4:m b a b | cis2:m gis:m | cis2:m a4 b |
          e2 b | cis2:m gis:m | fis2:m a4 b | e2 | b1:7 |
          e2 b | a4:6 gis:m6 b cis:m | e1 | cis2:m gis |
          cis1:m | a2 e | cis2:m a | fis2:m gis | cis1:m |
          a2 e | e4 fis:m cis2:m | b2 e |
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
          \new Lyrics \lyricsto "one" \textb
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
