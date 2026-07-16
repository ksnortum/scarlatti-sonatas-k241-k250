%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B♭ major"
  opus   = "K.249"
  source = "https://ks15.imslp.org/files/imglnks/usimg/c/c9/IMSLP914724-PMLP373635-E4443_30-34-Scarlatti_-_Keyboard_Sonatas,_L.031-045.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -2.5)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -2))
                      ) \etc
slurShapeF = \shape #'((0.3 . 0) (0.2 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . -2) (0 . 10) (0 . 5)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.5) (0.3 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -2))
                      ) \etc
slurShapeL = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key bf \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \addStaccato {
      bf''8 f d |
      bf f d |
    }
    R4. |
    r8 f'16( d ef c |
    bf8-.)\prall a-. bf-. |
    f8 r r |
    \voiceOne d'8( ef d |
    \hideNoteHead c8)\noBeam f-\slurShapeA ( ef |
    
    \barNumberCheck 9
    d8 c bf |
    \oneVoice <a c>4) q8( |
    bf8-.) c-. d-. |
    c4-\tag layout \prallprall -\tag midi \prall c8(
    f8-.) ef-. d-. |
    c8( bf) a-. |
    f'8-. ef-. d-. |
    c16( f c a f c |
    
    \barNumberCheck 17
    a16) r r8 r |
    \voiceOne <c' ef>8( d c) |
    <c ef>8( d c) |
    \oneVoice <c fs a c>4. |
    bf'16( a g fs g d |
    bf16 g d bf) r8 |
    R4. |
    \voiceOne <d' f>8( e d) |
    
    \barNumberCheck 25
    <d f>8( e d) |
    \oneVoice <d gs  b d>4. |
    cs'16( b a gs a e |
    cs16 a e cs) r8 |
    r16 \stemDown a'-\slurShapeC ( bf! a cs a |
    d16 a e' a, f' a, |
    e'16 a, bf a cs a |
    d16 a e' a, f' a, |
    
    \barNumberCheck 33
    e'16 a, f' a, g' a, |
    f'16 a, e' a, d a |
    a'4 g8) |
    f8-. e-. d-. |
    cs8( a'-.) g-. |
    \addStaccato {
      f8 e d |
      cs8 d e |
      d8 e f |
    }
    
    \barNumberCheck 41
    e16( a, a' g f e |
    f16 d g f e d |
    e16 a, a' g f e |
    f16 d g f e d |
    e8-.) cs4->( |
    d8-.) bf-. d-. |
    \voiceOne e4.( |
    \oneVoice d8-.) bf-. d-. |
    
    \barNumberCheck 49
    <d e>8( cs-.) e-. |
    \addStaccato {
      f8 fs g |
      gs8 a cs |
    }
    d16( c! bf a g f |
    e16 f32 g  f16[ e d cs] |
    d16)( f g f e d |
    e16 a, a' g f e |
    f16 d g f e d |
    
    \barNumberCheck 57
    e16 a, a' g f e |
    f16 d g f e d |
    e8-.) cs4->( |
    d8-.) bf-. d-. |
    \voiceOne e4.( |
    \oneVoice d8-.) bf-. d-. |
    <d e>8( cs-.) e-. |
    \addStaccato {
      f8 fs g |
      
      \barNumberCheck 65
      gs8 a cs |
    }
    d16( c! bf a g f |
    e16 f32 g  f16[ e d cs] |
    \voiceOne d16)( e f4~ |
    f8 e16 d cs e |
    d16)-\slurShapeF ( e f4~ |
    f8 e16 d cs e |
    \oneVoice  \csBracket d16)-\slurShapeG (\arpeggio e f4~ |
    
    \barNumberCheck 73
    f8 g16 f e g |
    \csBracket d16)(\arpeggio e f4~ |
    f8 g16 f e g |
    f16 g a cs, d f |
    e16 g f e d cs) |
    d'16( a f d a f |
    bf16 d,~ d8 cs) |
    d4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    a''16( fs d a fs d) |
    r4 <a' fs'>8-. |
    <bf g'>8( <c a'>) <d bf'>-. |
    r4 <a fs'>8-. |
    <bf g'>8( <c a'>) <d bf'>-. |
    \acciaccatura { c'8 } bf( a) g-. |
    fs16-\slurShapeH ( g a g f ef |
    d8) d16( bf c a) |
    
    \barNumberCheck 89
    g8(\prall fs) g-. |
    a8-. d16( bf c a) |
    g8(\prall fs) g-. |
    a4 r8 |
    bf8(\prall a) bf-. |
    a4 r8 |
    bf8(\prall a) bf-. |
    a16-\slurShapeI ( d a fs d a |
    
    \barNumberCheck 97
    fs16 r \staffDown \hideNoteHead d,4) |
    \staffUp \voiceOne <d''' f>8( e d) |
    <d f>8( e d) |
    \oneVoice <d gs b d>4. |
    cs'16( b a gs a e |
    cs16 a e cs) r8 |
    R4. |
    \voiceOne <bf' g'>4. |
    
    \barNumberCheck 105
    q4. |
    q4. |
    \oneVoice f'16( e d cs d a |
    f16 d a f) r8 |
    R4. |
    r8 <f' d'>8(^\p <a f'>) |
    r8 <f d'>( <a f'>) |
    r8 <f d'>( <a f'>) |
    
    \barNumberCheck 113
    r8 <f d'>( <a f'>) |
    r8 <af f'>( <g ef'>) |
    <f d'>8-. <ef c'>-. <d b'>-. |
    r8 <ef c'>(^\p <g ef'>) |
    r8 <ef c'>( <g ef'>) |
    r8 <ef c'>( <g ef'>) |
    r8 <ef c'>( <g ef'>) |
    r8 ef'( <fs, d'>) |
    
    \barNumberCheck 121
    <ef c'>8-. <d bf'>-. <c a'>-. |
    r8 <a' fs'>( <bf g'>) |
    r8 <c a'>( <d bf'>) |
    r8 <a fs'>( <bf g'>) |
    r8 <c a'>( <d bf'>) |
    r8 <g, e'>( <af f'>) |
    r8 <bf g'>( <c af'>) |
    r8 <g e'>( <af f'>) |
    
    \barNumberCheck 129
    r8 <bf g'>( <c af'>) |
    r8 <gf' a!>( <ef bf'>) |
    r8 <df bf'>( <c a'>) |
    r8 <gf' a>( <ef bf'>) |
    r8 <df bf'>( <c a'>) |
    r8 \voiceOne bf'( <e, g!>) |
    \oneVoice r8 \voiceOne c'( <f, a>) |
    \oneVoice r8 \voiceOne bf( <e, g>) |
    
    \barNumberCheck 137
    \oneVoice c'16( bf a g f ef! |
    d16) ef32( f ef16 d c bf |
    a16 g f ef d c |
    d16) ef32( f  ef16[ d c bf)] |
    a8.(-\tag layout \prallprall -\tag midi \prall g16 f8) |
    r16 f'( g f a f |
    bf16 f c' f, d' f, |
    c'16 f, d' f, ef' f, |
    
    \barNumberCheck 145
    d'16 f, c' f, bf f |
    f'4 ef8) |
    \addStaccato {
      d8 c bf |
      a8 bf c |
      bf8 c d |
    }
    c16( f, f' ef d c |
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    
    \barNumberCheck 153
    d16 bf ef d c bf |
    c8-.) a4( |
    bf8) g-. bf-. |
    \voiceOne c4.( |
    \oneVoice bf8) g-. bf-. |
    <bf c>8( a-.) c-. |
    \addStaccato {
      d8 bf ef |
      f8 g a |
    }
    
    \barNumberCheck 161
    bf16( a g f ef d |
    c16 d32 ef d16 c bf a |
    d16)-\slurShapeL ( bf ef d c bf |
    c16 f, f' ef d c |
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    d16 bf ef d c bf |
    c8-.) a4( |
    
    \barNumberCheck 169
    bf8) g-. bf-. |
    \voiceOne c4.( |
    \oneVoice bf8) g-. bf-. |
    <bf c>8( a-.) c-. |
    \addStaccato {
      d8 bf ef |
      f8 g a |
    }
    bf16-\slurShapeM ( a g f ef d |
    c16 d32 ef d16 c bf a |
    
    \barNumberCheck 177
    bf8-.) bf'16( a g f |
    \voiceOne g8 f ef |
    \oneVoice <bf d>8-.) bf'16( a g f |
    \voiceOne g8 f ef |
    \oneVoice <bf d>8-.) d4( |
    \csBracket bf8)\arpeggio g'4( |
    f8-.) d4( |
    \csBracket bf8)\arpeggio g'4( |
    
    \barNumberCheck 185
    f16 ef d c bf d |
    c16) d32( ef d16 c bf a |
    bf16 a g f ef d |
    c16) d32( ef d16 c bf a |
    bf4.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*6 |
    \voiceFour f'4. |
    c'8-. d16 bf c a |
    
    \barNumberCheck 9
    bf16 g a f g e |
    s4.*7 |
    
    \barNumberCheck 17
    s4. |
    <fs a>4. |
    <fs a>4. |
    s4.*4 |
    <gs b>4. |
    
    \barNumberCheck 25
    <gs b>4. |
    s4.*7 |
    
    \barNumberCheck 33
    s4.*8 |
    
    \barNumberCheck 41
    s4.*6 |
    d'8( cs4) |
    s4. |
    
    \barNumberCheck 49
    s4.*8 |
    
    \barNumberCheck 57
    s4.*4 |
    d8( cs4) |
    s4.*3 |
    
    \barNumberCheck 65
    s4.*3 |
    d8.( c16 bf a |
    bf16 g~ g8 a) |
    d8.( c!16 bf a |
    bf16 g~ g8 a) |
    s4. |
    
    \barNumberCheck 73
    s4.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4.*16 |
    
    \barNumberCheck 97
    s8 \oneVoice r r\fermata |
    \voiceFour <gs b>4. |
    <gs b>4. |
    s4.*4 |
    e'8( d cs) |
    
    \barNumberCheck 105
    e8( d cs) |
    e8( d cs) |
    s4.*6 |
    
    \barNumberCheck 113
    s4.*16 |
    
    \barNumberCheck 129
    s4.*5 |
    s8 c4 |
    s8 c4 |
    s8 c4 |
    
    \barNumberCheck 137
    s4.*16 |
    
    \barNumberCheck 153
    s4.*3 |
    bf8( a4) |
    s4.*4 |
    
    \barNumberCheck 161
    s4.*8 |
    
    \barNumberCheck 169
    s4. |
    bf8( a4) |
    s4.*6 |
    
    \barNumberCheck 177
    s4. |
    g'16 ef d c bf a |
    s4. |
    g'16 ef d c bf a |
    s4.*4 |
    
    \barNumberCheck 185
    s4.*5 |
  }
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s4.*8 |
    
    \barNumberCheck 9
    s4.*3 |
    \voiceThree f8 f'-. ef( |
    d8-.) c-. bf-. |
    a8( f') ef-. |
    d8-. c-. bf-. |
    a8 s4 |
    
    \barNumberCheck 17
    s4. |
    <a c>4.\arpeggio |
    <a c>4.\arpeggio |
    <c d>4. |
    s4.*3 |
    <b \parenthesize d>4.\arpeggio |
    
    \barNumberCheck 25
    <b \parenthesize d>4.\arpeggio |
    <d e>4. |
    s4.*3 |
    f8-\slurShapeB ( e d |
    \hideNoteHead a4) s8 |
    f'8( e d |
    
    \barNumberCheck 33
    cs8 d e |
    d8 c! bf) |
    s4.*6 |
    
    \barNumberCheck 41
    s4. |
    \osp #'(-0.5 . 0) d4.(~ |
    d4 cs8-.) |
    d4. |
    s4.*4 |
    
    \barNumberCheck 49
    s4.*5 |
    \osp #'(-0.5 . 0) d4.(~ |
    d4 cs8-.) |
    \osp #'(-0.5 . 0) d4.(~ |
    
    \barNumberCheck 57
    d4 cs8-.) |
    d4. |
    s4.*6 |
    
    \barNumberCheck 65
    s4.*7 |
    \csBracket f4.~\arpeggio |
    
    \barNumberCheck 73
    f8 \csBracket e16(\arpeggio d cs e |
    \csBracket f4.)~\arpeggio |
    f8 \csBracket e16(\arpeggio d cs e |
    \oneVoice d8 e f |
    g8 a-.) a,-. |
    s4.*3 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4. |
    \voiceThree c!8( bf) a-. |
    bf8( a) g-. |
    c8( bf) a-. |
    bf8( a) g-. |
    s4.*2 |
    \osp #'(2 . 2) d8( d'4) |
    
    \barNumberCheck 89
    ef8( d) ef-. |
    s4. |
    ef8( d) ef-. |
    s4. |
    % upper voice under lower
    \voiceTwo d,4. |
    s4. |
    d4. |
    s4. |
    
    \barNumberCheck 97
    s4. |
    \voiceThree <b' \parenthesize d>4.\arpeggio |
    <b \parenthesize d>4.\arpeggio |
    <d e>4. |
    s4.*3 |
    g8( f e) |
    
    \barNumberCheck 105
    g8( f e) |
    g8( f e) |
    s4.*6 |
    
    \barNumberCheck 113
    s4.*24 |
    
    \barNumberCheck 137
    s4.*5 |
    \osp #'(-0.5 . 0) f,4( ef'8-.) |
    d8( c bf |
    a8 g f |
    
    \barNumberCheck 145
    bf8 a g) |
    s4.*5 |
    bf4.(~ |
    bf4 a8) |
    
    \barNumberCheck 153
    bf4. |
    s4.*7 |
    
    \barNumberCheck 161
    s4.*2 |
    bf4.(~ |
    bf4 a8) |
    bf4.(~ |
    bf4 a8) |
    bf4. |
    s4. |
    
    \barNumberCheck 169
    s4.*8 |
    
    \barNumberCheck 177
    s4.*5 |
    \csBracket g'4.\arpeggio |
    s4. |
    \csBracket g4.\arpeggio |
    
    \barNumberCheck 185
    s4.*5 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4.*2 |
    bf8-. f-. d-. |
    bf8-. r r |
    R4. |
    r8 f''16( d ef c |
    bf8-.)\prall a-. bf-. |
    f4. |
    
    \barNumberCheck 9
    f4 r8 |
    r8 f'16( d ef c |
    d16 bf c a bf g |
    \voiceTwo f4.) |
    f4. |
    f4. |
    f4. |
    f4. |
    
    \barNumberCheck 17
    \oneVoice r16 f( c a f8-.) |
    \voiceTwo <c' g'>-.\arpeggio d( ef) |
    <c g'>-.\arpeggio d( ef) |
    fs8( g fs) |
    \oneVoice g4.~ |
    g4 g16( d |
    g,4.) |
    \voiceTwo <d' a'>8-.\arpeggio e( f) |
    
    \barNumberCheck 25
    <d a'>8-.\arpeggio e( f) |
    gs8( a gs) |
    \oneVoice a4.~ |
    a4 a16( e |
    a,4) <a' g'>8-. |
    \voiceTwo a4. |
    \oneVoice a4 <a g'>8-. |
    \voiceTwo a4. |
    
    \barNumberCheck 33
    a4. |
    a4 r8 |
    \oneVoice r16 a-\slurShapeD ( bf a cs a |
    d16-. a e'-. a, f'-. a, |
    e'16 a, bf a cs-. a |
    d16-. a e'-. a, f'-. a, |
    e'16-. a, f'-. a, g'-. a, |
    f'16-. a, e'-. a, d-. a |
    
    \barNumberCheck 41
    cs4 a8) |
    \voiceTwo d8( bf g |
    a4.) |
    d8( bf g) |
    \oneVoice a16-\slurShapeE ( e' a g f e |
    f16 d g f e d |
    e16 a, a' g f e |
    f16 d g f e d |
    
    \barNumberCheck 49
    e16 a, a' g f e |
    d16 c bf a g f |
    e16 d cs bf a g |
    f4) f'8-. |
    g8( a a,) |
    \voiceTwo d'8( bf g |
    a4.) |
    d8( bf g |
    
    \barNumberCheck 57
    a4.) |
    d8( bf g) |
    \oneVoice a16-\slurShapeE ( e' a g f e |
    f16 d g f e d |
    e16 a, a' g f e |
    f16 d g f e d |
    e16 a, a' g f e |
    d16 c bf a g f |
    
    \barNumberCheck 65
    e16 d cs bf a g |
    f4) f'8-. |
    g8( a a,) |
    <d d'>4. |
    g4 a8-. |
    <d, d'>4. |
    g4 a8-. |
    \voiceTwo d8.( c!16 bf a |
    
    \barNumberCheck 73
    bf16 g \csBracket a4)\arpeggio |
    d8.( c!16 bf a |
    bf16 g \csBracket a4)\arpeggio |
    s4.*2 |
    \oneVoice d,8( e f |
    g8 a-.) a,-. |
    <d, d'>4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    d'4. |
    \voiceTwo d4. |
    d4. |
    d4. |
    d4. |
    \oneVoice <d cs'>4. |
    <d d'>4. |
    \voiceTwo d4. |
    
    \barNumberCheck 89
    d4. |
    \oneVoice <d d'>4. |
    \voiceTwo d4. |
    \oneVoice <d d'>8-. d'16( bf c a |
    % lower voice over upper
    \voiceThree g8 fs) g-. |
    \oneVoice <d fs>8-. d'16( bf c a |
    % lower voice over upper
    \voiceThree g8 fs) g-. |
    \oneVoice <d \parenthesize fs>4. |
    
    \barNumberCheck 97
    r16 d d,4->\fermata |
    \voiceTwo <d' a'>8-.\arpeggio e( f) |
    <d a'>8-.\arpeggio e( f) |
    gs8( a gs) |
    \oneVoice a4.~ |
    a4 a16( e |
    a,4.) |
    \voiceTwo a'4. |
    
    \barNumberCheck 105
    a4. |
    a4. |
    \oneVoice d,4.~ |
    \parenthesize d4 d16( a |
    d,4.) |
    d''4.(\f |
    c4. |
    b4. |
    
    \barNumberCheck 113
    a4. |
    g4. g,4.) |
    c'4.(\f |
    bf!4. |
    a4. |
    g4. |
    fs4. |
    
    \barNumberCheck 121
    d4.) |
    <c' d fs>4. |
    <bf d g>4. |
    <c d fs>4. |
    <bf d g>4. |
    <bf c e>4. |
    <af c f>4. |
    <bf c e>4. |
    
    \barNumberCheck 129
    <af c f>4. |
    <gf bf ef!>4. |
    <f c' f>4. |
    <gf bf ef>4. |
    <f c' f>4. |
    <e g! bf c>4. |
    <f a c>4. |
    <e g bf c>4. |
    
    \barNumberCheck 137
    f8( g a |
    bf8) g( ef |
    f8 g a |
    bf8) g-\slurShapeJ ( ef |
    f,4.) |
    \voiceTwo f'4. |
    f4. |
    f4. |
    
    \barNumberCheck 145
    f4. |
    \oneVoice r16 f( g f a f |
    bf16-. f c'-. f, d'-. f, |
    c'16-. f, d'-. f, ef'-. f, |
    d'16-. f, c'-. f,  bf-. f |
    a4 f8) |
    \voiceTwo bf8( g ef |
    f4.) |
    
    \barNumberCheck 153
    bf8( g ef) |
    \oneVoice f16-\slurShapeK ( c' f ef d c |
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    bf16 a g f ef d |
    c16 bf a g f ef |
    
    \barNumberCheck 161
    d4) d'8-. |
    ef8( f f,) |
    \voiceTwo bf'8( g ef |
    f4.) |
    bf8( g ef |
    f4.) |
    bf8( g ef) |
    \oneVoice f16-\slurShapeK ( c' f ef d c |
    
    \barNumberCheck 169
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    d16 bf ef d c bf |
    c16 f, f' ef d c |
    bf16 a g f ef d |
    c16 bf a g f ef |
    d4) d'8-. |
    ef8( f f, |
    
    \barNumberCheck 177
    bf4) d8-. |
    ef4( f8 |
    bf,4) d8-. |
    ef4( f8 |
    bf,8) bf''16_( a g f |
    \voiceTwo g16 ef d c bf a |
    \oneVoice bf8) bf'16_( a g f |
    \voiceTwo g16 ef d c bf a |
    
    \barNumberCheck 185
    \oneVoice bf8 c d |
    ef8) f( f,) |
    bf,8( c d |
    ef8) f( f, |
    bf4.) |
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
    s4.\f |
    s4.\dim |
    s4. |
    s8\p\< s8. s16\! |
    s8\f s4\p |
    s8 s8.-\tweak Y-offset #1 \< s16\! |
    s8-\tweak X-offset #0.5 -\tweak Y-offset #1 \f s4\p |
    s4. |
    
    \barNumberCheck 9
    s4. |
    s4 s8-\tweak Y-offset #-1.5 -\tag layout \sf -\tag midi \mf |
    s4.-\tweak Y-offset #-1.5 \p |
    s4 s8-\tag layout \sf -\tag midi \mf |
    s4.\p |
    s8\> s4\! |
    s4. |
    s4.-\tweak Y-offset #-2 \cresc |
    
    \barNumberCheck 17
    s4 s8-\tag layout \sf -\tag midi \mf |
    s4.\f |
    s4.*6 |
    
    \barNumberCheck 25
    s4.*4 |
    s16 s8.-\tweak Y-offset #-1.5 \p \tag layout { s8\sf }
      \tag midi { s16\mf s\p } |
    s4.\p |
    s4 \tag layout { s8\sf } \tag midi { s16\mf s\p } |
    s4.\p |
    
    \barNumberCheck 33
    s8.\< s16\! s8\> |
    s4 s16 s\! |
    s4\f s8\p |
    s4. |
    s8-\tweak X-offset #-1.5 -\tag layout \sf -\tag midi \mf \> s4\! |
    s4.*3 |
    
    \barNumberCheck 41
    s4. |
    s8\f s4\p |
    s4. |
    s8\f s4\p |
    s8 s4-\tag layout \sf -\tag midi \mf \> |
    s4.\p |
    s8\f s4\> |
    s4.-\tweak X-offset #0.5 \p |
    
    \barNumberCheck 49
    s8-\tweak X-offset #-1 -\tag layout \sf -\tag midi \mf \> s16\p s8.\cresc |
    s4.*2 |
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    s8\f s4\p |
    s4. |
    s8\f s4\p |
    
    \barNumberCheck 57
    s4. |
    s8-\tweak Y-offset #-2 \f s4-\tweak Y-offset #-2 \p |
    s8 s4-\tag layout \sf -\tag midi \mf \> |
    s4.\p |
    s4.\f |
    s4. |
    s8-\tag layout \sf -\tag midi \mf \> s16\p s8.\cresc |
    s4. |
    
    \barNumberCheck 65
    s4. |
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    s8.\f s\p |
    s4. |
    s8.\f s\p |
    s4. |
    s4.-\tweak Y-offset #1 \f |
    
    \barNumberCheck 73
    s4.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4.\mf |
    s4\f\> s8\p |
    s4\f\> s8\p |
    s4\f\> s8\p |
    s4\f\> s8\! |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 89
    \tag layout { s4.\sf } \tag midi { s8\ff s4\f } |
    s4. |
    \tag layout { s4.\sf } \tag midi { s8\ff s4\f } |
    s4. |
    \tag layout { s4.\sf } \tag midi { s8\ff s4\f } |
    s4. |
    \tag layout { s4.\sf } \tag midi { s8\ff s4\f } |
    s4.-\tweak Y-offset #-2 \f |
    
    \barNumberCheck 97
    s4.*16 |
    
    \barNumberCheck 113
    s4.|
    s8 s\tag layout \sf -\tag midi \mf \> s8\! |
    s4.\p |
    s4.*4 |
    s8 s-\tag layout \sf -\tag midi \mf \> s8\! |
    
    \barNumberCheck 121
    s4.\p |
    s4.-\tweak Y-offset #1 \mf |
    s4.*6 |
    
    \barNumberCheck 129
    s4.*2 |
    s8 s-\tag layout \sf -\tag midi \f \> s8\! |
    s4. |
    s8 s-\tag layout \sf -\tag midi \f \> s8\! |
    s4.\mf |
    s4.*2 |
    
    \barNumberCheck 137
    s4.*2 |
    s4.-\tweak Y-offset #0.5 \cresc |
    s4. |
    s4.\f |
    s4.-\tweak Y-offset #2 \p |
    s4.*2 |
    
    \barNumberCheck 145
    s4. |
    s4-\tweak Y-offset #2 \f s8-\tweak Y-offset #2 \p |
    s4.*4 |
    s8\f s4\p |
    s4. |
    
    \barNumberCheck 153
    s8\f s4\p |
    s8 s4-\tag layout \sf -\tag midi \mf \> |
    s4.\p |
    s4.-\tag layout \sf -\tag midi \mf \> | |
    s4.-\tweak X-offset #0.5 \p |
    s8-\tweak X-offset #-1.25 -\tag layout \sf -\tag midi \mf \> 
      s16\p s8.\cresc |
    s4.*2 |
    
    \barNumberCheck 161
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    s8\f s4\p |
    s4. 
    s8\f s4\p |
    s4. |
    s8\f s4\p |
    s8 s4-\tag layout \sf -\tag midi \mf \> |
    
    \barNumberCheck 169
    s4.\p |
    s4.-\tag layout \sf -\tag midi \mf \> | |
    s4.-\tweak X-offset #0.5 \p |
    s8-\tweak X-offset #-1.25 -\tag layout \sf -\tag midi \mf \> s16\p 
      s8.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 177
    s8 s4\f |
    s4. |
    s8 s4\p |
    s4. |
    s8 s4-\tweak Y-offset #2 \cresc |
    s4.*3 |
    
    \barNumberCheck 185
    s4.\f |
    s4.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 92
    s4.*72 |
    
    \barNumberCheck 73
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 84 s8 \tempo 4. = 76 s \tempo 4. = 69 s |
    \tempo 4. = 63 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 92
    \barNumberCheck 81
    s4.*16 |
    
    \barNumberCheck 97
    s8 \tempo 4. = 40 s4 |
    \tempo 4. = 92
    s4.*7 |
    
    \barNumberCheck 105
    s4.*80 |
    
    \barNumberCheck 185
    s4.*3 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 84 s8 \tempo 4. = 76 s \tempo 4. = 69 s |
          \tempo 4. = 63 s4. |
        }
        {
          \tempo 4. = 80 s8 \tempo 4. = 69 s \tempo 4. = 60 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*8 \break
  s4.*8 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \pageBreak
  
  % page 4
  s4.*8 \break
  s4.*8 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 5
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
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
  \layout {
    \context {
      \PianoStaff
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }
  }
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
