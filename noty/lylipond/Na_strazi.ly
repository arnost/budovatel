\version "2.24.0"
\header {
        title = "Na stráži"
        composer = "T. Popov"
        poet = "K. Penev, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 168–171. Tisk je čtyřhlasá úprava pro smíšený sbor
% bez akordových značek; zde jen horní hlas. Vynechány vstupy mužských hlasů „My odrazíme vždy
% nepřítelův vpád“ (t. 14–22) a „na stráži budem věrni stát“ (t. 25–26).
% T. 28: v tisku „stát.“ jen půlová nota (takt by měl 3/4); doplněno na půlovou s tečkou podle t. 14.

melody = {
        \clef treble
        \time 4/4 \key g \major \tempo "Rozhodně" 4=104
        \partial 4 d'4 |
        g'2 d'4 r8 d'8 | g'4 d'4 a'8. d'16 d'8. d'16 | b'4-> a'4-> r4 r8 d'8 | a'2 d'4 r8 d'8 |
        a'4 d'4 e''8. e''16 d''8. c''16 | b'2. g'4 |
        e''4. e''8 e''8. e''16 fis''8. e''16 | d''2 b'4 r8 d''8 |
        c''4 b'4 a'8. a'16 b'8. c''16 | b'2. g'4 |
        e''4. e''8 e''8. e''16 fis''8. e''16 | d''2 b'4 r8 d''8 |
        b'8.-> d'16 d'8. d'16 a'4. b'8 | g'2. r4 |
        r4 b4 e'4 fis'4 | g'8. fis'16 e'8. fis'16 g'4 e'4 | r4 b'4 b'4 b'4 | b'8. b'16 b'8. b'16 e''4 r4 |
        r4 e'4 a'4 b'4 | c''8. b'16 a'8. b'16 c''4 b'4 | r4 e''4 e''4 e''4 | e''8. d''16 c''8. d''16 e''4 c''4 |
        b'4. fis'8 a'8 g'8 r8 e'8 |
        e''8. e''16 d''8. c''16 b'8 b'8 r8 b'8 | c''8. b'16 a'8. b'16 c''4. c''8 |
        b'8. a'16 g'8. a'16 b'4. b'8 | a'4. fis'8 b'8. a'16 g'8. fis'16 |
        e'2. r8 d'8 \bar "||"
        g'2 d'4 r8 d'8 | g'4 d'4 a'8. d'16 d'8. d'16 | b'4-> a'4-> r4 r8 d'8 | a'2 d'4 r8 d'8 |
        a'4 d'4 e''8. e''16 d''8. c''16 | b'2. g'4 |
        e''4. e''8 d''8. e''16 fis''8. e''16 | d''2 b'4 r8 d''8 |
        c''4 b'4 a'8. a'16 b'8. c''16 | b'2. g'4 |
        e''4. e''8 e''8. e''16 fis''8. e''16 | d''2 b'4 r8 d''8 |
        b'8.-> d'16 d'8. d'16 a'4. d''8 | g''2~ g''4 r4 \bar "|."
}

text = \lyricmode {
My druž -- ně a muž -- ně spo -- ji -- li své sí -- ly
a vlas -- ti jsme věr -- ná záš -- ti -- ta i pěst.
Tvou svo -- bo -- du nám ve -- lí há -- jit, ó, vlas -- ti,
di -- mi -- trov -- ská čest,
tvou svo -- bo -- du nám ve -- lí há -- jit
ta di -- mi -- trov -- ská, muž -- ná čest.
A po -- le ú -- rod -- ná a plod -- ná ne -- zni -- čí ne -- pří -- te -- lův vpád,
a po -- le ú -- rod -- ná a plod -- ná ne -- zni -- čí ne -- pří -- te -- lův vpád.
My zo -- ce -- le -- ni a svo -- bod -- ní a smě -- lí
na strá -- ži bu -- dem stát, na strá -- ži bu -- dem stát,
na strá -- ži vlas -- ti bu -- dem stát.
Ať zá -- pad, ať zá -- pad vy -- hro -- žu -- je zká -- zou,
tím ni -- kdy už na -- šim ne -- na -- že -- ne strach.
My z~o -- ce -- le jsme u -- ko -- vá -- ni
a so -- ky roz -- dr -- tí -- me v~prach,
my z~o -- ce -- le jsme u -- ko -- vá -- ni
a so -- ky roz -- dr -- tí -- me v~prach.
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        <<
          \new Voice { \melody }
        >>
        \midi { }
}
