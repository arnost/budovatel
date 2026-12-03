\version "2.24.0"
\header {
        title = "Země krásná"
        composer = "Radim Drejsl"
        poet = "Miloslav Zachata"
}

melody =  \relative c'' {
        \clef treble
        \time 4/4 \key f \minor \tempo "Volně" 4=80
        \repeat volta 3 {
          \key f \minor
          as4^\markup { \italic "Sólo" } as g8 f g as |
          f2 c |
          c'4 c des8 c des es |
          c2. r4 |
          c4 f~ f8 c bes as |
          bes4 es~ es8 des c bes |
          as4 as g8 f c' c |
          f,2. r4 \bar "||"
          \key f \major
          f4^\markup { \italic "Sbor" } c bes8 a bes c |
          d2 c4 r4 |
          f4 g a8 g f d |
          c2 r2 |
          d'4 bes g8 e g c |
          c4 c r4 d,8 e |
          f4 des2 es8 f |
          as8 ges des2 des'8 des |
          d4 d2 d8 d |
        }
        \alternative {
          { e8 e e4 d8 c g( c) }
          { e8 e e4 c8 c c4 \bar "||" }
        }
        a4 a g8 f g a |
        f2 c4 r4 |
        c'4 c des8 c des es |
        c4 r4 r2 |
        c4 f~ f8 c bes as |
        bes4 es~ es8 d c bes |
        r8 c b c e d a d |
        r4 c8 bes c4 c |
        f1~ |
        f4 r4 r2 \bar "|."
}

text = \lyricmode {
\set stanza = "1."
Bá -- je pěv -- ců od pra -- dáv -- na
věn -- čí ně -- hou na -- ši zem,
o krá -- se je -- jí dál pí -- sně zně -- jí
v_na -- šich srd -- cích bez kon -- ce.
Z_krás -- né ze -- mě vy -- rů -- stá -- me,
s_ní je spo -- jen o -- sud náš,
v_ní je chléb i tvr -- dý ká -- men,
v_ní je lá -- ska na -- še ne -- smír -- ná,
v_ní je lá -- ska na -- še ne -- smír -- ná, ne -- smír -- ná.
}

textb = \lyricmode {
\set stanza = "2."
Kru -- tá voj -- ska mno -- hých chá -- nů
vztáh -- la sto -- krát zbra -- ně své,
zem v_slá -- vě vsta -- la a zpát -- ky hna -- la
v_kr -- vi ci -- zí ve -- třel -- ce.
Ja -- ko hrad -- ba ne -- do -- byt -- ná,
ja -- ko ši -- ky hu -- si -- tů
půj -- dou vstříc ví -- těz -- ným bit -- vám
tan -- ky v_há -- jích, let -- ci v_blan -- ky -- tu,
tan -- ky v_há -- jích, let -- ci v_blan -- ky -- tu, v_blan -- ky -- tu.
}

textc = \lyricmode {
\set stanza = "3."
Po -- hleď na svou ze -- mi rod -- nou,
kte -- rá mat -- kou je nám všem,
je mír tu s_ná -- mi, chcem mír všem brá -- nit,
ať v_nás ži -- je bez kon -- ce.
Z_krás -- né ze -- mě vy -- rů -- stá -- me,
s_ní je spo -- jen o -- sud náš,
v_ní je chléb i tvr -- dý ká -- men,
v_ní je sí -- la na -- še mo -- hut -- ná,
v_ní je sí -- la na -- še
\repeat unfold 6 { \skip 1 }
mo -- hut -- ná, mo -- hut -- ná.
Z_krás -- né ze -- mě vy -- rů -- stá -- me,
s_ní je spo -- jen o -- sud náš,
je mír tu s_ná -- mi, chcem mír všem brá -- nit,
pro mír je na -- še sí -- la, sí -- la mo -- hut -- ná.
}

accompaniment = \chordmode {
        \repeat volta 3 {
          f2:m g4:7.5- c | f1:m | f2:m bes4:m es:7 | as1 |
          f1:m | bes2:m es4:7 c:7 | f2:m bes4:m c:7 | f1:m |
          f2 bes | c2:7 f | f2 g:7 | c1 |
          c1:7 | f1 | des1 | ges1 | g1:m |
        }
        \alternative {
          { c1:7 }
          { c1:7 }
        }
        f2. a4:7 | d2:m a:m | f2 bes4:m es:7 | as1 |
        f1:m | bes1:m | f1 | s4 bes a:m c:7 | f1 | f1 |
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
          \new Lyrics \lyricsto "one" \textc
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new ChordNames \accompaniment
          \new Voice { \melody }
        >>
        \midi { \tempo 4=80 }
}
