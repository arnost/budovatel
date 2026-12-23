\version "2.24.0"
\header {
        title = "Pod vlajkou ATK"
        composer = "Jan Kapr"
        poet = "Jiří Kafka"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 122–123. V tisku je dvojhlasá sazba,
% zde jen horní (melodický) hlas; ozvěny „(Výš a vpřed)“, „(byl jim)“, „(byl jim dán)“
% zpívá v tisku spodní hlas, zde jsou v melodii. Varianty v závorkách (takty 10, 21, 25,
% 28 – „3.4.“) a rytmická výplň spodního hlasu v taktech 31–32 vynechány.

melody = \fixed c' {
        \clef treble
        \time 4/4 \key es \major \tempo "Rázný pochod" 4=120
        \autoBeamOff
  \repeat volta 4 {
    es4. f8 g4. as8 | bes2 c'2 | c'1-> | f4 r bes4. d'8 |
    c'2 g | g2 d' | c'2 r | r2 bes4. as8 |
    g2 f | as2. g4 | f1 | es4 r g c' |
    es'2 c' | es'2.-> d'4 | c'4 r as4.-> g8 | c'4-> r r2 |
    bes4. f8 bes4. f8 | bes2 c' | des'2 bes~ | bes4 r des es |
    as4. g8 as4. bes8 | ces'2 es' | bes2 f4 bes | bes,2 r |
    es4. f8 g4. as8 | bes2 c' | c'2 f | r2 as4 c' |
  }
  \alternative {
    \volta 1,2,3 { es'2-> c' | bes2 g | es2 r | r1 | }
    \volta 4 { es'1-> | c'2 r | f'1->~ | f'4 r es'2-> | es'1->~ | es'4 r r2 \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Pěj -- te s_ná -- mi pí -- seň sí -- ly,
pí -- seň ví -- ry v_lep -- ší svět,
o spor -- tov -- cích pěj -- te s_ná -- mi,
kte -- ří tou -- ží výš a vpřed. (Výš a vpřed).
Na -- ro -- ze -- ni k_smě -- lým či -- nům, (byl jim)
hr -- din -- ný duch byl jim dán, (byl jim dán),
k_tu -- hé káz -- ni, pev -- né vů -- li,
kaž -- dý z_nich je vy -- cho -- ván.
}

textB = \lyricmode {
\set stanza = "2."
Z_dí -- len vy -- šli do ka -- sá -- ren,
ve -- li -- ký před se -- bou cíl:
v_stej -- no -- kro -- ji za mír bít se,
na -- brat pro -- ti vál -- ce sil.
\skip 4 \skip 4 \skip 4
Spor -- tov -- ci z_to -- vá -- ren, po -- lí,
\skip 4 \skip 4
při -- šli zblíz -- ka, zda -- le -- ka,
\skip 4 \skip 4 \skip 4
po dva ro -- ky čest -- ně há -- jit
bar -- vu vlaj -- ky A -- T(é) K(á).
}

textC = \lyricmode {
\set stanza = "3."
V_ru -- ce stop -- ky s_ča -- sem rvou se,
bo -- ju -- jí o kaž -- dou píď,
kaž -- dý z_nich za pro -- hru v_bo -- ji
u -- mí tři -- krát zví -- tě -- zit.
\skip 4 \skip 4 \skip 4
Spor -- tov -- ci, o -- brán -- ci vla -- sti,
\skip 4 \skip 4
no -- vé do -- by ne -- sou štít,
\skip 4 \skip 4 \skip 4
v_če -- le s_pra -- cu -- jí -- cí tří -- dou
za svět mí -- ru jdou se bít.
mí -- ru jdou se bít.
}

accompaniment = \chordmode {
  \repeat volta 4 {
    es1 | es1 | bes1:7 | bes1:7 |
    es1 | es1 | c1:7 | c1:7 |
    f1:m | des1:7 | g1:7 | c1:m |
    as1 | g1:7 | c1:m | c1:m |
    bes1:m | f1:7 | bes1:m | bes1:m |
    des1:7 | as1:m | bes1:7 | bes1:7 |
    es1 | es1 | as1 | as1 |
  }
  \alternative {
    \volta 1,2,3 { as1 | bes1 | es1 | es1 | }
    \volta 4 { as1 | as1:7 | bes1:7 | bes2:7 es2 | es1 | es1 | }
  }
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
