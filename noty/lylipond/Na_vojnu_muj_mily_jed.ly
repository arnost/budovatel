\version "2.24.0"
\header {
        title = "Na vojnu, můj milý, jeď"
        composer = "S. Obretenov"
        poet = "M. Isajev, český text K. Bednář"
}

% Podle zpěvníku Písně přátel (Naše vojsko, 1953), s. 156–159. Tisk je úprava pro sólo a smíšený sbor
% bez akordových značek; zde jen nápěv: v úvodu (t. 1–8) soprán sboru, dál horní hlas sóla.
% Doprovodné slabiky sboru („pa pa pam“, „plim ba ra bim bam“) vynechány.

melody = \relative c'' {
        \clef treble
        \time 2/4 \key c \major \tempo "Svěže, radostně" 4=96
        \mark \markup { \small "Sbor" }
        d4.( c8 | d8[ e] f4 | e4 f8[ e] | d4. g8) |
        d4.( c8 | d8[ e] f4 | e4 f8[ e] | d2) \bar "||"
        \mark \markup { \small "Sólo" }
        e2~( | e4 \tuplet 3/2 { d8[ c d]) } | e2~( | e4 \tuplet 3/2 { f8[ g f]) } |
        e2~( | e4 \tuplet 3/2 { d8[ e d]) } | a2~ | a2 |
        g4 a8[( b]) | c4. d8 | e4 d8[( c]) | d4 a8[( b]) |
        c4 d4 | e4. f8 | g4 f4 | e2 |
        \repeat volta 2 {
          a4 g8[( f]) | e4. d8 | c4 d8[( e]) | d4 a8[( b]) |
          c4 d4 | e4. d8 |
        }
        \alternative {
          { e4 f4 | g2 | }
          { c,4 b4 | a2 | }
        }
        \bar "|."
}

text = \lyricmode {
Hej hej
Hej hej hej hej
Za svou čap -- ku dej si kví -- tek,
na voj -- nu, můj mi -- lý, jeď.
Na sto bo -- jů, na sto bi -- tek
za vlast, že -- nu, sy -- na, sveď.
sy -- na sveď.
}

textII = \lyricmode {
\repeat unfold 6 { \skip 1 }
A když spat -- říš bles -- ky hřmí -- cí
nad vlas -- tí, jež ne -- zhy -- ne,
při -- lož puš -- ku pev -- ně k~lí -- ci,
ať se cí -- le ne -- mi -- ne!
ne -- mi -- ne!
}

textIII = \lyricmode {
\repeat unfold 6 { \skip 1 }
Tam u Bě -- la -- si -- ce ho -- ry,
u Var -- da -- ru v~křo -- vi -- nách,
smě -- le stůj tam pod pra -- po -- ry,
z~ne -- přá -- te -- lů ne -- měj strach!
ne -- měj strach!
}

textIV = \lyricmode {
\repeat unfold 6 { \skip 1 }
Než na pod -- zim spad -- ne lis -- tí
do za -- vá -- tých bí -- lých cest,
u -- val zká -- zu na fa -- šis -- ty,
za -- slou -- že -- ný dej jim trest!
dej jim trest!
}

textV = \lyricmode {
\repeat unfold 6 { \skip 1 }
Te -- bou bu -- de se pak chlu -- bit
i tvůj krás -- ný sy -- ná -- ček,
vet -- řel -- ce žes u -- měl hu -- bit,
žes byl v~bo -- ji chra -- brý rek!
chra -- brý rek!
}

\score {
        <<
          \new Staff = "mel" \new Voice = "one" { \autoBeamOff \melody }
          \new Lyrics \lyricsto "one" \text
          \new Lyrics \lyricsto "one" \textII
          \new Lyrics \lyricsto "one" \textIII
          \new Lyrics \lyricsto "one" \textIV
          \new Lyrics \lyricsto "one" \textV
        >>
        \layout { line-width = 18.0\cm }
}

\score {
        \unfoldRepeats <<
          \new Voice { \melody }
        >>
        \midi { }
}
