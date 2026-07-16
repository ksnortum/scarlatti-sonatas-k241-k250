%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.250"
  source = "https://ks15.imslp.org/files/imglnks/usimg/9/95/IMSLP914921-PMLP506635-E4466_50-53-Scarlatti_-_Keyboard_Sonatas,_L.161-175.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0.2) (0 . 0.2) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . 0) (0 . 1) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . -1.5) (0 . 0.5) (0 . 0.5) (0 . -1)) \etc
slurShapeE = \shape #'((0 . 0.2) (0 . -0.2) (0 . -0.4) (0.5 . -0.5)) \etc
slurShapeF = \shape #'((0 . 0.1) (-0.2 . -0.2) (0 . -0.4) (0 . -0.4)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 0.8) (0.2 . 0.4) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . 1.5) (0 . -0.8) (0 . -0.8) (0 . 1)) \etc
slurShapeI = \shape #'(
                        ((0 . 1.8) (0 . 2) (3 . 2) (3 . 2.4))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (2.7 . 0) (2.7 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0.2) (3 . 0.7))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'((0 . 1.5) (0 . -0.8) (0 . -0.8) (0 . 1)) \etc
slurShapeM = \shape #'((0 . -2) (0 . 0) (0 . 1) (0.3 . -1)) \etc
slurShapeN = \shape #'((0 . 1) (0 . 0) (0 . 0.5) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/4
  \key c \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \grace { c''32( } c8.)(\trill b32 c) r4 |
    \grace { c,32( } c8.)-\slurShapeA (\trill b32 c) r4 |
    r4 <c' bf'>( |
    <c a'>4) b'!8.(\trill a32 b |
    c4) <c, bf'>( |
    <c a'>4) b'!8.(\trill a32 b |
    \set subdivideBeams = ##t
    \omit TupletBracket
    c4) \tuplet 3/2 8 { g16( f e)  e( d c } |
    d8-.) g-. b,( c |
    
    \barNumberCheck 9
    d8-.) g-. b,( c |
    d4) \tupletOff \tuplet 3/2 8 { g,16( fs g)  g( a b) } |
    b8( c) \tuplet 3/2 8 { a16( gs a)  a( b c) } |
    c8( d) r b-. |
    d8( e) r c-. |
    e8( fs) \tuplet 3/2 8 { d16( cs d)  d-\slurShapeC \( e fs } |
    \grace { g32( } g8.)\trill fs32 g \tuplet 3/2 8 { a16 g fs  e d c!\) } |
    c8( b) r g'->(~ |
    
    \barNumberCheck 17
    g8 e) r g->(~ |
    g8 d) r g->~ |
    \tuplet 3/2 8 { g16 g( fs  e d c  b c d  g, a fs) } |
    \appoggiatura { fs8 } g4 
      \tuplet 3/2 8 { bf16( c d)  \osp #'(-1 . 0) d( ef f! } |
    \voiceOne g8-.) fs-. \tuplet 3/2 { fs16-\slurShapeD \([ g a] }
      \grace { g32_( } g16)-\insideSlur \trill fs32 g\) |
    \oneVoice \grace { g8-\slurShapeE ( } <d a')>4 
      \tuplet 3/2 8 { bf16( c d)  d-\slurShapeG ( ef f! } |
    \voiceOne g8-.) fs-. \tuplet 3/2 { fs16-\slurShapeD \([ g a] }
      \grace { g32_( } g16)-\insideSlur \trill fs32 g\) |
    \oneVoice \grace { g8-\slurShapeF ( } <d a')>4 <f bf d>->(~ |
    
    \barNumberCheck 25
    \voiceOne <bf d>8 <a c>) \oneVoice <f bf d>4->(~ |
    \voiceOne <bf d>8 c8) d4->-\slurShapeI (~ |
    d8 c) d4->~ |
    d8 \tuplet 3/2 { g,16( fs g) } \appoggiatura { g16 } a4~ |
    a8\noBeam \acciaccatura { a } \tuplet 3/2 { g16( fs g) }
      \appoggiatura { g16 } a4~ |
    a8 \tuplet 3/2 8 { fs16( g a) \oneVoice a( b! c) \osp #'(0 . -0.5) c(
      b a } |
    \tuplet 3/2 { b16 a b } \acciaccatura { d8 } \tuplet 3/2 { c16 b a }
      g8-.) fs-. |
    \appoggiatura { fs8 } g4 <f bf d>->(~ |
    
    \barNumberCheck 33
    \voiceOne <bf d>8 <a c>) \oneVoice <f bf d>4->-\slurShapeK (~ |
    \voiceOne <bf d>8 c8) d4->(~ |
    d8 c) d4->~ |
    d8 \tuplet 3/2 { g,16( fs g) } \appoggiatura { g16 } a4~ |
    a8\noBeam \acciaccatura { a } \tuplet 3/2 { g16( fs g) }
      \appoggiatura { g16 } a4~ |
    a8 \tuplet 3/2 8 { fs16( g a) \oneVoice a( b! c) c( b a } |
    \tuplet 3/2 { b16 a b } \acciaccatura { d8 } \tuplet 3/2 { c16 b a }
      \set subdivideBeams = ##f g64 a g fs g32 a) \grace { a32( }
      \afterGrace 15/16 a8)(\trill { g64 a } |
    \set subdivideBeams = ##t
    \tuplet 3/2 8 { 
      g16 fs g~  g d) d  d( ds e~  e b c) |
      
      \barNumberCheck 41
      c16( cs d!~  d a b)  \stemDown b( c) c(~  c g a) |
      \stemNeutral a16( as b~  b fs g)  g( gs a~  a e fs |
      \stemUp g!16 a b  c d e  d c b  a g fs) |
      \stemNeutral g16( b g'  a,[ c a']  b, d b'  a,[ c a'] |
      g,16 b g'  a,[ c a']  b, d b'  a,[ c fs]) |
    }
    \appoggiatura { fs8^> } g4 r |
  }
  \repeat volta 2 {
    \tuplet 3/2 8 { 
      g,16( a b)  b( c d)  d( e f!)  f( e d |
      g,16 a b  c d e)  e( f g)  g( f e |
    }
    
    \barNumberCheck 49
    d4) r8 b-. |
    <g c e>4.-> <c e>8-. |
    <b d>8( e d c) |
    \tuplet 3/2 8 { d16( c b  a g fs) } r4 |
    \tuplet 3/2 8 { r16 d'( c  b a g) } r4 |
    \tuplet 3/2 8 { r16 g'( f  e d c) } c4~ |
    \tuplet 3/2 8 { c16 a'( g  f e d  e f g  c, d b) } |
    \appoggiatura { b8 } c4 
      \tuplet 3/2 8 { ef16( f g) \osp #'(-1 . 0) g( af bf } |
    
    \barNumberCheck 57
    <af c>8-.) <g b!>-. \voiceOne c-. r |
    \oneVoice \appoggiatura { c,8 } d4 
      \tuplet 3/2 8 { ef16( f g) \osp #'(-1 . 0) g( af bf } |
    <af c>8-.) <g b!>-. \voiceOne c-. r |
    \oneVoice \appoggiatura { c,8 } d4 <ef g>->(~ |
    q8 <d f>) <ef g>4->~ |
    \voiceOne g8 \tuplet 3/2 { f16( e f) } \appoggiatura { f16 } g4~ |
    g8 \acciaccatura { g } \tuplet 3/2 { f16( e f) } \appoggiatura { f16 }
      g4~ |
    g8 \tuplet 3/2 { \osp #'(0 . -1) c,16( f af } \appoggiatura { g16 } f4)~ |
    
    \barNumberCheck 65
    f8 \tuplet 3/2 { \osp #'(0 . -1) c16( f af } \appoggiatura { g16 } f4)~ |
    \oneVoice <c f>8\noBeam \tuplet 3/2 { d16-\slurShapeM ( f d' }
      \appoggiatura { c8 } b4) |
    \tuplet 3/2 8 { c16( g e  f g a } c,8-.) b-. | 
    \appoggiatura { b8 } c4 <ef g>->(~ | 
    q8 <d f>) <ef g>4->~ |
    \voiceOne g8 \tuplet 3/2 { f16( e f) } \appoggiatura { f16 } g4~ |
    g8 \acciaccatura { g } \tuplet 3/2 { f16( e f) } \appoggiatura { f16 }
      g4~ |
    g8 \tuplet 3/2 { \osp #'(0 . -1) c,16( f af } \appoggiatura { g16 } f4)~ |
    
    \barNumberCheck 73
    f8 \tuplet 3/2 { \osp #'(0 . -1) c16( f af } \appoggiatura { g16 } f4)~ |
    \oneVoice <c f>8\noBeam \tuplet 3/2 { d16-\slurShapeM ( f d' }
      \appoggiatura { c8 } b4) |
    \tuplet 3/2 8 { c16( g e  f g a } c,8-.) b-. |
    \tuplet 3/2 8 { 
      c16-\slurShapeN ( b' c~  c g) g-.  g( gs a~  a e f) |
      f16( fs g!~  g d e)  e-. e( f!~  f c d) |
      d16( ds e~  e b c)  c( cs d~  d a b |
      c!16 d e  f g a  g f e  d c b |
      e16)( c g  f[ b d]  c g e  d[ f b] |
      
      \barNumberCheck 81
      e16 c g  f[ b d]  c g e  d[ f b]) |
    }
    \appoggiatura { b8^> } c4 r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \grace { s32 } s2*16 |
    
    \barNumberCheck 17
    s2*4 |
    \voiceFour ef''8 d4-> c8 |
    s2 |
    ef8 d4 c8 |
    s2 |
    
    \barNumberCheck 25
    f4 s |
    f8-\slurShapeH \( \grace { af32( } af16)-\insideSlur \trill g32 af g4\)~ |
    g8 \grace { af32( } \osp #'(0 . 0.5) af16)(\trill g32 af g4)~ |
    g8 ef ef4~ |
    ef8\noBeam ef ef4-\slurShapeJ ( |
    d4) s |
    s2*2 |
    
    \barNumberCheck 33
    f4 s |
    f8-\slurShapeL \( \grace { af32( } af16)-\insideSlur \trill g32 af g4\)~ |
    g8 \grace { af32( } \osp #'(0 . 0.5) af16)(\trill g32 af g4)~ |
    g8 ef ef4~ |
    ef8\noBeam \once \omit Accidental ef ef4( |
    d4) s |
    s2*2 |
    
    \barNumberCheck 41
    s2*6 |
  }
  \repeat volta 2 {
    s2*2 |
    
    \barNumberCheck 49
    s2*8 |
    
    \barNumberCheck 57
    \set subdivideBeams = ##t
    s4 \tupletOff \tuplet 3/2 8 { f16( ef d  c b c) } |
    s2 |
    s4 \tupletOff \tuplet 3/2 8 { f16( ef d  c b c) } |
    s2 |
    s4 \hideNoteHead ef~ |
    ef8 df c4~ |
    c8 df c4~ |
    c8 c c4~ |
    
    \barNumberCheck 65
    c8 c c4~ |
    \hideNoteHead c8 s4. |
    s2*2 |
    s4 \hideNoteHead ef~ |
    ef8 df c4~ |
    c8 df c4~ |
    c8 c c4~ |
    
    \barNumberCheck 73
    c8 c c4~ |
    \hideNoteHead c8 s4. |
    s2*6 |
    
    \barNumberCheck 81
    s2*2 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    \grace { s32 } s2*2 |
    \voiceThree c8 c'4.->~ |
    c8 f4->( e16 d |
    c8-.) c4.->~ |
    c8 \osp #'(-0.5 . -2) f4->( e16 d |
    \hideNoteHead c8) s4. |
    s2 |
    
    \barNumberCheck 9
    s2*8 |
    
    \barNumberCheck 17
    s2*4 |
    c8-. d4( c8) |
    s2 |
    c8-. d4( c8) |
    s2 |
    
    \barNumberCheck 25
    s2*16 |
    
    \barNumberCheck 41
    s2*6 |
  }
  \repeat volta 2 {
    s2*2 |
    
    \barNumberCheck 49
    s2*8 |
    
    \barNumberCheck 57
    f8-. g4( f8) |
    s2 |
    f8-. g4( f8) |
    s2*5 |
    
    \barNumberCheck 65
    s2*16 |
    
    \barNumberCheck 81
    s2*2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \grace { s32 } r4 \grace { g'32( } g8.)(\trill f32 g) |
    r4 \grace { g,32( } g8.)(\trill f32 g |
    \voiceTwo c,4.)( d16 e |
    f4) g |
    c,4.( d16 e |
    f4) g |
    \oneVoice <c, c'>4 r |
    \set subdivideBeams = ##t
    \omit TupletBracket
    g'8-. g'->-\slurShapeB (~ \tuplet 3/2 8 { g16 f e) e( d c) } |
    
    \barNumberCheck 9
    \tupletOff \stemDown g,8-. g'->(~ \tuplet 3/2 8 { g16 f e) e( d c } |
    \stemNeutral g4) r8 g'-. |
    a8( a,) r a'-. |
    b8( b,) \tuplet 3/2 8 { g'16( fs g)  g( a b) } |
    b8( c) \tuplet 3/2 8 { a16( gs a)  a( b c) } |
    c8( d) r c-. |
    b8( g fs d |
    \stemDown g8 g,) \clef treble \tuplet 3/2 8 { g''16( a b)  b( c d) } |
    
    \barNumberCheck 17
    \clef bass \stemNeutral c,,4 \tuplet 3/2 8 { c'16( d e)  e( f g) } |
    g,,4-> \tuplet 3/2 8 { g'16( a b)  b( c d) } |
    c,,4( d8) d'( |
    g8 g,) r4 |
    \voiceTwo c8-. d( ef4) |
    \oneVoice <d d'>4 r |
    \voiceTwo c8-. d( ef4) |
    \oneVoice <d d'>4 \clef treble \tuplet 3/2 8 { bf''16( c d)  d( ef f) } |
    
    \barNumberCheck 25
    \clef bass f,,4-> \clef treble \tuplet 3/2 8 { bf'16( c d)  d( ef f) } |
    \clef bass c,,4-> \clef treble \tuplet 3/2 8 { b''!16( c d)  d( ef f) } |
    \clef bass c,,4-> \clef treble \tuplet 3/2 8 { b''16( c d)  d( ef f) } |
    \clef bass a,,,4-> \clef treble \tuplet 3/2 8 { fs''16( g a)  a( bf c) } |
    \clef bass a,,4-> \clef treble \tuplet 3/2 8 { fs''16( g a)  a( bf c) } |
    \clef bass d,,,4.-> d'8( |
    g8-.) c-. d-. d,-. |
    g,4-> \clef treble \tuplet 3/2 8 { bf''16( c d)  d( ef f) } |
    
    \barNumberCheck 33
    \clef bass f,,4-> \clef treble \tuplet 3/2 8 { bf'16( c d)  d( ef f) } |
    \clef bass c,,4-> \clef treble \tuplet 3/2 8 { b''!16( c d)  d( ef f) } |
    \clef bass c,,4-> \clef treble \tuplet 3/2 8 { b''16( c d)  d( ef f) } |
    \clef bass a,,,4-> \clef treble \tuplet 3/2 8 { fs''16( g a)  a( bf c) } |
    \clef bass a,,4-> \clef treble \tuplet 3/2 8 { fs''16( g a)  a( bf c) } |
    \clef bass d,,,4.-> d'8( |
    g8-.) c-. d-. d,( |
    \addStaccato {
      g8) b c a |
      
      \barNumberCheck 41
      b g a fs |
      g8 b, c a |
      b8 a d d, |
      g8 d g d |
      g8 d g d |
    }
    <g g'>4-> r |
  }
  \repeat volta 2 {
    \osp #'(2.5 . 0) g4( g'8-.) f!-. |
    e8-. d-. c4-> |
    
    \barNumberCheck 49
    \tuplet 3/2 8 { 
      g'16( a b)  b( c d)  d( e f)  f( e d |
      g,16 a b  c d e)  e( f g)  g( f e |
      d16 f d  c e c  b d b  a c a |
    }
    g4) \clef treble \tuplet 3/2 8 { g'16( a b) b( c d) } |
    \clef bass f,,,!4 \clef treble \tuplet 3/2 8 { g''16( a b) b( c d) } |
    \clef bass e,,,4-> \tuplet 3/2 8 { c''16( d e)  e( f g) } |
    \clef bass f,,4-> g'8-. g,-. |
    <c, c'>4-> r |
    
    \barNumberCheck 57
    \voiceTwo f'8-. g( af4) |
    \oneVoice g'8( g,) r4 |
    \voiceTwo f8-. g( af4) |
    \oneVoice g'8( g,) \clef treble \tuplet 3/2 8 { ef'16( f g) g( af bf) } |
    \clef bass bf,,4-> \clef treble \tuplet 3/2 8 { ef'16( f g) g( af bf) } |
    \clef bass bf,,4-> \clef treble \tuplet 3/2 8 { e'!16( f g) g( af bf) } |
    \clef bass f,,4-> \clef treble \tuplet 3/2 8 { e''16( f g) g( af bf) } |
    \clef bass f,,4-> \tuplet 3/2 8 { d''16( ef f)  f( g af) } |
    
    \barNumberCheck 65
    d,,,4-> \tuplet 3/2 8 { d''16( ef f)  f( g af) } |
    g,,,4.-> <g' g'>8( |
    c8) f( g-.) g,-. |
    c4-> \clef treble \tuplet 3/2 8 { ef'16( f g) g( af bf) } |
    \clef bass bf,,4-> \clef treble \tuplet 3/2 8 { ef'16( f g) g( af bf) } |
    \clef bass bf,,4-> \clef treble \tuplet 3/2 8 { e'!16( f g) g( af bf) } |
    \clef bass f,,4-> \clef treble \tuplet 3/2 8 { e''16( f g) g( af bf) } |
    \clef bass f,,4-> \tuplet 3/2 8 { d''16( ef f)  f( g af) } |
    
    \barNumberCheck 73
    d,,,4-> \tuplet 3/2 8 { d''16( ef f)  f( g af) } |
    g,,,4.-> <g' g'>8( |
    c8) f( \stemDown g-.) g,-. |
    \addStaccato {
      c8 e f d |
      e8 c \stemNeutral d b |
      c8 e f d |
      e8 f \stemDown g g, |
      \stemNeutral c8 g c g |
      
      \barNumberCheck 81
      c8 g c g |
    }
    <c, c'>4-> r4 |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \grace { s32 } s2\f |
    s2*5 |
    s4 s\p |
    s8 \tag layout { s4.-\tweak Y-offset #2 \sf } \tag midi { s8\mf s4\p } |
    
    \barNumberCheck 9
    s8 \tag layout { s4.\sf } \tag midi { s8\mf s4\p } |
    s4 s\cresc |
    s2*4 |
    s2\f |
    s8\> s\! s\p s-\tag layout \sf -\tag midi \mf \> |
    
    \barNumberCheck 17
    s8 s4\! s8-\tweak Y-offset #0.5 -\tag layout \sf -\tag midi \mf |
    s4. s8\f |
    s2 |
    s4 s8\< \tuplet 3/2 { s8 s16\! } |
    s2-\tweak X-offset #-1 -\tweak Y-offset #1 \f |
    s4 s\p |
    s2 |
    s4 s\f |
    
    \barNumberCheck 25
    s2*7 |
    s4 s-\tweak Y-offset #0 \p |
    
    \barNumberCheck 33
    s2*3 |
    s8 s4.\cresc |
    s2 |
    s2\f |
    s2 |
    s8 s4.\p |
    
    \barNumberCheck 41
    s2*2 |
    s8\mf\< \tuplet 3/2 { s8 s16\! } s8-\tag midi \ff \>
      \tuplet 3/2 { s8 s16\! } |
    s8\< \tuplet 3/2 { s8 s16\! } s8-\tag layout \sf -\tag midi \mf \>
      \tuplet 3/2 { s8 s16\! } |
    s8\< \tuplet 3/2 { s8 s16\! } s8-\tag layout \sf -\tag midi \mf \>
      \tuplet 3/2 { s8 s16\! } |
    s2-\tweak Y-offset #0 \f |
  }
  \repeat volta 2 {
    s4\p s\cresc |
    s2 |
    
    \barNumberCheck 49
    s4-\tweak X-offset #-0.25 \fp s-\tweak Y-offset #2 \cresc |
    s2 |
    s8\f s4.\p |
    s4 s-\tweak Y-offset #-1 \cresc |
    s2*3 |
    s4\f s8\p\< \tuplet 3/2 { s8 s16\! } |
    
    \barNumberCheck 57
    s2-\tweak X-offset #-1 -\tweak Y-offset #1 \f |
    s4 s\p |
    s2 |
    s4 s-\tweak Y-offset #-5.5 \f |
    s2*4 |
    
    \barNumberCheck 65
    s2*3 |
    s4 s\p |
    s2*2 |
    s2\cresc |
    s2 |
    
    \barNumberCheck 73
    s2 |
    s2\f |
    s2 |
    s8 \tuplet 3/2 { s16 s8\p } s4 |
    s2\cresc |
    s2 |
    s8\mf\< \tuplet 3/2 { s8 s16\! } s8-\tag midi \ff \>
      \tuplet 3/2 { s8 s16\! } |
    s2\cresc |
    
    \barNumberCheck 81
    s2 |
    s2\f |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 96
    \grace { s32 } s2*40 |
    
    \barNumberCheck 41
    s2*4 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4 = 88 s \tempo 4 = 80 s \tempo 4 = 72 s |
    \tempo 4 = 66 s2 |
  }
  \repeat volta 2 {
    \tempo 4 = 96
    s2*2 |
    
    \barNumberCheck 49
    s2*32 |
    
    \barNumberCheck 81
    \tag layout { s2*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4 = 88 s \tempo 4 = 80 s \tempo 4 = 72 s |
          \tempo 4 = 66 s2 |
        }
        {
          s8 \tempo 4 = 84 s \tempo 4 = 72 s \tempo 4 = 63 s |
          \tempo 4 = 40 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \grace { s32 } s2*5 \break
  s2*5 \break
  s2*4 \break
  \grace { s32 } s2*4 \break
  s2*4 \pageBreak
  
  % page 2
  s2*4 \break
  s2*3 \break
  s2*4 \break
  s2*3 \break
  s2*3 \break
  s2*3 \pageBreak
  
  % page 3
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \pageBreak
  
  % page 4
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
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

% Can't use articluate.ly because of the initial grace note bug
% \include "articulate.ly"

\score {
  \keepWithTag midi
  \unfoldRepeats <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
