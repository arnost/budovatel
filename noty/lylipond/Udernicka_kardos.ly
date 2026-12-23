\version "2.24.0"
\header {
        title = "Údernícka"
        composer = "Dezider Kardoš"
        poet = "Belo Tkáč"
}

% Podle Zpěvníku naší tělovýchovy (Orbis, 1953), s. 166–167. Dvoutaktová
% předehra a stejná mezihra v 1. voltě jsou v tisku nástrojová figura
% (akord, triola a–h–c), zde pomlky. Závěrečný akord ve 2. voltě je zde
% jen horním tónem.

melody = \fixed c' {
        \clef treble
        \time 2/4 \key d \major \tempo "Odvážne, pochodom" 4 = 112
        \autoBeamOff
        \set melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy completionBusy)
  R2*2 |
  \repeat volta 2 {
    d'2 | a4. b8 | c'8-> r b8-> r | a4-> r |
    g4 b | a4. g8 | fis8-> r e8-> r | d4-> r |
    d'2-> | a4. b8 | c'8 r b8[( d')] | a4 r |
    g4 b | a4. g8 | fis8[ g] fis8.[ e16] | d4 r |
    e4. fis8 | g4 a8[( g)] | fis4-> a-> | r4 d |
    b2 | a4. g8 | fis4-> a-> | R2 |
    b4. cis'8 | d'4 e'8[( d')] | cis'4-> e'-> | r4 a |
    d'4 d' | cis'4 b | a4-> ais-> | b4-> cis'-> |
    \tempo "volněji" 4 = 96
    d'2\ff | a4. b8 | c'4-> b-> | a4 r |
    g4 b | a4. g8 | fis4-> g-> | a4-> r |
    \tempo "v tempu" 4 = 112
    b4. b8 | cis'4 b8[( a)] | d'2 | a4 a |
    b4 e' | cis'4. d'8 |
  }
  \alternative {
    { d'4~ d'8 r | R2*3 }
    { d'4~ d'8 r | d'8-> r r4 }
  }
  \bar "|."
}

text = \lyricmode {
Krá -- sna a i -- skri -- vá, na -- ša pie -- seň o -- hni -- vá.
Vzná -- šaj sa v_dia -- ľa -- vy, o -- sláv krá -- sny ži -- vot náš no -- vý.
Hlá -- saj kaž -- dú chví -- ľu, že má náš ľud si -- lu,
prá -- cou ú -- der -- ní -- ka sa na raj me -- ní re -- pub -- li -- ka.
Nás prá -- ca ne -- ťa -- ží, ce -- lý ná -- rod sú -- ťa -- ží,
prá -- ca dá -- va nám smer: Za več -- ný ľud -- stva mier!
mier!
}

accompaniment = \chordmode {
  r2 | r2 |
  \repeat volta 2 {
    d2 | d2 | d4 a4:m9 | d2 | g2 | g2:m | d4 a4 | d2 |
    d2 | d2 | d4 a4:m9 | d2 | g2 | a2:6 | d4 a4 | d2 |
    g2 | e4:m a4 | d4 d4:6 | d2:6 | g2 | a2 | d4 d4:6 | d2:6 |
    d2:m6 | e2:7 | a4 a4:6 | a2:6 | b2:m7 | e2 | a4 b4 | e4 a4 |
    d2 | d2 | d4 a4:m9 | d2 | g2 | a4.:6 a8 | d4 a4:7 | d2:7 |
    g2 | g4 a4 | d2:6 | a4 b4:m7 | e4:m7 e4:m | fis4.:m6 a8:7 |
  }
  \alternative {
    { d2 | r2 | r2 | r2 }
    { d2 | d2 }
  }
}

\score {
        <<
          \new ChordNames \with { noChordSymbol = "" } {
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
