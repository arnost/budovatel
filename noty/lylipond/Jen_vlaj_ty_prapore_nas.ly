\version "2.24.0"
\header {
        title = "Jen vlaj, ty prapore náš!"
        composer = "Oldřich Blecha"
        poet = "Míla Kulišan"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 38–39; píseň ze soutěže ROH. Jen melodie (1. hlas);
% ozvěny nižších hlasů v pauzách melodie („kupředu jen!“, „Hurá!“, „Zdar! Zdar!“ ap.) vynechány.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key e \major \tempo "Rázně" 4=116
        \autoBeamOff \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  \partial 4 \tuplet 3/2 { b,8[ cis dis] } |
  e4 e fis gis | e4 r r \tuplet 3/2 { cis8[ dis eis] } |
  fis4 fis gis( a) | fis4 r r gis8([ a)] |
  b4 b a gis | a4. gis8 fis4 gis8([ a)] |
  gis4 gis e gis | fis4 fis r \tuplet 3/2 { b,8[ cis dis] } |
  e4 r r \tuplet 3/2 { cis8[ dis eis] } | fis4 r r gis8([ a)] |
  b8 gis e e fis fis e dis | e4 r r e4 \bar "||"
  \key a \major
  a4 r8 e8 b4 cis' | a4 fis8 a e4 e | d'4 b cis' a |
  cis'8 b a cis' b4 fis | b4 b cis' d' | b2 r4 d' |
  cis'4 a fis b | e4 r r e8 e | fis4 fis r gis8 a |
  b4 e r a8 b | c'4 c' a c' | b2 r4 \tuplet 3/2 { e8[ fis gis] } |
  a2 a4 b | cis'4 a2 a8 gis | fis4 b gis e |
  a2 r4 \tuplet 3/2 { e8[ fis gis] } | a2 b4 bis | cis'4 a2 a8 b!8 |
  cis'4 d' b e | a2 r2 \bar "|."
}

text = \lyricmode {
Jen ráz -- ným kro -- kem ku -- pře -- du,
a hla -- vy vzhů -- ru měj -- me,
my mi -- lu -- je -- me pří -- ro -- du,
té mat -- ce v~ná -- ruč spěj -- me,
Pro zdra -- ví své, za lep -- ším jdem,
my má -- me to co dru -- hým je jen snem.
Jen vlaj, jen vlaj, ty pra -- po -- re náš,
jen ve -- se -- le se vě -- trem tře -- po -- tej,
vždy v~nás máš pev -- nou stráž,
jen nás si za -- vo -- lej!
Pro vlast na -- ši, pro pří -- ro -- du
srd -- ce v~hru -- di nám bi -- jí,
na strá -- ži jsou du -- še do -- bré
pod ju -- nác -- kou ko -- ši -- lí,
na strá -- ži jsou du -- še do -- bré
pod ju -- nác -- kou ko -- ši -- lí.
}

accompaniment = \chordmode {
  \partial 4 b4:7 |
  e4 cis:m fis:m b:7 | e2. cis4:7 |
  fis4:m b:m cis2:7 | fis4:m b:m fis:m b:7 |
  e2 cis:7 | fis2.:m b4:7 |
  e2 fis:7 | b1 |
  e4 b e cis:7 | fis4:m cis fis:m a:m |
  e4 cis:m fis:m b:7 | e2. e4:7 |
  a2 e:7 | a4 d a2 | e2:7 a |
  b2:7 e4 fis:7 | b2:m fis | b4:m e:m b:m e:7 |
  a2 b:7 | e1 | e1:7 |
  e2.:7 a8:m e:m | a2.:m b4:7 | e2. e4:7 |
  a4 d a e:7 | a4 d2 a4 | d4 b:m e2:7 |
  a4 d a e:7 | a2 b4:7 f:7 | a2. b4 |
  a4 d e2:7 | a4 d:m a2 |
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
