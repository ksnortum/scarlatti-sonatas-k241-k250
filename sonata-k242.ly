%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.242"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/2/2d/IMSLP914833-PMLP505459-E4483_4-7-Scarlatti_-_Keyboard_Sonatas,_L.201-205.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (-2.5 . -2) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.2))
                        ((-0.3 . 0.1) (-0.3 . 0.1) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . -1) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . -1) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . -1) (0 . -1) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.3 . 0.1) (-0.3 . 0.1) (0 . 0) (0 . -1.5))
                      ) \etc
slurShapeG = \shape #'((0 . -0.2) (2 . 1) (0 . 0) (0 . -0.5)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (2.8 . 0.2))
                        ((-0.3 . -0.2) (-0.3 . -0.2) (0 . 0) (0 . 0))
                        ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . -0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . 0.2)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                     ) \etc

%
% Music
%

global = {
  \time 2/4
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \partial 4 c'''8-. g-. |
    e4(\prall g8-.) e-. |
    c8-. g-. g-. a16( b |
    c16 d e f  g e f d) |
    \appoggiatura { d8 } e4 e8-. d-. |
    \osp #'(-0.5 . 0) c16( b c d  c8-.) d-. |
    e16( d e f g4~ |
    g4.) b,8( |
    c16 b c d  e8-.) g,-. |
    
    \barNumberCheck 9
    a16( g a c  f8-.) a,-. |
    g16( f g c  e8-.) g,-. |
    f16( e f b  d8-.) f,-. |
    \osp #'(0.5 . 0) e8( g-.) c-. e-. |
    e8-. e-. e( f16 g) |
    \acciaccatura { g8 } f16( e d4) d8 |
    d8( b) c4-\tag layout \prallprall -\tag midi \prall |
    \appoggiatura { c8 } b4. e8-. |
    
    \barNumberCheck 17
    e4.( f16 g) |
    \acciaccatura { g8 } f16( e d4) d8-. |
    d8( c) bf4-\tag layout \prallprall -\tag midi \prall |
    \appoggiatura { bf8 } a4 r8 a( |
    a'8-.)[ a-. a-. a-.] |
    \osp #'(-0.5 . 0) bf8.(-\tag layout \prallprall -\tag midi \prall
      a16 bf8-.) d,( |
    b'!-.)[ b-. b-. b-.] |
    \osp #'(-0.5 . 0) c8.(-\tag layout \prallprall -\tag midi \prall
      b16 c8-.) e,--( |
    
    \barNumberCheck 25
    e8-.)[ e-. e-. e-.] |
    << 
      { \osp #'(0 . -0.5) fs8.( g32 a g8-.) } 
      \\ 
      { \osp #'(0.5 . 0) e8[( ds e-.]) } 
    >> 
    e8( |
    <e f!>8-.)[ <d f>-. q-. q-.] |
    << { gs8.( a32 b a8-.) } \\ { f8-.[ f( e-.)] } >> a8--( |
    a8-.[) a-. a-. a-.] |
    bf16( a g8) r g |
    g8( e) f4-\tag layout \prallprall -\tag midi \prall |
    \appoggiatura { f8 } e4 r8 a--( |
    
    \barNumberCheck 33
    a8-.) a-. a8.( bf32 c) |
    \appoggiatura { c16 } bf8.(\prall a16 g8-.) g-. |
    g8( f) \grace { f16( } ef4)(\trill |
    d16-.) d'( fs, d  e! c' e, c |
    d16 b' d, b  c a' c, a |
    b16 g' b, g  fs' d e cs |
    d8-.) d'4 c!8~ |
    c8 b4 a8~ |
    
    \barNumberCheck 41
    a8 g~ g16 a( a, c |
    b16 d c b  a g fs g |
    fs8-.) d'(~  d16 b c8~ |
    c16 a b8~  b16 g a8-\tieShapeA ~ |
    a16 fs g8~  g16) \osp #'(0.5 . 0) g( a c |
    b16 g c a  b g a fs |
    g4-.) \osp #'(-0.5 . -0.5) g'(~ |
    g16 e d c  b a g fs |
    
    \barNumberCheck 49
    g4-.) g'-\slurShapeB (~ |
    g16 e d c  b a g fs |
    g16-.) \osp #'(-0.5 . 0) g'( ds e  cs d b c |
    a16 e' d c  b a g fs) |
    fs16( g ds e  cs d b c |
    a16 e' d c  b a g fs |
    g4)
  }
  \repeat volta 2 {
    g''8-. d-. |
    \osp #'(0 . -1) b8.(-\tag layout \prallprall -\tag midi \prall
      a16 b8-.) c-. |
    
    \barNumberCheck 57
    d16( c b a  g8-.) d' |
    g16( d e b c4) |
    f16( c d a b4) |
    e16( b c gs a4) |
    d16( c b a gs4) |
    c16( e d c  b a gs a |
    gs16-.) e'_( gs, e  f d' f, d |
    gs16 e' gs, e  f d' f, d |
    
    \barNumberCheck 65
    b'4) r8 b-. |
    r8 b-. r b->(~ |
    b16 d cs d  e d cs d |
    cs16) a'( cs, a  bf g' bf, g |
    cs16 a' cs, a  bf g' bf, g |
    e'4) r8 e-. |
    r8 e-. r e->(~ |
    e16 g f g  a g f e |
    
    \barNumberCheck 73
    f16) d'( f, d  ef c' ef, c |
    d16 bf' d, bf  c a' c, a |
    bf16 g' bf, g  af f' af, f |
    g16 ef' g, ef  f d' f, d |
    ef16 g c g  af f d' f |
    \appoggiatura { c8 } b!4) r8 g'--( |
    g8-.) g-. g( af16 bf) |
    \acciaccatura { bf8 } af16( g f8) r f-. |
    
    \barNumberCheck 81
    f8( d) \osp #'(-1.5 . 0) \afterGrace 15/16 ef4(\trill { d32 ef) } |
    \appoggiatura { ef8*1/4 } d4 r8 g--( |
    g8-.) g-. g8.( af32 bf) |
    \appoggiatura { bf16 } af8.(\prall g16 f8) f-. |
    f8-\slurShapeE \( ef \grace { df32( } \afterGrace 15/16 df4)\trill
      { c32 df } |
    c16-.\) g'( bf, g  af f' af, f |
    bf16 g' bf, g  af f' af, f |
    df'4. c8) |
    
    \barNumberCheck 89
    r8 df-. r c->(~ |
    c16 d! b! c  d ef f af, |
    g16 g' f ef  d c b c) |
    \appoggiatura { c8 } b4. g8-. |
    << 
      { \voiceOne \grace { s16 } af8 f'4->( ef16 d | } 
      \new Voice { \appoggiatura { bf16 } \stemDown af2 | } 
    >>
    \oneVoice \appoggiatura { c16 } b!4 c8) c-. |
    << 
      { 
        \voiceOne \grace { s16 } df8 \appoggiatura { c'16-> }
          \osp #'(-0.5 . -1.5) bf4( af16 g | 
      } 
      \new Voice { 
        \appoggiatura { ef16 } df2 | 
      } 
    >>
    \oneVoice \appoggiatura { f16 } e!4 f8) g-. |
    
    \barNumberCheck 97
    \appoggiatura { bf16 } af4.(\prall g16 f) |
    b!8.(\trill a!32 b  c8-.) g-. |
    \appoggiatura { bf16 } af8( g16 f  ef d c b!) |
    e!16( c' e, c  d b' d, b |
    c16 a' c, a  b g' b, g |
    a16 f' a, f  \stemDown g e' g, e |
    d'8-.) g8-\slurShapeF (~  g16 e f8~ |
    f16 d e8~  e16 c d8~ |
    
    \barNumberCheck 105
    d16 b c8~  c16 f e d |
    e16 c d a \appoggiatura { c16 } b4 |
    c4) c'-\slurShapeG (~ |
    c16 a g f  e d c b |
    c4) c'-\slurShapeH (~ |
    c16 a g f  e d c b |
    c16) c'( gs a  fs g  e f |
    d16 a' g f  e d c b) |
    
    \barNumberCheck 113
    \stemNeutral b16( c gs a  fs g  e f |
    d16 a' g f  e d c b |
    c4)
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \partial 4 r4 |
    R2*3 |
    r4 \clef treble c''8-. g-. |
    e8-. \osp #'(0.5 . 0) e( g-.) e-. |
    c8-. g-. g-. a16( b |
    c16 d e f  g e f d |
    e4) \clef bass r16 g( e c |
    
    \barNumberCheck 9
    f,4) r16 f'( d b |
    e,4) r16 e'( c a |
    d,4) r16 d'( b g |
    c16 g e c  c,8-.) r |
    \addStaccato {
      r8 \clef treble <c'' a'>[ q q] |
      r8 <d a'>[ q q] |
      r8 <ds a'>[ q q] |
    }
    << { a'8( gs16-\insideSlur \prall fs) } \\ { e4 } >> e8-. r |
    
    \barNumberCheck 17
    \addStaccato {
      r8 <cs g'!>[ q q] |
      r8 <d a'>[ q q] |
      r8 \clef bass <g, d' e>[ q q] |
    }
    \osp #'(0 . 2.5) a4( a,8) r |
    r16 f''( c a  f c a f) |
    <bf bf'>4. r8 |
    r16 g''( d b!  g d b! g) |
    <c c'>4. r8 |
    
    \barNumberCheck 25
    r8 \clef treble c''-.[ c-. c-.] |
    b8-. b( e,) r |
    r8 b'-.[ b-. b-.] |
    <b d>8-.[ q( <a cs>-.)] r |
    \addStaccato {
      r8 <a cs e>[ q q] |
      <g bf d>[ q <a cs> q] |
      q8[ q <a d> q] |
    }
    << { d8( cs16-\insideSlur \prall b) } \\ { a4 } >> a8-. r |
    
    \barNumberCheck 33
    \addStaccato {
      r8 <fs c'!>[ q q] |
      r8 <g d'>[ q q] |
      r8 <c, g' a>[ q q] |
    }
    \clef bass <d, d'>4 d |
    d4 d |
    d4 d |
    \clef treble r16 d''-\slurShapeA ( fs, d  e c'! e, c |
    d16 b' d, b  c a' c, a |
    
    \barNumberCheck 41
    b16 g' b, g  a) g'( fs e |
    g4 c,) |
    \clef bass r16 d-\slurShapeI ( fs, d  e c' e, c |
    d16 b' d, b  c a' c, a |
    \stemDown b16 g' b, g  a) \osp #'(-0.5 . 0) g'( fs e |
    g8-.) c,-. \stemNeutral d-. d,-. |
    r16 g( b d  g b d g) |
    c,,,4( d) |
    
    \barNumberCheck 49
    r16 g( b d  g b d g) |
    c,,,4( d |
    g4) r |
    r8 c([ d-.) d,-.] |
    g4-> r |
    r8 c([ d-.) d,-.] |
    g4->
  }
  \repeat volta 2 {
    r4 |
    r4 g''8-. d-. |
    
    \barNumberCheck 57
    b4-\slurShapeJ (~ b16 a g f! |
    e4) a'16( g f e |
    d4) g16( f e d |
    c4) f16( e d c |
    b4) e16( d c b |
    a4 d,) |
    \addStaccato {
      r8 <e b'> r <d a'> |
      r8 <e b'> r <d a'> |
    }
    
    \barNumberCheck 65
    gs16-\slurShapeC ( e' gs, e  f d' f, d |
    gs16 e' gs, e  f d' f, d |
    e4) e' |
    \addStaccato {
      r8 <a, e'> r <g d'> |
      r8 <a e'> r <g d'> |
    }
    cs16-\slurShapeD ( a' cs, a  bf g' bf, g |
    cs16 a' cs, a  bf g' bf, g |
    a4) a' |
    
    \barNumberCheck 73
    \addStaccato {
      r8 <d,, d'> r <a a'> |
      r8 <bf bf'> r <f f'> |
      r8 <g g'> r <d d'> |
      r8 <ef ef'> r <bf bf'> |
      \override Parentheses.font-size = #-3
      <\parenthesize c c'> ef' f af |
    }
    \osp #'(0 . 2.5) g4( g,8) r |
    \addStaccato {
      r8 \clef treble <c'' ef>[ q q] |
      r8 <b d>[ q q] |
      
      \barNumberCheck 81
      r8 <fs a c>[ q q] |
    }
    << { c'8( b16-\insideSlur \prall a) } \\ { g4 } >> g8-. r |
    \addStaccato {
      r8 <e bf' c>[ q q] |
      r8 <f af c>[ q q] |
      r8 <bf, f' g>[ q q] |
      <c e g>8 r <c f> r |
      <c g'>8 r <c f> r |
    }
    \clef bass r16 g'-\slurShapeK ( bf, g  af f' af, f |
    
    \barNumberCheck 89
    bf16 g' bf, g  af f' af, f |
    << 
      { \voiceTwo g2)( | \oneVoice <c ef>4) } 
      \new Voice { \voiceThree \osp #'(-1.5 . -2) g4( f' | \hideNoteHead ef4) } 
    >>
    <f, c' d>4 |
    \osp #'(0 . 2.5) g4( g,8) r |
    r8 <g' f'>-.[ q-. q-.] |
    << { f'8( ef16 d c8) r } \\ { g8-. g( c) r } >> |
    r8 \clef treble <c bf'>-.[ q-. q-.] |
    << { bf'8( af16 g f8) r } \\ { c8-. c( f) r } >> |
    
    \barNumberCheck 97
    r8 <f af c>-.[ q-. q-.] |
    <f g bf>8-. q-. <ef g c>4 |
    r8 f([ g-.) g,-.] |
    \addStaccato {
      r8 c' r g |
      r8 a r e |
      r8 f r c |
    }
    \clef bass r16 g'( b, g  a f' a, f |
    g16 e' g, e  f d' f, d |
    
    \barNumberCheck 105
    e c' e, c  d8-.) b'( |
    c8-.) <f, c'>-. << { <c' e>( d) } \\ { g,4 } >> |
    r16 c,( e g \clef treble c e g c) |
    \clef bass f,,,4( g) |
    r16 c( e g \clef treble c e g c) |
    \clef bass f,,,4( g |
    c4) r |
    r8 f([ g-.) g,-.] |
    
    \barNumberCheck 113
    c4-> r |
    r8 f([ g-.) g,-.] |
    <c, c'>4->
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 4 s4\f |
    s2 |
    s4 s8\p s\< |
    s8. s16\! s8.\> s16\! |
    \grace { s8\> } s4\! s\p |
    s2 |
    s4\< s\mf |
    s4. s16\> s\! |
    s4\p\< s\! |
    
    \barNumberCheck 9
    s4\< s\! |
    s4\< s\! |
    s4\< s\! |
    s4.\f\> s8\p |
    s2 |
    \grace { s8\f\> } s4 s8\! s\p |
    s2 |
    s4.-\tweak Y-offset #1 \> s8-\tweak Y-offset #0.5 \p |
    
    \barNumberCheck 17
    s2 |
    \grace { s8\f\> } s4 s8\! s\p |
    s2 |
    \grace { s8\> } s4 s8\! s\f |
    s2*3 |
    s4. s8\p |
    
    \barNumberCheck 25
    s2 |
    s4.\mf\> s8\mf |
    s2 |
    s4.\f\> s8\f |
    s2\p |
    s8\> s4.\! |
    s2 |
    s4-\tweak Y-offset #1 \mf-\tweak Y-offset #1.5 \> s8\! s\mf |
    
    \barNumberCheck 33
    s2 |
    s4.\> s8\p |
    s4.\< s8\! |
    s2\mf |
    s2 |
    s4 s8.-\tweak Y-offset #-0.5 \< s16\! |
    s2-\tweak Y-offset #-1 \f |
    s2 |
    
    \barNumberCheck 41
    s2*2 |
    s2\p |
    s2\cresc |
    s2*2 |
    s2\f |
    s2 |
    
    \barNumberCheck 49
    s16 s4..\p |
    s4 s8.\< s16\! |
    s2\f |
    s2*3 |
    s4
  }
  \repeat volta 2 {
    s4\mf |
    s2 |
    
    \barNumberCheck 57
    s4. s8\p |
    s2*4 |
    s4..\< s16\! |
    s16\mf s4..\p |
    s2 |
    
    \barNumberCheck 65
    s8. s16-\tweak Y-offset #1 \cresc s4 |
    s2*2 |
    s16\f s4..\p |
    s2 |
    s8. s16-\tweak Y-offset #3 \cresc s4 |
    s2*2 |
    
    \barNumberCheck 73
    s2\f |
    s2*4 |
    s4\> s8\! s-\tweak X-offset #-1 \mf\> |
    s8 s4.\p |
    \grace { s8\f\> } s8 s\! s s\p |
    
    \barNumberCheck 81
    s2 |
    s4-\tweak Y-offset #1 \> s8\! s-\tweak X-offset #-1 \mf\> |
    s8 s4.\p |
    \grace { s16\mf\> } s4. s8\p |
    s4\< \afterGrace 15/16 s { s32 s\! } |
    s2\mf |
    s2 |
    s4.\> s8\! |
    
    \barNumberCheck 89
    s2\cresc |
    s2\mf |
    s2 |
    s4.-\tweak Y-offset #-1 \> s8-\tweak Y-offset #-1.5 \p |
    s8\< s4.\!-\tag midi \mf |
    s32 s-\tweak Y-offset #2 \> s8 s16\! s4 |
    s8\< s4.\!-\tag midi \mf |
    s4.\> s8\p |
    
    \barNumberCheck 97
    s2 |
    s2\mf |
    s2*4 |
    s8 s\mf\> s16 s8.\p |
    s2-\tweak Y-offset #-0.5 \cresc
    
    \barNumberCheck 105
    s2*2 |
    s2\f |
    s2 |
    s16 s4..\p |
    s4 s8.\< s16\! |
    s2\f |
    s2 |
    
    \barNumberCheck 113
    s2*2 |
    s4
  }
}

tempi = {
  \set Score.tempoHideNote = ##t
  \repeat volta 2 {
    \tempo 4 = 92
    \partial 4 s4 |
    s2*48 |
    
    \barNumberCheck 49
    s2*5 |
    s8 \tempo 4 = 84 s \tempo 4 = 76 s \tempo 4 = 69 s |
    \tempo 4 = 63 s4
  }
  \repeat volta 2 {
    \tempo 4 = 92
    s4 |
    s2 |
    
    \barNumberCheck 57
    s2*56 |
    
    \barNumberCheck 113
    s2 |
    \tag layout { s2 | s4 }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4 = 84 s \tempo 4 = 76 s \tempo 4 = 69 s |
          \tempo 4 = 63 s4
        }
        {
          s8 \tempo 4 = 80 s \tempo 4 = 69 s \tempo 4 = 60 s |
          \tempo 4 = 40 s4
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4 s2*5 \break
  s2*5 \break
  s2*6 \break
  s2*6 \break
  s2*6 \pageBreak
  
  % page 2
  s2*6 \break
  s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*5 s4 \pageBreak
  
  % page 3
  s4 s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*6 \break
  \grace { s8 } s2*6 \pageBreak
  
  % page 4
  s2*6 \break
  \grace { s8 } s2*6 \break
  s2*5 \break
  s2*5 \break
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
