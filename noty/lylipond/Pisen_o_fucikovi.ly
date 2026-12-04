\version "2.24.0"
\header {
        title = "Píseň o Fučíkovi"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

melody = {
        \clef treble
        \time 4/4 \key g \minor \tempo "Mírně, zpěvně" 4=88
\repeat volta 3 {
d''4~ d''8 c''16 bes'16 c''4 d''4 | bes'4 bes'4 r8 bes'8 a'8 g'8 |
c''4 c''4 bes'8 a'8 d'8 a'8 | g'2. r4 |
d''4~ d''8 c''16 bes'16 c''4 d''4 | f'4 f'4 r2 |
f''4~ f''8 es''16 d''16 es''4 f''4 | d''4 r4 r2 |
f''4~ f''8 es''16 d''16 es''4 f''4 | d''4 d''4 es''8 d''8 c''8 bes'8 |
a'4 c''4 bes'8 a'8 d'8 fis'8 | \key g \major g'2. d'8 g'8 |
a'4 g'2 d'8 g'8 | a'4 g'2 d'8 g'8 |
c''4 b'8 g'8 b'4 a'4 | g'2. a'8 b'8 |
c''4 a'8 g'8 fis'8 g'8 a'8 c''8 | b'4 g'2 b'8 c''8 |
d''4 c''8 b'8 a'8 b'8 c''8 e''8 | d''2. g'8 c''8 |
d''4 c''4 g''4 fis''8 e''8 |
\alternative {
  \volta 1,2 {
    d''8 c''8 b'8 c''8 d''4 c''8 b'8 | e''4 c''8 a'8 c''4 fis'4 |
    g'2.~ g'8 r8
  }
  \volta 3 { \key g \major
    d''8 c''8 b'8 c''8 d''4 d''8 e''8 |
    \key b \major fis''4 r4 e''8 dis''8 cis''8 dis''8 | fis''2. dis''8 e''8 |
    \time 3/4 fis''2.~ | \time 2/4 fis''2~ | fis''2~ |
    \tempo "Důrazně" 4=88 fis''8 r8 fis'8 b'8 | cis''4 b'8 r8 |
    \time 4/4 \tempo "Klidně" 4=69 fis''4 fis''4 fis''2~ | fis''4 fis''4 fis''2 |
    \time 3/4 \tempo "Důrazně" 4=88 fis'8 b'8 cis''4 b'4 | \time 1/4 r4 \bar "|."
  }
}
}
}

textA = \lyricmode {
\set stanza = "1."
Zas ja -- ro v_po -- lích svi -- tí, zas roz -- tál v_slun -- ci bí __ _ lý __ _ sníh,
ví -- tr u -- le -- hl v_kví -- tí a u -- di -- ve -- ně ztich,
báj pře -- krá -- sná když zně -- la o člo -- vě -- ku, v_je -- ho či -- nech hrdin -- ských.
Ze -- mě zpí -- vá, ze -- mě hří -- má, ze -- mě chce dí -- ky v_prá -- ci vzdát
to -- mu, kdo za -- bit v_bo -- ji ne -- u -- mí -- rá,
a jenž měl ži -- vot ne -- smr -- tel -- ně rád.
V_je -- ho slo -- vech nád -- her -- ný
od -- kaz ži -- vým zní: Rád vás mám, li -- dé, ví -- tě -- zní!
}

textB = \lyricmode {
\set stanza = "2."
K_cí -- li ho ve -- dla pra -- vda, bo -- jo -- val vče -- ra pro zí -- tře -- jší čas
a když se zlo -- ba zve -- dla, stál ja -- ko pev -- ná hráz.
A když psal po -- zdrav ze -- mi mi -- lo -- va -- né, zdra -- vil jím So -- vět -- ský svaz.
Ja -- ko ská -- ly, pev -- né ská -- ly pro -- ti všem vra -- hům bu -- dem stát
za to -- ho, je -- hož li -- dé mi -- lo -- va -- li
a jenž měl ži -- vot ne -- smr -- tel -- ně rád.
V_je -- ho slo -- vech nád -- her -- ný
od -- kaz ži -- vým zní: Rád vás mám, li -- dé, ví -- tě -- zní!
}

textC = \lyricmode {
\set stanza = "3."
Mír, pro něj v_ce -- lém svě -- tě bo -- ju -- je sla -- vně pra -- cu -- jí -- cí lid.
Mír, pro něj, li -- dé, bdě -- te, v_nás bu -- de vě -- čně žít.
Mír, a -- by li -- dé ži -- li, a -- by šťa -- stný člo -- věk člo -- vě -- ka měl rád.
Ze -- mě zpí -- vá, ze -- mě hří -- má, v_ra -- dost -- né prá -- ci slib chce dát,
my o mír vra -- hy pro -- sit ne -- bu -- de -- me,
my se s_vál -- kou o mír bu -- de -- me rvát.
Ce -- lým svě -- tem nád -- her -- ný
\repeat unfold 13 { _ }
od -- kaz ži -- vým zní: Rád vás mám, li -- dé, ví -- tě -- zní,
rád vás mám, __ li -- dé, bdě -- te!
Li -- dé, ví -- tě -- zní, li -- dé, bdě -- te!
}

accompaniment = \chordmode {
\repeat volta 3 {
g2:m c4:m d4 | g1:m | c2:m cis8:dim d4.:7 | g4:m g g:m g |
bes2 fis4:dim f4:7 | bes1 | d2:m c4:m d4:m | bes1 |
d2:m a4:dim f4 | g4:m bes4:7 es4 c4:m | a2:dim d2 | g4:m g2. |
g1 | g1 | c2 g4 b4:7 | e1:m |
a2:m b2:7 | e1:m | a2:m d2:7 | g2. c4 |
c1 |
\alternative {
  \volta 1,2 { g2 e2:7 | a2:m d2:7 | g1 }
  \volta 3 {
    g1 | b2 e8 b8 fis8 b8 | b1 |
    s2. | s2 | s2 | s2 | s2 | s1 | s1 | s2. | s4
  }
}
}
}

\score {
        <<
          \new ChordNames {
             \set chordChanges = ##t
              \accompaniment
            }
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \textA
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
