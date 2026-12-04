\version "2.24.0"
#(set-global-staff-size 18)

% Dvořák – Sinfonie Nr. 9 „Aus der Neuen Welt“, 2. Satz (Largo)
% Ausschnitt in einer Bearbeitung für vier Bratschen
% Übertragen aus der gescannten Partitur (PDF) nach LilyPond.

\header {
  title    = "Second Movement"
  subtitle = "Excerpt from the New World Symphony"
  composer = "Antonín Dvořák"
  tagline  = ##f
}

\paper {
  #(set-paper-size "a4")
  max-systems-per-page = 3
}

% Textmarken für cresc./dim. (wie im Original als reiner Text)
crescT = _\markup { \italic "cresc." }
dimT   = _\markup { \italic "dim." }

global = {
  \key c \major
  \time 4/4
  \tempo 4 = 60
  s1*33
  \time 2/4 s2
  \time 4/4 s1*10
  \bar "||" \key c \minor
  \tempo 4 = 72
  s1*7
  s1^\markup { \italic "poco rit." }
  \bar "||" \tempo 4 = 66
  s1*10
  \bar "||" \tempo 4 = 72
  s1*14
  \bar "||" \tempo 4 = 66
  s1*12
  \bar "||" \key c \major
  \tempo 4 = 60
  s1*18
  s1^\markup { \italic "rit." }
  \bar "||" s1^\markup { \italic "a tempo" }
  s1*4
  s1^\markup { \italic "rit." }
  \bar "||" \tempo 4 = 48
  s1*2
  \bar "|."
}

