\version "2.24.0"
\header {
        title = "Přišel čas"
        subtitle = "Věnováno ČSM"
        composer = "Dalibor C. Vačkář"
        poet = "Dalibor C. Vačkář"
}

% Podle zpěvníku My všichni (Orbis, 1949), s. 78–79; jen melodie (1. hlas, tučně) a akordové značky.
% Takt před refrénem má v tisku jen doprovodné akordy spodních hlasů (melodie pauzuje).

melody = \fixed c {
        \clef treble
        \time 2/2 \key d \major \tempo "Pochodem" 2=60
        \autoBeamOff
  \partial 2 d'4\f fis'4 |
  \repeat volta 2 {
    a'4 r4 fis'4 r8 a'8 | d''2 d''2 | g'4 r4 g'4 r8 g'8 | b'1 |
    fis'2 d'4 r8 fis'8 | a'2 a'2 | e'1~ | e'4 r4 fis'4 e'4 | d'4 r4 d'4 r8 d'8 |
    fis'2 a'2 | d'2. b4 | a4 r4 d'4 e'4 | fis'4 r4 e'4 d'4 | e'4 d'4 cis'4 r4 |
    d'1~ |
  }
  \alternative {
    { d'4 r4 d'4 fis'4 | }
    { d'4\repeatTie r4 cis'4\mf d'4 | }
  }
  e'4 r4 r4 e'4 | fis'4 r4 r4 fis'4 |
  g'4 r8 g'8 a'4 r8 a'8 | b'4 r8 b'8 cis''4 r8 cis''8 | d''2.-> d''4 | cis''4 b'4 ais'4 b'4 |
  cis''1~ | cis''4 r4 b'4 cis''4 | e''2. d''4 | cis''2 b'2 | a'2. fis'4 | d'4 r4 e'4 fis'4 |
  g'2. e'4 | cis'4 e'4 g'4 b'4 | a'1~ | a'4 r4 b'4 cis''4 | e''2. d''4 | cis''2 b'2 |
  a'2. fis'4 | d'4 r4 e'4 fis'4 | g'4 r8 g'8 a'4 r8 a'8 | b'4 r8 b'8 cis''4 r8 cis''8 | d''1~ |
  d''4 r4 r2 \bar "||"
  \key g \major
  R1 | r2 d''4\mf b'4 |
  \repeat volta 2 {
    d''1-> | d'4 r4 d''4 b'4 | d''1-> | d'4 r4 d''4 b'4 |
    d''2 c''4 a'4 | c''2 b'4 r8 g'8 | b'1 | a'4 r4 d''4 b'4 |
    d''1-> | d'4 r4 d''4 b'4 | e''1-> | b'4 r4 a'4 b'4 |
    a'2 d''4 b'4 | a'4 r8 a'8 b'4 cis''4 | d''1~ | d''4 r4 d''4 cis''4 |
    c''4 r4 a'4 b'4 | c''4 r4 b'4 a'4 | g'4 r8 fis'8 g'4 a'4 | b'4 r4 d''4 cis''4 |
    c''4 r4 a'4 b'4 | c''4 r4 b'4 a'4 | g'4 r8 a'8 b'4 cis''4 | d''4 r4 d''4\ff b'4 |
    d''1-> | d'4 r4 d''4 b'4 | e''2-> d''2 |
    d''4 c''4 a'4 a'4 | c''2 b'4 r8 d'8 | b'2-> a'2 | g'1->~ |
  }
  \alternative {
    { g'4 r4 r2 | }
    { g'4\repeatTie r4 r2 \bar "|." }
  }
}

text = \lyricmode {
\set stanza = "1."
Při -- šel čas, pojď -- te vši -- chni sem me -- zi nás,
kdo do -- brou vů -- li má, __ chce -- me dnes se vče -- rej -- škem ú -- čto -- vat,
ví -- me přec, co se u -- dě -- lat má. __
\set stanza = "2." Při -- šel
\skip 1 Chce -- me čin, jen čin a bez po -- chyb a bez vy -- tá -- ček ráz -- ně do bu -- dou -- cna jít, __
a své krás -- né vla -- sti chrá -- nit čest, z_je -- jí slá -- vy ti -- chou ra -- dost mít, __
vši -- chni k_prá -- ci zat -- nout pád -- nou pěst, chce -- me já i ty a vši -- chni šťast -- ně žít! __
Ba -- ri -- ká -- dy, ba -- ri -- ká -- dy pro -- ti všem, kdo plo -- dí svár a vá -- dy.
Ba -- ri -- ká -- dy, ba -- ri -- ká -- dy pro -- ti všem, kdo se mí -- ru pro -- ti -- ví. __
Ja -- ko zeď bu -- dem teď vši -- chni stá -- ti po -- spo -- lu,
je -- den štít bu -- dem mít z_prá -- ce vlast -- ních mo -- zo -- lů.
Ba -- ri -- ká -- dy, ba -- ri -- ká -- dy na o -- chra -- nu prá -- ce za věč -- ný mír. __
}

textB = \lyricmode {
\skip 1 \skip 1
čas, pojď -- te vši -- chni sem me -- zi nás,
zvon slav -- ně vy -- zvá -- ní, __ chce -- me dnes lep -- ší zí -- třek bu -- do -- vat,
nu -- že vpřed, s_chu -- tí do no -- vých dní.
\repeat unfold 62 { \skip 1 }
\set stanza = "2."
Zpí -- vej s_ná -- mi, zpí -- vej s_ná -- mi, ve zpě -- vu bý -- val zdroj na -- ší slá -- vy.
Pra -- cuj s_ná -- mi, pra -- cuj s_ná -- mi, prá -- ce nás v_je -- den tá -- bor sjed -- no -- tí! __
Zpě -- vu zdar, prá -- ci čest, pojď -- me je -- den se vše -- mi,
a -- by byl je -- den cíl zde a všu -- de na ze -- mi!
Zpí -- vej s_ná -- mi, pra -- cuj s_ná -- mi v_re -- vo -- lu -- ční chví -- li za le -- pší čas! __
}

accompaniment = \chordmode {
  \partial 2 s2 |
  \repeat volta 2 {
    d1 | d1 | g1 | a1:7 |
    d1 | d1 | e1:m7 | a1:7 | b1:m |
    d1 | e1:m7 | d1 | d1 | a1:7 |
    d1 |
  }
  \alternative {
    { d1 | }
    { d1 | }
  }
  a1 | d1 |
  a2:7 d2 | a1:7 | b1:dim | cis1:7 |
  fis1 | fis1 | e1:m | a1:7 | d1 | d1 |
  a1:7 | a1:7 | d1 | d2 g4 fis4:m | e1:m | a1:7 |
  d1 | d1 | g2 e2:m7 | a1:7 | d1 |
  g1 |
  g1 | g1 |
  \repeat volta 2 {
    g1 | g1 | g1 | g1 |
    g1 | d1:7 | e2:m a2:7 | d2 g2 |
    g1 | g1 | e1:m | e1:m |
    d1 | a1:7 | d1 | d1 |
    d1:7 | d1:7 | g1 | g1 |
    d1:7 | d1:7 | e2:m7 a2:7 | d2 g2 |
    g1 | g1 | g1:7 |
    c2 c2:m | g1 | d2 d2:7 | g1 |
  }
  \alternative {
    { g1 | }
    { g1 | }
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
