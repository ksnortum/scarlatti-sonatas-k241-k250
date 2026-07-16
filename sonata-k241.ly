%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.241"
  source = "https://s9.imslp.org/files/imglnks/usimg/6/64/IMSLP376368-PMLP404110-Sibley1802.22722_-_No._18_-_Sonata_in_G_major,_K._241.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . -0.5)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 2.5) (0.2 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2) (2 . -0.5) (0 . -1) (0 . 2.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.5) (0.3 . -1) (0 . -1) (0 . 2.5))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . -1) (0 . -1) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 3) (0.3 . -1) (0 . -1) (0 . 3))
                      ) \etc
slurShapeL = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc

noSpan = \override DynamicTextSpanner.style = #'none

%
% Music
%

global = {
  \time 6/8
  \key g \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''8->( d b  d g b) |
    g8->( d b  d g b) |
    g4.->~ g4 d8-. |
    g4.->~ g4 d8-. |
    g8-. r d( e4-> c'8 |
    d,4 b'8 c,4 a'8 |
    b,8-.) r d( e4-> c'8 |
    d,4 b'8 c,4 a'8 |
    
    \barNumberCheck 9
    b,8-.) r b'(  c c, a' |
    b8 b, g'  a a, fs' |
    g8-.) b,( cs  d a e' |
    fs8 a, gs'  a a, b' |
    c8-.) c,( ds  e b fs' |
    g8 b, as'  b b, cs') |
    d8->( d, cs')  b->( b, a') |
    g8->( g, fs')  \stemDown e->( e, d' |
    
    \barNumberCheck 17
    cs8-.) r a'( d,4-> b'8 |
    cs,8-.) r a'-\slurShapeA ( d,4-> b'8 |
    cs,8-.) r a'( b,4) g'8( |
    \stemNeutral a,4) fs'8( g,4) e'8( |
    fs8-.) a,( gs'  a a, b' |
    c8-.) c,( ds  e b fs' |
    g8 b, as'  b b, cs') |
    d8->( d, cs')  b->( b, a' |
    
    \barNumberCheck 25
    g8 fs e) \acciaccatura { e } d( cs b) |
    \appoggiatura { b8-> } as4. r8 e'( cs |
    \appoggiatura { b8-> } as4.) r8 g'( e |
    \appoggiatura { b8-> } as4.) r8 cs'-\slurShapeD ( e, |
    as,8-. cs' e,  b-. cs' e, |
    as,8) r cs'( d b fs |
    g8 fs e) \acciaccatura { e } d( cs b) |
    \appoggiatura { b8-> } as4. r8 e'( cs |
    
    \barNumberCheck 33
    \appoggiatura { b8-> } as4.) r8 g'( e |
    \appoggiatura { b8-> } as4.) r8 cs'-\slurShapeE ( e, |
    as,8-. cs' e,  b-. cs' e, |
    as,8-.) r \osp #'(-0.5 . 0) cs'( d b fs |
    g8 fs e  d e cs |
    b8-.) r \osp #'(-0.5 . 0) fs'( g4 e8 |
    fs4 d8 e4 cs8 |
    d8-.) r fs-\slurShapeF ( g4 e8 |
    
    \barNumberCheck 41
    fs4 d8 e4 cs8 |
    d8 e fs) \acciaccatura { d } cs( b as) |
    d8( e fs) \acciaccatura { d } cs( b as) |
    d8( e fs) \acciaccatura { d } cs( b as) |
    \appoggiatura { as8-> } b4. r4 r8 |
  }
  \repeat volta 2 {
    R2. |
    r8 r b'( c c, a' |
    b8 b, g'  a g fs |
    
    \barNumberCheck 49
    g8-\insideSlur -> fs e) r4 r8 |
    r8 r e( f f, d' |
    \stemDown e8 e, c'  d c b |
    c4.~ c8) d( b |
    \stemNeutral \appoggiatura { a8-> } gs4.) r8 d'( b |
    \appoggiatura { a8-> } gs4.) r8 f'( d |
    \appoggiatura { a8-> } gs4.) r8 b'-\slurShapeH ( d, |
    gs,8-. b' d,  a-. b' d, |
    
    \barNumberCheck 57
    gs,8-.) r b'(  c a e |
    f8 e d  c a' gs |
    a4.) \afterGrace 15/16 b4.-\slurShapeI (\startTrillSpan
      { a16\stopTrillSpan b } |
    c4.) \afterGrace 15/16 fs,!(\startTrillSpan { e16\stopTrillSpan fs } |
    g4.) \afterGrace 15/16 cs,-\slurShapeJ (\startTrillSpan
      { b16\stopTrillSpan cs } |
    d8) a( b  c! d e |
    \appoggiatura { g,8-> } fs4.) r8 c'( a |
    \appoggiatura { g8-> } fs4.) r8 ef'( c |
    
    \barNumberCheck 65
    \appoggiatura { g8-> } fs4.) r8 a'-\slurShapeK ( c, |
    fs,8-. a' c,  g-. a' c, |
    fs,8-.) r c''( bf g d |
    ef8 d c) \acciaccatura { c } bf-\slurShapeL ( a g) |
    \appoggiatura { g8-> } fs4. r8 c'( a |
    \appoggiatura { g8-> } fs4.) r8 ef'( c |
    \appoggiatura { g8-> } fs4.) r8 a'( c, |
    fs,8-. a' c,  g-. a' c, |
    
    \barNumberCheck 73
    fs,8-.) r c''(  b! g d |
    e8 d c  b c a |
    g8-.) r d'-\slurShapeM (  e4-> c'8 |
    d,4-> b'8 c,4-> a'8 |
    b,8-.) r d(  e4-> c'8 |
    d,4-> b'8 c,4-> a'8 |
    b,8-.) r <d b'>-.  <c a'>-. <b g'>-. <a fs'>-. |
    <b g'>4-> <d b'>8-.  <c a'>-. <b g'>-. <a fs'>-. |
    
    \barNumberCheck 81
    \addStaccato { <b g'>8 <c a'> <d b'>  <c a'> <b g'> <a fs'> | }
    \grace { fs'^>( } <b, g')>4. r4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R2.*2 |
    \clef treble g'8->( d b  d g b) |
    g8->( d b  d g b) |
    \osp #'(0.5 . 0.5) g8( a b  c c, a' |
    b8 b, g'  a a, fs') |
    \osp #'(0.5 . 0.5) g8( a b  c c, a' |
    b8 b, g'  a a, fs') |
    
    \barNumberCheck 9
    g8( d g,) \clef bass \osp #'(-1 . -0.5) a4( fs8 |
    g4 b8 c4 d8 |
    g,8-.) r g'( fs4 e8 |
    d8-.) r d( c!4 b8 |
    a8-.) r a'( g4 fs8 |
    e8-.) r e( d4 cs8) |
    b4( a8 g4 fs8 |
    e4 d8 cs4 b8) |
    
    \barNumberCheck 17
    a8( e' a \stemDown gs,-> gs' e) |
    a,8( e' a  gs,-> gs' e) |
    a,8-\slurShapeB ( a' cs,  a-> g'! b, |
    a8-> fs' d  a-> g' cs, |
    \stemNeutral d,8-.) r d''( c!4 b8 |
    a8-.) r a'( g4 fs8 |
    e8-.) r e( d4 cs8) |
    b4->-\slurShapeC ( a8 g4-> fs8 |
    
    \barNumberCheck 25
    e4 fs8 g4-> e'8) |
    \mergeDifferentlyDottedOn
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    << { fs,4. g } \\ { fs8(-> cs' e) g,->( b e) } >> |
    fs,8->( gs as  b-.) r d,( |
    e4 fs8 g4-> e'8) |
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    
    \barNumberCheck 33
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    << { fs,4. g } \\ { fs8( cs' e) g,->( b e) } >> |
    << { fs,4. g } \\ { fs8(-> cs' e) g,->( b e) } >> |
    fs,8->( gs as  b-.) r \osp #'(0 . 2.5) d,( |
    e4 g8 fs4 fs,8) |
    b'8( cs d  e e, cs' |
    d8 d, b'  cs cs, as') |
    b8( cs d  e e, cs' |
    
    \barNumberCheck 41
    d8 d, b'  cs cs, as'
    b8) r d,-. \osp #'(-0.5 . 0) e4->( fs8 |
    b4-.) d,8-. \osp #'(-0.5 . 0) e4->( fs8 |
    b4-.) <d,, d'>8-. <e e'>4-> <fs fs'>8-. |
    <b, b'>4.-> r4 r8 |
  }
  \repeat volta 2 {
    <b' b'>4-> \clef treble b''8_( c c, a' |
    b8 b, g' a4 fs8 |
    g4 e8 fs e ds |
    
    \barNumberCheck 49
    e8-.) r \clef bass e-\slurShapeG ( f f, d' |
    e8 e, c' d4 b8 |
    c4 a8 b a gs |
    a8 b c <f, d'>4.->) |
    << { e4. f } \\ { e8( b' d)  f,->( a d) } >> |
    << { \noSpan e,4.^\cresc f\! } \\ { e8( b' d)  f,->( a d) } >> |
    << { e,4. f } \\ { e8( b' d)  f,->( a d) } >> |
    << { e,4. f } \\ { e8(-> b' d)  f,->( a d) } >> |
    
    \barNumberCheck 57
    e,8->( fs gs  a-.) r \osp #'(3 . 2.5) c,( |
    d4 f8 e4 e,8) |
    a8( e' a) \stemDown g,!->( d' g!) |
    c,8( g' c)  d,->( a' d) |
    g,,8( d' g)  a,->( e' a) |
    d,4.->( e8 d c) |
    << { d4. ef } \\ { d8( a' c) ef,->( g c) } >> |
    << { \noSpan d,4.^\cresc ef\! } \\ { d8( a' c) ef,->( g c) } >> |
    
    \barNumberCheck 65
    << { d,4. ef } \\ { d8( a' c) ef,->( g c) } >> |
    << { d,4. ef } \\ { d8(-> a' c) ef,->( g c) } >> |
    d,8->( e! fs  g-.) r \stemNeutral \osp #'(0.5 . 0) bf,( |
    c4 d8 ef4-> c'8) |
    << { d,4.^\f ef } \\ { d8( a' c) ef,->( g c) } >> |
    << { \noSpan d,4.^\cresc ef\! } \\ { d8( a' c) ef,->( g c) } >> |
    << { d,4. ef } \\ { d8( a' c) ef,->( g c) } >> |
    << { d,4. ef } \\ { d8(-> a' c) ef,->( g c) } >> |
    
    \barNumberCheck 73
    d,8( e! fs  g4) b,8( |
    c4 e8 d4 d,8) |
    g'8(^\sempreF a b  c c, a' |
    b8 b, g'  a a, fs') |
    g8( a b  c c, a' |
    b8 b, g'  a a, fs') |
    g8-. d-. g,-.  c4->( d8) |
    g8-. d-. g,-.  c4->( d8) |
    g8-. d-. g,-.  c4-> <d, d'>8-. |
    <g, g'>4.-> r4 r8 |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\f |
    s2.*4 |
    s2.-\tweak Y-offset #0 \p |
    s4.\< s\f |
    s2.\p |
    
    \barNumberCheck 9
    s4.\< s\f |
    s2.-\tweak Y-offset #0.5 \p |
    s2.-\tweak Y-offset #1 \< |
    s4. s4 s8\! |
    s8\f s4\p\< s4. |
    s4. s4 s8\! |
    s2.\f |
    s2. |
    
    \barNumberCheck 17
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\f } |
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\f } |
    s4. s\mf |
    s4. s4 s8\< |
    s8 s4\p\< s4. |
    s8 s4\mf-\tweak Y-offset #1 \< s4. |
    s4. s4 s8\! |
    s2.\f |
    
    \barNumberCheck 25
    s2. |
    \grace { s8\> } s4.\! s8 s4\p |
    \grace { s8\> } s16\! s16\cresc s4 s4. |
    \grace { s8\> } s4.\! s |
    s2. |
    s4\f s8\< s4.\! |
    s4. s4\> s8\! |
    \grace { s8\f\> } s4.\! s8 s4\p |
    
    \barNumberCheck 33
    \grace { s8\> } s16\! s16\cresc s4 s4. |
    \grace { s8\> } s4.\! s |
    s2. |
    s4\f s8\< s4.\! |
    s2. |
    s4 s8\< s4.\! |
    s2.\p |
    s4.\< s\f |
    
    \barNumberCheck 41
    s2.-\tweak Y-offset #1 \p |
    s2.-\tweak Y-offset #0.5 \cresc |
    s2.*2 |
    s2.\f |
  }
  \repeat volta 2 {
    s4\f s8\p s4. |
    s4 s8\< s\f s4\p |
    s2. |
    
    \barNumberCheck 49
    s4 s8-\tweak Y-offset #1.5 \< s-\tweak Y-offset #1 \f 
      s4-\tweak Y-offset #1 \p |
    s4 s8\< s\f s4\p |
    s2. |
    s4.\< s\mf |
    \grace { s8\> } s4.\! s8 s4\p |
    \grace { s8\> } s4.\! s |
    \grace { s8\> } s4.\! s |
    s2. |
    
    \barNumberCheck 57
    s4\f s8\< s4.\! |
    s2. |
    s4. \tag layout { s-\tweak Y-offset #0 \sf } \tag midi { s8\ff s4\f } |
    s4. \tag layout { s-\tweak Y-offset #0 \sf } \tag midi { s8\ff s4\f } |
    s4. \tag layout { s\sf } \tag midi { s8\ff s4\f } |
    s2. |
    \grace { s8\> } s4.\! s8 s4\p |
    \grace { s8\> } s4.\! s |
    
    \barNumberCheck 65
    \grace { s8\> } s4.\! s |
    s2. |
    s4\f s8\< s4.\! |
    s4. s4\> s8\! |
    \grace { s8\> } s4.\! s8 s4\p |
    \grace { s8\> } s4.\! s |
    \grace { s8\> } s4.\! s |
    s2. |
    
    \barNumberCheck 73
    s2.-\tweak Y-offset #-3 \f |
    s2. |
    s4 s8\< s4.\! |
    s2. |
    s4 s8-\tweak Y-offset #1.5 \< s4.\! |
    s2. |
    s2.-\tweak Y-offset #1.5 \cresc |
    s2. |
    
    \barNumberCheck 81
    s4.^\rallSpan s4 s8\stopRall
    s2.\f |
  }
}

tempi = {
  \set Score.tempoHideNote = ##t
  \repeat volta 2 {
    \tempo "Presto" 4. = 132
    s2.*40 |
    
    \barNumberCheck 41
    s2.*3 |
    \tempo 4. = 116 s4. \tempo 4. = 104 s |
    \tempo 4. = 92 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 132
    s2.*3 |
    
    \barNumberCheck 49
    s2.*32 |
    
    \barNumberCheck 81
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 116 s4. \tempo 4. = 104 s |
          \tempo 4. = 92 s2. |
        }
        {
          \tempo 4. = 112 s4. \tempo 4. = 96 s |
          \tempo 4. = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  \grace { s8 } s2.*6 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