violaI = {
  \clef alto
  % 1–6
  g'2\pp fes'2 | g'2 fes'2 | ees'2\crescT aes'2 | g'2.\f\fermata\dimT r4 |
  e''4.\pp e''8 e''2~ | e''8 d''8 e''2. |
  % 7–11
  e''2( c''2) | b'1 | c''1 | c''4( g'4~ g'2) |
  a'8.\mp\crescT c''16 c''4 b'8( g'8) a'4 |
  % 12–16
  a'8\mf\dimT c''8 b'8( g'8) a'2 | a'8.\mp\crescT c''16 c''4 b'8( g'8) a'4 |
  a'8\mf\dimT c''8 b'8( g'8) a'2 | c''2~\pp c''8 g'8 e'8( c'8) | f'4 d'8. e'16 f'2 |
  % 17–20
  e'8.\mp\crescT g'16 g'4 c''8. d''16 e''4 |
  d''8.\f\dimT c''16 d''8( a'8) c''2 |
  d''8.\pp c''16 d''8( a'8) c''2 | d''4. c''8 d''4 a'4 |
  % 21–25
  c''2 \tuplet 3/2 { c''8 e'( g') } \tuplet 3/2 { c''8 e'( g') } |
  c''2 des''2 | c''2\crescT( cis''2) | c''2\fz d''2\crescT | e''1\ff~ |
  % 26–31
  e''2 e'2~\pp | e'8. g'16 g'4 f'8( d'8) e'4 | c'8( e'8) d'8( b8) c'2 |
  e'8. g'16 g'4 f'8( d'8) e'4 | c'8( e'8) d'8( b8) c'2 | c'8( e'8) d'8( b8) c'2 |
  % 32–35
  c''8(\crescT e''8) d''8( b'8) c''8( a'8) b'8( g'8) |
  c''8( e''8) d''8( b'8) c''8( a'8) b'8( g'8) |
  c''8(\mp\dimT a'8) b'8( g'8) |
  c''2. bes'8 aes'8 |
  % 36–41
  g'1~\pp | g'2( g'8) a'8 g'8( f'8) |
  e'8.\crescT g'16 g'4 c''8. d''16 e''4\f |
  d''8.\dimT c''16 d''8( a'8) c''2 |
  d''8.\mp\dimT c''16 d''8( a'8) c''2 | d''4.\pp c''8 d''4 a'4 |
  % 42–45
  e'8.\p g'16 g'4 e'8( d'8) c'4 | e'8.\crescT g'16 g'4 e'8( d'8) c'4 |
  e'8.\mp\dimT g'16 g'4 e'8. g'16 g'4 | e'8. g'16 g'2.~\pp |
  % 46–53  (c-Moll)
  g'2 f'2 | g'2 f'2 | d'4\crescT ees'2 d'4 | g'2\mp\dimT g'2 |
  g'2\pp f'2 | g'2 f'2 | ees'2\crescT ees'2 | ees'1\mp\dimT |
  % 54–58
  c'2\pp d'4( ees'4) | g'4\crescT f'2 aes'4~ | aes'4\mp g'4~ g'8 f'4 ees'8 |
  ees'4\dimT d'4 f'8.[ ees'32 f'32] ees'8[ d'8] | ees'16\pp c'8.~ c'2. |
  % 59–63
  ees'2\p f'4(\crescT g'4) | bes'4. c''16 bes'16 bes'16 g'8.~ g'4\mf |
  f'4.\dimT g'8 aes'4 ees'4 | ees'2 f'8.[ ees'32 f'32] ees'8.[ c'16] | c'1~\pp |
  % 64–69
  c'8 r8 \tuplet 3/2 { c'8 d' ees' } f'2 |
  g'8 r8 \tuplet 3/2 { c'8\crescT d' ees' } f'2 |
  g'2( aes'4)\f g'4~ | g'8\dimT f'8 d'8 ees'8~ ees'8 f'8 ees'8 d'8 |
  c'8\p r8 \tuplet 3/2 { ees'8 f' g' } aes'2 |
  g'8 r8 \tuplet 3/2 { ees'8\crescT f' g' } aes'2\f |
  % 70–77
  aes'2\crescT des'2 | g'2.\ff\dimT ees'8 c'8 | b8\mf r8 r4 r2 | r2 r4 des''4~\p |
  des''2. c''4~ | c''4\dimT b'4 aes'2~ | aes'4\pp g'4 fis'2~ |
  fis'4 g'4 aes'8( g'8) d'8( ees'8) |
  % 78–84
  c'2 d'4(\crescT ees'4) | g'4\mp\dimT f'2 aes'4~ | aes'4 g'4~ g'8 f'4 ees'8 |
  ees'4 d'4 f'8.[ ees'32 f'32] ees'8[ d'8] | ees'2.\pp c'8 d'8 |
  ees'2 f'4(\crescT g'4) | bes'4. c''16 bes'16 bes'16 g'8.~ g'8 ees'8\mf |
  % 85–89
  f'4.(\dimT g'8) aes'4( ees'4) |
  ees'4(\pp d'4) f'8.[ ees'32 f'32] ees'8[ d'8] |
  \tuplet 3/2 { ees'8 d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { ees'8 d' bes } bes4~ bes8 d'8 c'8( bes8) |
  \tuplet 3/2 { ees'8 d' c' } g'2.\fermata |
  % 90–98  (C-Dur)
  e'1\pp | f'1 | e'2 e'2 | f'2 e'2 |
  a'8. c''16 c''4 b'8( g'8) a'4 | a'8( c''8) b'8( g'8) a'2 |
  a'8( c''8) c''4 b'8( g'8) r4\fermata | a'2 r4\fermata a'8( c''8) |
  b'8( g'8) a'2 r4\fermata |
  % 99–105
  e'8. g'16 g'4 e'8. d'16 c'4 | d'8. e'16 g'8. e'16 d'4 cis'4 |
  e'8.\crescT g'16 g'4 c''8. d''16 e''4\f |
  d''8.\dimT c''16 d''8( b'8) c''2\p |
  d''8. c''16 d''8( a'8) c''8 c'8 e'8 g'8 |
  a'2~ a'8 g'8 c''8( a'8) |
  g'8(\dimT e'8) a'8( g'8) e'8 g'16 e'32( f'32) e'8( d'8) |
  % 106–110
  c'8(\pp e'8) g'8 e''16( d''16) c''16( d''16 c''16 a'16) g'8( e'8) |
  e'4 c'8( d'8) e'8 g'4 e'8 | e'4( d'4) c'4( a'4) |
  c''2 des''2 | c''2 des''2 |
  % 111–116
  c''2\crescT d''2 | e''1\f\dimT |
  r8 c'8\p e'8 g'8 c''8\dimT d'8 e'8 g'8 |
  c''1~\pp | c''4 r4 e'4 r4 | e'2~ e'8 r8 r4 |
}

violaII = {
  \clef alto
  % 1–6
  ees'2\pp e'2 | ees'2 e'2 | ees'2\crescT f'2 | g'2.\f\fermata\dimT r4 |
  c''4.\pp c''8 c''2~ | c''8 b'8 c''2. |
  % 7–11
  c''2( g'2) | g'1 | g'2( aes'2) | f'2( e'2) |
  f'8\mp\crescT a'8 a'4 g'8( e'8) f'4 |
  % 12–16
  f'8\mf\dimT a'8 g'8( e'8) f'2 | f'8\mp\crescT a'8 a'4 g'8( e'8) f'4 |
  f'8\mf\dimT a'8 g'8( e'8) f'2 | e'1\pp | b1 |
  % 17–20
  e'4(\pp d'4) c'4( g'4) | a'4.( f'8) e'2 | a'4.( d'8) e'2 | a'2. d'4 |
  % 21–25
  e'2 g'2 | g'2( fis'2) | g'2(\crescT a'2) | a'2\fz a'4\crescT b'4 | c''1\ff~ |
  % 26–31
  c''2 c'2~\pp | c'8( e'8) e'4 d'8( b8) c'4 | a8( c'8) b8( g8) a2 |
  c'8( e'8) e'4 d'8( b8) c'4 | a8( c'8) b8( g8) a2 | a8( c'8) b8( g8) a2 |
  % 32–35
  a'8(\crescT c''8) b'8( g'8) a'8( f'8) g'8( e'8) |
  a'8( c''8) b'8( g'8) a'8( f'8) g'8( e'8) |
  a'8(\mp\dimT f'8) g'8( e'8) |
  e'4 f'4 fis'2 |
  % 36–41
  g'4\pp e'4 c'2 | f'4 a'8. g'16 f'8 f'8 e'8( d'8) |
  c'8(\crescT e'8) d'4 c'4( g'4)\f |
  a'2(\dimT g'2) | a'4.(\mp\dimT d'8) e'2 | a'2.\pp d'4 |
  % 42–45
  c'8.\p e'16 e'4 c'8( g8) e4 | c'8.\crescT e'16 e'4 c'8( g8) e4 |
  c'8.\mp\dimT e'16 e'4 c'8. e'16 e'4 | c'4\pp r4 r2 |
  % 46–53  (c-Moll)
  \tuplet 3/2 { ees'8\mp d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { ees'8 d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { bes8\crescT g bes } c'4 aes16( c' bes aes) bes4 |
  g4\f\dimT \tuplet 3/2 { bes8 g bes } c'2 |
  \tuplet 3/2 { ees'8\mp d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { ees'8 d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  c'16(\crescT ees') g' g' g'4~ g'8 f'8 \tuplet 5/4 { ees'16 f' aes' g' f' } |
  c''1\f\dimT |
  % 54–58
  c'1\pp | ees'4\crescT des'2 f'4~ | f'4\mp ees'4~ ees'8 d'4 c'8 |
  c'2.\dimT b4 | c'16\pp g8.~ g2. |
  % 59–63
  c'2\p d'4(\crescT ees'4) | d'2 ees'2\mf |
  aes4.\dimT des'8 c'2 | c'2. b8 g8 | c'1\pp |
  % 64–69
  \tuplet 3/2 { ees'8 d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { ees'8\crescT d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { bes8\f g bes } c'4 aes16( c' bes aes) bes4 |
  g4\dimT \tuplet 3/2 { bes8 g bes } c'2 |
  \tuplet 3/2 { ees'8\p d' c' } c'4~ c'8 ees'8 d'8( c'8) |
  \tuplet 3/2 { ees'8\crescT d' c' } c'4~ c'8 ees'8\f des'8( c'8) |
  % 70–77
  \tuplet 3/2 { f'8\crescT ees' des' } des'4 aes'8( f'8) ees'8( des'8) |
  des''8(\ff\dimT c''8) b'8( bes'8) a'8( aes'8) g'8( fis'8) |
  aes'8( g'8) f'8( ees'8) d'8(\dimT c'8) b8 f'8 |
  ees'4(\p d'2) r4 | ges'4( f'4) ees'2 | d'2.(\dimT ees'4) | d'1~\pp |
  d'8 r8 r4 r2 |
  % 78–84
  g2\pp c'2\crescT | ees'4\mp\dimT des'2 f'4~ | f'4 ees'4~ ees'8 d'4 c'8 |
  c'2. b8 g'8 | g'2~\pp g'8 r8 g8 b8 | c'2 d'4(\crescT ees'4) | f'2(\mf ees'2) |
  % 85–89
  des'2\dimT ees'4( c'4) | c'2.\pp b4 | c'2 c'2 | c'2 bes2 |
  ees'4 d'2.\fermata |
  % 90–98  (C-Dur)
  e'8.\mp g'16 g'4 e'8. d'16 c'4 | d'8. e'16 g'8. e'16 d'2 |
  e'8. g'16 g'4 e'8. d'16 c'4 | d'8(\dimT e'8) d'8. c'16 c'2\pp |
  f'8 a'8 a'4 g'8( e'8) f'4 | f'8( a'8) g'8( e'8) f'2 |
  f'8( a'8) a'4 g'8( e'8) r4\fermata | f'2 r4\fermata f'8( a'8) |
  g'8( e'8) f'2 r4\fermata |
  % 99–105
  R1 | R1 | e8.\pp\crescT g16 g4 c'8. d'16 e'4\f |
  f'2(\dimT e'2\p) | a'4.( d'8) e'2 | d'8. c'16 d'8( a8) c'2~ | c'1~\dimT |
  % 106–110
  c'8\pp r8 r4 r2 | R1 | R1 | g'2\pp ees'2 | g'2 a'2 |
  % 111–116
  f'2.\crescT f'4 | g'1\f\dimT |
  r8 e8\p c'8 d'8 e'8\dimT g8 c'8 d'8 |
  e'1~\pp | e'4 r4 c'4 r4 | c'2~ c'8 r8 r4 |
}

