\version "2.24.0"
\header {
        title = "Píseň francouzských přístavních dělníků"
        subtitle = "Chanson des dockers"
        composer = "Sullivan"
        poet = "Morelly"
        arranger = "český text Milan Kubr"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 84–85. Předehra jen horním hlasem.

melody = \relative c'' {
        \clef treble
        \time 4/4 \key c \major \tempo "Pochodem" 4=112
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy)
  g8[ g16 g] g4. b,8[ d g] |
  aes8[ aes16 aes] aes4. c,8[ es aes] |
  a2. g4 |
  c4 r r8 c,8 e g \bar "||"
  c4 b8 c b4 a8 g | a4 a r8 c,8 e g | c4. b8 c b a g |
  a2 r8 d,8 f a | d4 c8 d c4 b8 a | b4 b r8 a g a |
  b4 a8 c4 b8 a b | e,2 r8 c8 e g | c4 b8 c b4 a8 g |
  a4 a r8 c,8 e g | a4. g8 a g f e | a2 r8 a a a |
  b4. a8 b a gis a | c4 g! r8 g g g | g4 e8 g a4 fis8 a |
  b2 r8 c,8 e g \bar "||"
  \mark \markup \small "Refrén"
  c2 b4 g | e2 r8 c8 e g | c4. b8 d8. c16 b8 a |
  b4.( a8) g d f a | d2 c4 a | b2 r8 g a c |
  b4. a8 c b a b | a2 g8 \breathe c,8 e g | c2 b4 g |
  e2 r8 c8 e g | a4. g8 a g f e | a4 a r8 a a a |
  b2 a4 b | c2 r8 g g g | a4 a8. a16 b4 a8. g16 |
  d'2 c4 r \bar "|."
}

text = \lyricmode {
\repeat unfold 17 { \skip 1 }
Teď z~ná -- bře -- ží pří -- sta -- vů v~ši -- ré dál -- ky
po mo -- řích lo -- di roz -- ne -- sou náš zpěv,
že ni -- kdo z~nás ne -- chce už no -- vé vál -- ky,
že ni -- kdo z~nás už ne -- chce pláč a krev!
Je pro -- ti nám, kdo vra -- hům zbra -- ně sklá -- dá.
Viet -- na -- mu mír a ko -- nec bo -- jům všem,
ať mat -- kám vrá -- tí je -- jich sy -- ny vlá -- da,
ať zlo -- čin -- ců zba -- ví se na -- še zem!
Svou pís -- nič -- kou z~pří -- sta -- vů
chcem zpí -- vat těm, jimž slun -- ce ja -- ro vě -- stí,
svou pís -- nič -- kou z~pří -- sta -- vů
chcem zpí -- vat všem, kdo ne -- po -- zna -- li ště -- stí,
náš moc -- ný hlas z~pří -- sta -- vů
dnes pro -- le -- tá -- řům vše -- ho svě -- ta pa -- tří
a le -- tí dál k~Viet -- na -- mu:
Lid Fran -- ci -- e s~vá -- mi jde, vzhů -- ru bra -- tři!
}

accompaniment = \chordmode {
g1 aes1 f2. g4:7 c1
c1 c1 c1
d1:m d1:m g1:7
g1:7 c1 c1
c1 a1:7 d1:m
c1:dim c1 c2 d2:7
g1:7
c1 c1 c1
g1:7 d1:m g1:7
g1:7 c2:dim c2 c1
c1 a1 d1:m
b1 c1 f2 g2:7
g2:7 c2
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
