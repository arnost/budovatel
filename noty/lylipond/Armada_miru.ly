\version "2.24.0"
\header {
        title = "Armáda míru"
        composer = "Harry Macourek"
        poet = "M. Staněk"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 114–115. V refrénu je v tisku
% dvojhlas, zde jen horní (melodický) hlas.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key f \minor \tempo "Pochodem" 4=112
        \autoBeamOff
  as4 g8. f16 g8 f e4 | f4 r r2 | as4 g8 as bes4 es | as4 bes c'2 |
  as4 g8 f bes as g4 | f4 r r8 f g as | bes4 bes b bes | c'2 r4 e8 f \bar "||"
  \key f \major
  g4 c c'4. bes8 | a4 f r e8 f | g4 c c' bes | a2 r4 bes8 c' |
  d'4 fis g a | c'4 bes r a8 g | f4 d e f | g2 r4 e8 f |
  g4 c c'4. bes8 | a4 f r e8 f | g4 c c' bes | a4 r r bes8 c' |
  d'4 fis g a | c'4 bes e' d' | c'8 a f4 r g8 a | f4 r r2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Ve jmé -- nu hu -- si -- tů jdem
z_to -- vá -- ren, z_po -- lí druž -- stev -- ních,
brá -- ní -- me děl -- nic -- kou zem,
a -- by zněl šťast -- ný dět -- ský smích.
Pro -- ti hor -- dám ú -- toč -- ní -- ků
děl -- ník zbra -- ně vy -- ko -- vá,
slá -- va na -- šim ú -- der -- ní -- kům,
jde ar -- má -- da li -- do -- vá.
Chce -- me v_mí -- ru žít a v_kli -- du,
ni -- kdy v_bo -- ji ne -- zhy -- nem,
vši -- chni pů -- jdem, věr -- ni své -- mu li -- du,
s_Gott -- wal -- dem, Sta -- li -- nem.
}

textB = \lyricmode {
\set stanza = "2."
Na strá -- ži bu -- de -- me dnes
vo -- já -- ci ar -- mád li -- do -- vých,
zni -- čí -- me vá -- leč -- ný běs,
voj -- ska jdou stá -- tů mí -- ro -- vých.
}

textC = \lyricmode {
\set stanza = "3."
Prá -- ci čest na věč -- ný čas,
pra -- po -- ry, leť -- te k_vý -- ši -- nám,
ať ži -- je So -- vět -- ský svaz,
pre -- si -- dent děl -- ník ve -- lí nám!
}

accompaniment = \chordmode {
f2:m bes4:m c4:7 | f2:m c2:7 | f2.:m es4:7 | as4 es as c:7 |
f2:m bes4:m c:7 | f1:m | bes2:m g:7 | c1 |
c1:7 | f1 | c1:7 | f2 f:7 |
d1:7 | g1:m | g1:7 | c1 |
c1:7 | f1 | c1:7 | f2 f:7 |
d1:7 | g2:m e:7 | f2 bes4 c:7 | f1 |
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
          \new Lyrics \lyricsto "one" \textC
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