violaIII = {
  \clef alto
  % 1–6
  bes2\pp a2 | bes2 c'2 | c'2\crescT c'4 d'4 | e'2.\f\fermata\dimT r4 |
  g'4.\pp g'8 g'2~ | g'8 g'8 g'2. |
  % 7–11
  e'8.\mp g'16 g'4 e'8. d'16 c'4 | d'8. e'16 g'8. e'16 d'2 |
  e'8. g'16 g'4 e'8. d'16 c'4 | d'8( e'8) d'8. c'16 c'2 |
  a2\pp g4( a4) |
  % 12–16
  a4( g4) a2 | a2 g4( a4) | a4( g4) a2 |
  e'8.\mp g'16 g'4 e'8. d'16 c'4 | d'8. e'16 g'8. e'16 d'2 |
  % 17–20
  e8.\mp\crescT g16 g4 c'8. d'16 e'4 |
  d'8.\f\dimT c'16 d'8( a8) c'2 | c'2\pp g2 | c'1 |
  % 21–25
  g4 \tuplet 3/2 { c'8( e' g') } e'2 | e'2( fis'2) | e'1\crescT |
  f'2\fz f'2\crescT | g'1\ff~ |
  % 26–31
  g'2 g2~\pp | g1 | e1 | g1 | e2~ e8 e4 e8~ | e2~ e8 e4 e8~ |
  % 32–35
  e1~\crescT | e1 | e2\mp\dimT | a4 aes2. |
  % 36–41
  e'8.\mp g'16 g'4 e'8. d'16 c'4 | d'8. e'16 g'8. e'16 d'8 g4. |
  e8.\crescT g16 g4 c'8. d'16 e'4\f |
  d'8.\dimT c'16 d'8( a8) c'2 | c'2(\mp\dimT g2) | c'1~\pp |
  % 42–45
  c'2( g2) | c'2( g2) | g1~ | g4 r4 r2 |
  % 46–53  (c-Moll)
  c'2\pp aes2 | c'2 aes2 | g2\crescT f4 bes4 | ees'2\mp\dimT ees'2 |
  c'2\pp aes2 | c'2 aes2 | c'4\crescT bes4 aes2 |
  \tuplet 3/2 { c8\mp\dimT g c' } \tuplet 3/2 { ees'8 g' c'' } c''2 |
  % 54–58
  g2\pp aes4( g4) | aes1(\crescT | aes4)\mp g2~ g8 aes8 |
  aes4\dimT f4 aes4 g4 | g16\pp ees8.~ ees2. |
  % 59–63
  c'1\p\crescT | bes1\mf | des'4.\dimT bes8 ees'4( g4) | aes2. g4 | g1\pp |
  % 64–69
  c'2 aes2 | c'2\crescT aes2 | g2\f f4 bes4 | ees'2\dimT c'2 |
  c'2\p ees'2 | c'2\crescT ees'2\f |
  % 70–77
  des'2\crescT f'2 | g'2\ff\dimT g'2 | g'8\mf r8 r4 r2 | aes'2\p f'2 |
  bes2 a2 | aes2.(\dimT c'4) | b1~\pp | b1 |
  % 78–84
  ees2\pp aes4(\crescT g4) | aes1\mp\dimT | aes4 g2~ g8 aes8 |
  aes4 f4 aes4 g4 | g2~\pp g8 r8 r4 | g2(\crescT c'2) | d'2(\mf bes2) |
  % 85–89
  aes4.(\dimT bes8) c'4( g4) | aes2.\pp g4 | g2 aes2 | g2 aes2 | g1\fermata |
  % 90–98  (C-Dur)
  g1\pp | g1 | g2 gis2 | a4 b4 c'2\pp |
  c'8 c'4 c'4 c'4 c'8~ | c'8 c'4 c'4 c'4 c'8~ |
  c'8 c'4 c'4 c'8 r4\fermata | c'8 c'4 c'8 r4\fermata c'8 c'8~ |
  c'8 c'4 c'4 c'8 r4\fermata |
  % 99–105
  c'8. e'16 e'4 c'8. g16 e4 | g8. c'16 d'8. c'16 b4 a8( aes8) |
  g2\crescT e8. f16 g4\f | aes2(\dimT g2\p) | c'2( g2) | a4. d8 e2~ |
  e1~\dimT |
  % 106–110
  e8\pp r8 r4 r2 | R1 | R1 | e'2\pp fis'2 | e'2 e'2 |
  % 111–116
  a2.\crescT b4 | c'4\f\dimT g8 c'8 e'8 g'8 c'8 e'8 |
  g'1\p\dimT | g'1~\pp | g'4 r4 g4 r4 | g2~ g8 r8 r4 |
}

violaIV = {
  \clef alto
  % 1–6
  ees2\pp des2 | ees2 c2 | aes2\crescT f2 | c2.\f\fermata\dimT r4 |
  c'4.\pp c'8 c'2~ | c'8 g8 c2. |
  % 7–11
  c1 | c1 | c2( e2) | f4( g4) c2 | f1~\pp |
  % 12–16
  f1 | f1~ | f1 | c1~ | c1 |
  % 17–20
  c'4\pp b4 a4 g4~ | g2 c2 | f2( c2) | f1 |
  % 21–25
  \tuplet 3/2 { c8 c( g) } c'2. | c'2( bes2) | c'2\crescT a2 |
  f'2\fz d'2\crescT | c'1\ff~ |
  % 26–31
  c'2 c2~\pp | c1~ | c1 | c1~ | c1 | c1~ |
  % 32–35
  c1~\crescT | c1~ | c2\mp\dimT | c1 |
  % 36–41
  c1~\pp | c1 | c'4(\crescT b4) a4( g4)\f | f2(\dimT c2) |
  f2(\mp\dimT c2) | f1(\pp |
  % 42–45
  c'1) | c1~ | c1~ | c4 r4 r2 |
  % 46–53  (c-Moll)
  R1 | R1 | R1 | r2 c'2\pp | R1 | R1 | g'2(\pp\crescT c''2) |
  c''2(\mp\dimT \tuplet 3/2 { c''8) g' ees' } \tuplet 3/2 { c'8 g c } |
  % 54–58
  r8\pp^\markup { \italic "pizz." } ees8 g8 c8 f8 aes8 g8 c8 |
  f8\crescT aes8 des'8 ees'8 f'8 des'8 c'8 b8 |
  c'8\mp d'8 ees'8 a8 b8 g8 c'8 aes8 |
  g8\dimT aes8 bes8 g8 ees8 g8 aes8 aes8 |
  c8\pp ees8 g8 c'8 bes8 aes8 g8 ees8 |
  % 59–63
  c8\p g8 ees8 c'8 aes8\crescT c'8 ees'8 c'8 |
  bes8 f'8 d'8 bes8 ees'8 bes8 g8 ees8\mp |
  des'8\dimT aes8 f8 des'8 aes8 bes8 c'8 ees8 |
  f8 g8 aes8 f8 d8 f8 g8 g8 |
  c8\pp c'8 bes8 aes8 g8 ees8 c8 g8 |
  % 64–69
  c8^\markup { \italic "arco" } r8 g4 f2 | g2\crescT f2 | d4\f ees2 d4 |
  ees4\dimT g2. | g2\p fis2 | g2\crescT fis2\f |
  % 70–77
  R1 | R1 | R1 | b2\p aes2 | R1 | R1 | R1 | g1(\pp |
  % 78–84
  c'8) g8 ees8 c8 f8 aes8 g8 c8 |
  f8\mp\dimT aes8 des'8 ees'8 f'8 des'8 c'8 b8 |
  c'8 d'8 ees'8 a8 b8 g8 c'8 aes8 |
  f8 g8 aes8 f8 d8 f8 g8 b8 |
  c'4\pp bes8 aes8 g8 f8 ees8 d8 |
  c8\crescT g8 ees8 c8 aes8 f8 c8 c'8 |
  c'8\mf g8 ees8 c8 f8 c'8 aes8 f8 |
  % 85–89
  des'8\dimT aes8 f8 bes8 aes8 bes8 c'8 c8 |
  f8\pp g8 aes8 f8 d8 f8 g8 b8 |
  c2 ees2 | c2 ees2 | c1\fermata |
  % 90–98  (C-Dur)
  c1\pp | c1 | c1 | c4 g4 g2\pp |
  c1~ | c1~ | c2. r4\fermata | c2 r4\fermata c4~ | c2. r4\fermata |
  % 99–105
  c1~ | c1 | c'4(\crescT b4) a4 g4\f | f2(\dimT c2\p) | f2( c2) |
  f2( c2~ | c1~)\dimT |
  % 106–110
  c8\pp r8 r4 r2 | R1 | R1 | c'2\pp bes2 | c'2 a2 |
  % 111–116
  f2\crescT d2 | c1\f\dimT | c'1\p | c'1~\pp | c'4 r4 c4 r4 | c2~ c8 r8 r4 |
}

\score {
  \new StaffGroup <<
    \new Staff \with {
      instrumentName = "Viola I"
      shortInstrumentName = "Vla. I"
      midiInstrument = "viola"
    } << \global \violaI >>
    \new Staff \with {
      instrumentName = "Viola II"
      shortInstrumentName = "Vla. II"
      midiInstrument = "viola"
    } << \global \violaII >>
    \new Staff \with {
      instrumentName = "Viola III"
      shortInstrumentName = "Vla. III"
      midiInstrument = "viola"
    } << \global \violaIII >>
    \new Staff \with {
      instrumentName = "Viola IV"
      shortInstrumentName = "Vla. IV"
      midiInstrument = "viola"
    } << \global \violaIV >>
  >>
  \layout { }
  \midi { }
}
