\version "2.24.0"
\header {
        title = "Píseň míru"
        composer = "D. Šostakovič"
        poet = "J. Dolmatovskij, česky Ilja Bart"
}

melody = \relative c' {
        \clef treble
        \time 2/4 \key f \major
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
        \tempo "Slavnostně" 4=88
        \partial 4 c8. c16 |
        \repeat volta 2 {
          c'4 a8. g16 | f4 g8. a16 | bes4 a8. g16 | c4 f,8. f16 |
          d'4 c8. bes16 | c4 a8. f16 | g4.( a8) | g8 r c,8. c16 |
          c'4 a8. g16 | f4 g8. a16 | bes4 a8. g16 | c4 f,8 f |
          d'4 d8 d | d8[ e] f d | c4.( a8) | g4~ g8 r |
          \tempo "Pomaleji" 4=72
          c4 a8[ bes] | c8[ f] e d | c2 | c4 a8 bes |
          c8[( f)] e d | e2 | e4 cis8[ d] | e8[ cis] d e |
          fis2 | g2~ | g4 d8 e | f4 e |
        }
        \alternative {
          { f2~ | f8 r \tag #'midi { \tempo 4=88 } c,8. c16 | }
          { f'2~ | f8 r \bar "|." }
        }
}

text = \lyricmode {
Z~na -- šich pra -- po -- rů k~vám vo -- lá mír v~šíř i dál,
ru -- dá krev hr -- di -- nů zá -- ří na nich.
Ná -- rod náš ce -- stou mí -- ru se k~bu -- dou -- cnu dal,
ka -- ždý z~nás vlast -- ní pra -- cí mír dnes brá -- ní.
Ja -- ro si vy -- bo -- jo -- val lid,
roz -- kvet -- la lou -- ka i stráň,
my chce -- me bo -- jo -- vat a žít,
mír vy -- rve vál -- ce zbraň. My jsme zbraň.
}

accompaniment = \chordmode {
        r4
        \repeat volta 2 {
          f1 c2:7 f2 bes2 f2 c1
          f1 c2:7 f2 bes1 f2 c2:7
          f1 f1 f4 g4:7 c2 a2 a2:7
          d2 g1:m bes4 c4:7
        }
        \alternative {
          { f1 }
          { f2 f4 }
        }
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } { \set chordChanges = ##t \accompaniment }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \removeWithTag #'midi \melody }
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
