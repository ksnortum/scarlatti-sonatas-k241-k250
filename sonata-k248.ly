%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B♭ major"
  opus   = "K.248"
  source = "https://ks15.imslp.org/files/imglnks/usimg/a/ad/IMSLP914619-PMLP506321-E4613_26-30-Scarlatti_-_Keyboard_Sonatas,_Supp_30-45.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . -1) (0 . 10) (0.5 . 5)) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (0 . 10) (0.5 . 5)) \etc
slurShapeC = \shape #'((0 . 0) (0 . -0.5) (0 . 9) (0.5 . 5)) \etc
slurShapeD = \shape #'((0 . -0.5) (0 . 0) (-0.5 . 0) (-0.5 . 0)) \etc
slurShapeE = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0.2) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . -1.5) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . -0.5) (0 . 1) (0 . 1) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc

%
% Music
%

global = {
  \time 2/2
  \key bf \major
  \beamEighths.22
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \osp #'(0 . 2.5) bf''8( f d bf  f4-.) ef'( |
    d2) r4 a'( |
    bf8) f4( fs8  g) ef4( e8 |
    f!8) f4( fs8  g) ef4( e8 |
    f!8) d( c bf  ef! c bf a |
    f'8 d c bf  ef c bf a |
    bf8)-\slurShapeA _( d bf f  d r r4 |
    << 
      { \staffDown \hideNoteHead bf,8)\noBeam } 
      \new Voice { r8 } 
    >> 
    \staffUp \osp #'(0 . 1) gf'''( f ef  df c bf a |
    
    \barNumberCheck 9
    gf2. f4~ |
    f4) a(  bf8 c df ef |
    f8)-\slurShapeB _( c a! f  c r r4 |
    << 
      { \staffDown \hideNoteHead f,,8)\noBeam } 
      \new Voice { r8 } 
    >> 
    \staffUp gf'''( f ef  df c bf a |
    gf2. f4~ |
    f4) a(  bf8 c df ef |
    f8)-\slurShapeC _( c a! f  c r r4 |
    
    << 
      { \staffDown \hideNoteHead f,,8)\noBeam } 
      \new Voice { r8 } 
    >> 
    
    \staffUp b''-\slurShapeD ( c4~  c8 bf a4~ |
    
    \barNumberCheck 17
    a8 g f e  f g a bf |
    a8)( b c4~  c8 bf a4~ |
    a8 g f e  f g a bf |
    a8) e'-\slurShapeE ( f4~  f8 ef d4~ |
    d8 c bf4~  bf8 d c bf |
    a8) e'( f4~  f8 ef d4~ |
    d8 c bf a  bf d c bf |
    a8 c bf a  g f e d |
    
    \barNumberCheck 25
    c8)( d16 e  f g a b  c d e f  g a bf! c |
    a1~ |
    a8) c-\slurShapeH ( e, f  g a bf c |
    a1~ |
    a8) c( e, f  g a bf c |
    a8 d c bf  a g f e) |
    \appoggiatura { e8 } d4( c8 bf  a g f e) |
    <af f'>4( ef' df c |
    
    \barNumberCheck 33
    bf4-.) af2( g4 |
    af2) r4 <af f'>-- |
    \appoggiatura { q8 } <g e'!>2. <bf g'>4-- |
    <af f'>4( ef' df c |
    bf4-.) af2( g4 |
    af2) r4 <af f'>-- |
    \appoggiatura { q8 } <g e'!>2. <bf g'>4-- |
    <af f'>8( ef' df c  bf af bf c |
    
    \barNumberCheck 41
    df8 c bf af  g f e d! |
    c8)-\slurShapeJ ( d16 e  f g a b  c d e f  g a bf! c |
    a1~ |
    a8) c( e, f  g a bf c |
    a1~ |
    a8) c( e, f  g a bf c |
    a8 d c bf  a g f e) |
    \appoggiatura { e8 } \osp #'(-0.5 . 0) d4( c8 bf  a g f e) |
    
    \barNumberCheck 49
    r4 <d' bf' d> r <e bf' d> |
    r4 <f bf d> r <g bf d> |
    r8 <a c>( <g bf> <f a>  <g bf>4 <f a>8 <e g>) |
    r4 <d bf' d> r <e bf' d> |
    r4 <f bf d> r <g bf d> |
    r8 <a c>( <g bf> <f a>  <g bf>4 <f a>8 <e g>) |
    \appoggiatura { g8 } f4( e8 d  c bf a g |
    a8 bf c f, \appoggiatura { a8 } g4 f8 e) |
    
    \barNumberCheck 57
    \appoggiatura { e4 } f2 r |
  }
  \repeat volta 2 {
    r8 c'( af bf  c af g f) |
    r8 df'( bf c  df bf af g) |
    r8 c( af bf  c af g f) |
    r8 f'( e f  g df c bf) |
    r8 c( af bf  c af g f) |
    r8 f'( df ef  f df c bf) |
    r8 af'( c bf  af g) g( af) |
    
    \barNumberCheck 65
    r8 f( df ef  f df c bf) |
    r8 af'( c bf  af g) g( af) |
    r8 af-\slurShapeL ( g f  ef df c bf |
    c8) af'( g f  ef df c bf |
    c8) d!( ef4~  ef8 df c4~ |
    c8 bf af g  af bf c df |
    c8) d!-\slurShapeM ( ef4~  ef8 df c4~ |
    c8 bf af g  af bf c df |
    
    \barNumberCheck 73
    c8 ef) \addStaccato { ef ef  ef ef ef ef } |
    g8( ef) \addStaccato { ef ef  ef ef ef ef } |
    c8( ef) \addStaccato { ef ef  ef ef ef ef } |
    g8( ef) \addStaccato { ef ef  ef ef ef ef } |
    c8( ef) ef-. ef-.  g( ef) ef-. ef-. |
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    
    \barNumberCheck 81
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    \*8 ef8 |
    ef8 ef ef ef  ef4.\(\trill d16 ef |
    
    \barNumberCheck 89
    \grace { d8( } \afterGrace 15/16 d2)\trill { c16 d } \grace { ef8*1/4( }
      \afterGrace 15/16 ef2)\trill { d16 ef } |
    \grace { f8*1/4( } \afterGrace 15/16 f2)\trill { ef16 f }
      \grace { g8*1/4( } \afterGrace 15/16 g2)\trill { f16 g } |
    \grace { a8*1/4( } \afterGrace 15/16 a2)\trill { g16 a } bf8 a g f |
    g8 f ef d  c bf a g |
    f8 g a bf  c d ef f |
    d2\) <bf' d> |
    r8 c,( a bf  c d ef f |
    d2) <bf' d> |
    
    \barNumberCheck 97
    r8 c,( a bf  c d ef f |
    d8 g f ef  d c bf a) |
    <df bf'>4( af' gf f |
    ef4-.) df2( c4 |
    df2) r4 <df bf'>-- |
    \appoggiatura { q8 } <c a'!>2. <ef c'>4-- |
    <df bf'>4( af' gf f |
    ef4-.) df2( c4 |
    
    \barNumberCheck 105
    df2) r4 <df bf'>-- |
    \appoggiatura { q8 } <c a'!>2. <ef c'>4-- |
    <df bf'>8-\slurShapeN ( af' gf f  ef df ef f |
    gf8 f ef df  c bf a! g! |
    f8 g a bf c d ef f |
    d!2) <bf' d> |
    r8 c,( a bf  c d ef f |
    d2) <bf' d> |
    
    \barNumberCheck 113
    r8 c,( a bf  c d ef f |
    d8 g f ef  d c bf a) |
    r4 <g ef' g> r <a ef' g> |
    r4 <bf ef g> r <c ef g> |
    r8 <d f>( <c ef> <bf d>  \appoggiatura { f' } <c ef>4 <bf d>8 <a c>) |
    r4 <g ef' g> r <a ef' g> |
    r4 <bf ef g> r <c ef g> |
    r8 <d f>( <c ef> <bf d>  \appoggiatura { f' } <c ef>4 <bf d>8 <a c>) |
    
    \barNumberCheck 121
    r4 \grace { bf'16( } bf8.)(\trill a32 bf  c8 g f ef |
    d8 ef f bf, \appoggiatura { d } c4 bf8 a) |
    a8( bf a g  f ef d c |
    d8 ef f bf, \appoggiatura { d } c4 bf8 a |
    bf4) r r2 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R1 |
    \clef treble bf'8( f d bf  f4-.) ef'_( |
    d4 bf' ef, c' |
    d,4 bf' ef, c' |
    d,4) d( ef f |
    d4) \clef bass d,( ef f |
    bf,2) r8 bf' f d |
    bf8 r r4 r2 |
    
    \barNumberCheck 9
    r8 f''( ef df  c bf a gf |
    f8 ef df c bf af gf4) |
    f4 r r8 a' f c |
    f,8 r r4 r2 |
    r8 f''( ef df  c bf a gf |
    f8 ef df c bf af gf4) |
    f4 r r8 a' f c |
    f,4 r8 d''(  e4. b8 |
    
    \barNumberCheck 17
    c4. bf!8  a g f e |
    f4) r8 d'(  e4. b8 |
    c4. bf!8  a g f e |
    f4.)-\slurShapeF ( g8  a4. g8 |
    bf4. c8  d4. e8 |
    <f,( f'>4.) g8 a4. f8 |
    bf4. c8 d4. e8 |
    f2) bf,-\slurShapeG ( |
    
    \barNumberCheck 25
    c,2) r |
    r8 \clef treble c''( a c  f, a c, f) |
    \clef bass c,,1 |
    r8 \clef treble c'''( a c  f, a c, f) |
    \clef bass c,,1( |
    f2) r4 a'( |
    \addStaccato { bf) bf, c' c, | }
    f4 f f f |
    
    \barNumberCheck 33
    <f bf c e>4 q q q |
    <f f'>4( <f ef'> <f df'> <f c'> |
    <f bf>4) <f df'>( <f c'> <f bf> |
    <f af>4) f f f |
    <f bf c e>4 q q q |
    <f f'>4( <f ef'> <f df'> <f c'> |
    <f bf>4) <f df'>-\slurShapeI ( <f c'> <f bf> |
    << 
      { \voiceThree af4) s } 
      \new Voice { \voiceTwo f2 } 
    >>
    \oneVoice f2( |
    
    \barNumberCheck 41
    bf2 bf, |
    c2) r |
    r8 \clef treble c''( a c  f, a c, f) |
    \clef bass c,,1 |
    r8 \clef treble c'''( a c  f, a c, f) |
    \clef bass c,,1( |
    f2) r4 a'( |
    \addStaccato { bf) bf, c' c, | } 
    
    \barNumberCheck 49
    f8( bf d bf  e, bf' c bf |
    f8 bf d bf  e, bf' c bf |
    f4) bf( c-.) c,-. |
    f8-\slurShapeK ( bf d bf  e, bf' c bf |
    f8 bf d bf  e, bf' c bf |
    f4) bf( c-.) c,-. |
    f,4-- f'( e c |
    f4) bf,( c-.) c,-. |
    
    \barNumberCheck 57
    <f f'>2 r |
  }
  \repeat volta 2 {
    <f' af c>4 q q q |
    <g bf c>4 q q q |
    <f af c>4 q q q |
    <f bf c e>4 q q q |
    <f af c>4 q q q |
    <df f af>4 q q q |
    <c ef af>4 q q q |
    
    \barNumberCheck 65
    <df f af>4 q q q |
    <c ef af>4 q q q |
    <df af'>4 q <ef af>( <ef g> |
    <c af'>4) <df af'> <ef af>( <ef g> |
    af4) r8 f'( g4. d!8 |
    ef4. df8  c bf af g |
    af4) r8 f'( g4. d!8 |
    ef4. df8  c bf af g |
    
    \barNumberCheck 73
    <af c ef>4) q q q |
    <g bf ef>4 q q q |
    <af c ef>4 q q q |
    <g bf ef>4 q q q |
    <af c ef>4 q <g bf ef> q |
    <af c ef>4 q q q |
    <gf bf ef>4 q q q |
    <f a! ef'>4 q <gf bf ef> q |
    
    \barNumberCheck 81
    <f a ef'>4 q q <f b ef> |
    <fs c' ef>4 q q q |
    <g c ef>4 q <g df' ef> q |
    <af c ef>4 q <g df' ef> q |
    <af c ef>4 q q q |
    <a! ef' gf>4 q q q |
    <bf ef f>4 q <a ef' gf> q |
    <bf ef f>4 q <a ef' gf> q |
    
    \barNumberCheck 89
    <bf d f>4 q <g bf ef> q |
    <d f bf>4 q <ef g bf> q |
    <f c'>4 q <d bf'> q |
    <ef bf'>2 q |
    \osp #'(0 . 2.5) f2( f,) |
    r8 \clef treble bf'( d f  bf f d bf) |
    \clef bass f,1 |
    r8 \clef treble bf'( d f  bf f d bf) |
    
    \barNumberCheck 97
    \clef bass f,1 |
    bf'4( ef, f-.) f,-. |
    \clef treble bf'4 bf bf bf |
    <bf ef f a!>4 q q q |
    <bf bf'>4( <bf af'> <bf gf'> <bf f'> |
    <bf ef>4) <bf gf'>( <bf f'> <bf ef> |
    <bf df>4) bf bf bf |
    <bf ef f a!>4 q q q |
    
    \barNumberCheck 105
    <bf bf'>4( <bf af'> <bf gf'> <bf f'> |
    <bf ef>4) <bf gf'>( <bf f'> <bf ef> |
    bf2) \clef bass bf, |
    ef'2( ef, |
    f2) r |
    r8 \clef treble bf( d f  bf f d bf) |
    \clef bass f,1 |
    r8 \clef treble bf'( d f  bf f d bf) |
    
    \barNumberCheck 113
    \clef bass f,1 |
    bf'4( ef, f-.) f,-. |
    \osp #'(-1 . 1) bf8( ef g ef \stemDown a, ef' f ef |
    bf8 ef g ef  a, ef' f ef |
    \stemNeutral bf4) ef( f-.) f,-. |
    bf8-\slurShapeO ( ef g ef \stemDown a, ef' f ef |
    bf8 ef g ef  a, ef' f ef |
    \stemNeutral bf4) \osp #'(-1 . 0) ef( f-.) f,-. |
    
    \barNumberCheck 121
    bf4-. bf'( c a |
    bf4) \osp #'(-1 . 0) ef,( f-.) f,-. |
    \osp #'(0.5 . 0.5) bf2( a4 f |
    bf4) ef,( f-.) f'-. |
    <bf,, bf'>4 r r2 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\f |
    s1 |
    s8 s4.\p s2\cresc |
    s1*3 |
    s1-\tweak Y-offset #-1.5 \f |
    s1 |
    
    \barNumberCheck 9
    s8 s2..-\tweak Y-offset #0.5 \p |
    s2..\< s8\! |
    s1-\tweak Y-offset #-1 \f |
    s8 s2..\p |
    s1 |
    s2 s\< |
    s2-\tweak Y-offset #-2 \f-\tweak Y-offset #-1.5 \> s8\! s4.\> |
    s8 s2..\p
    
    \barNumberCheck 17
    s1*3 |
    s8 s2..\mf |
    s1*3 |
    s2 s4.\< s8\! |
    
    \barNumberCheck 25
    s1\f |
    s1*6 |
    s1\mf |
    
    \barNumberCheck 33
    s1 |
    s2.\> s4\p |
    \grace { s8\> } s2.-\tag midi \pp \! s4\mf |
    s1*2 |
    s2. s4\p |
    \grace { s8\> } s2.-\tag midi \pp \! s4\mf |
    s1 |
    
    \barNumberCheck 41
    s1 |
    s1\f |
    s1*6 |
    
    \barNumberCheck 49
    s1\mf |
    s1*2 |
    s2\p s8 s4.\cresc |
    s1*2 |
    s1\f |
    s1 |
    
    \barNumberCheck 57
    s1 |
  }
  \repeat volta 2 {
    s4.\p\< s8\! s4.\> s8\! |
    s8 s2..\mf |
    s4.\p\< s8\! s4.\> s8\! |
    s8 s2..\mf |
    s4.\p\< s8\! s4.\> s8\! |
    \override DynamicLineSpanner.Y-offset = #0.5
    s8 s2..\mf |
    s8 s2..\f |
    
    \barNumberCheck 65
    s4.\p\< s8\! s4.\> s8\! |
    s8 s2..\f |
    s8 s2..\mf |
    s1*5 |
    
    \barNumberCheck 73
    s8 s2..\pp |
    s4-\tag layout \sf -\tag midi \mf s2.\pp |
    s4-\tag layout \sf -\tag midi \mf s2.\pp |
    s4-\tag layout \sf -\tag midi \mf s2.\pp |
    s4-\tag layout \sf -\tag midi \mf 
      s\p s-\tag layout \sf -\tag midi \mf s\p |
    \override DynamicLineSpanner.Y-offset = #1.2
    s1\pp\< |
    s4. s8\! s4.\> s8\! |
    s2 s4.\> s8\! |
    
    \barNumberCheck 81
    s2 s4.\< s8\! |
    s2..\> s8\! |
    s2..\< s8\! |
    s2..\> s8\! |
    s2..\< s8\! |
    s1-\tweak Y-offset #0 \mf |
    s2-\tweak Y-offset #0.5 \< s\! |
    s2-\tweak Y-offset #1 \< s\! |
    
    \barNumberCheck 89
    s2\> s\p\cresc |
    s1 |
    s2 s\f |
    s1*5 |
    
    \barNumberCheck 97
    s1*2 |
    \override DynamicLineSpanner.Y-offset = #0
    s1\mf |
    s1 |
    s2. s4\p |
    \grace { s8\> } s2.-\tag midi \pp \! s4\mf |
    s1*2 |
    
    \barNumberCheck 105
    s2. s4\p |
    \grace { s8\> } s2.-\tag midi \pp \! s4\mf |
    s1*2 |
    s2..\< s8\! |
    s1\f |
    s1*2 |
    
    \barNumberCheck 113
    s1*2 |
    s1\mf |
    s1*2 |
    s2\p s\cresc |
    s1*2 |
    
    \barNumberCheck 121
    s1\f |
    s1*4 |
  }
}

pedal = {
  \repeat volta 2 {
    s1*24 |
    
    \barNumberCheck 25
    s1 |
    s1\sd |
    s1-\tweak Y-offset #-1 \su |
    s1\sd |
    s1-\tweak Y-offset #-1 \su |
    s1*2 |
    s1\sd |
    
    \barNumberCheck 33
    s4\su s2\sd s4\su |
    s1\sd |
    s4\su s2.\sd |
    s4\su s2.\sd |
    s4\su s2\sd s4\su |
    s1\sd |
    s4\su s2.\sd |
    s1\su |
    
    \barNumberCheck 41
    s1*2 |
    s8 s2..\sd |
    s1\su |
    s8 s2..-\tweak Y-offset #1 \sd |
    s1\su |
    s1*2 |
    
    \barNumberCheck 49
    s2\sd s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s1\su |
    s2\sd s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s1\su |
    s1*2 |
    
    \barNumberCheck 57
    s1 |
  }
  \repeat volta 2 {
    s1*7 |
    
    \barNumberCheck 65
    s1*8 |
    
    \barNumberCheck 73
    s1 |
    s4\sd s2.\su |
    s4\sd s2.\su |
    s4\sd s2.\su |
    s4\sd s\su s\sd s\su |
    s1\sd |
    s1-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 81
    s2.-\tag layout \sd -\tag midi \sud s4\su |
    s1\sd |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s1-\tag layout \sd -\tag midi \sud |
    s1-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 89
    s2-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud 
      s-\tweak Y-offset #-0.5 -\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s-\tweak Y-offset #-0.5 \su |
    s1*2 |
    s1\sd |
    s1\su |
    s1\sd |
    
    \barNumberCheck 97
    s1\su |
    s1 |
    s1-\tweak Y-offset #0.5 \sd |
    s4-\tweak Y-offset #0.5 \su s2.-\tweak Y-offset #0.5 \sd |
    s1-\tag layout \sd -\tag midi \sud |
    s4\su s2.\sd |
    s1-\tweak Y-offset #-0.5 -\tag layout \sd -\tag midi \sud |
    s4\su s2.\sd |
    
    \barNumberCheck 105
    s1-\tag layout \sd -\tag midi \sud |
    s4\su s2.\sd |
    s1\su |
    s1*2 |
    s8 s2..-\tweak Y-offset #-1.5 \sd |
    s1\su |
    s8 s2..-\tweak Y-offset #-1.5 \sd |
    
    \barNumberCheck 113
    s1\su |
    s1*7 |
    
    \barNumberCheck 121
    s1*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo " Allegro" 2 = 108
    s1*48 |
    
    \barNumberCheck 49
    s1*7 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
    
    \barNumberCheck 57
    \grace { \tempo 2 = 76 s4 } s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 108
    s1*7 |
    
    \barNumberCheck 65
    s1*56 |
    
    \barNumberCheck 121
    s1*3 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
          \tempo 2 = 76 s1 |
        }
        {
          s4 \tempo 2 = 96 s \tempo 2 = 84 s \tempo 2 = 72 s |
          \tempo 2 = 20 s4 \tempo 2 = 108 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  s1*5 \break
  s1*4 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*4 \break
  s1*5 \break
  s1*6 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 3
  \grace { s8 } s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 4
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 5
  s1*6 \break
  s1*6 \break
  s1*5 \break
  s1*5 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
