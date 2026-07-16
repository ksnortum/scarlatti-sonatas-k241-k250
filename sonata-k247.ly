%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C♯ minor"
  opus   = "K.247"
  source = "https://s9.imslp.org/files/imglnks/usimg/b/bd/IMSLP914453-PMLP506204-E4487_41-44-Scarlatti_-_Keyboard_Sonatas,_L.246-258.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . -1) (-2 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 0) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.2) (0 . 0.2) (0 . 0.2) (0 . 0.2))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . -1) (0 . 0.5) (0 . 0.7) (0 . -1.5)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (2 . 3) (0 . 3) (0 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeL = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeN = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeO = \shape #'(
                        ((0 . -0.5) (2 . 1) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (-2 . -1) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . 3))
                      ) \etc
slurShapeS = \shape #'((0 . 0) (2 . 3) (0 . 3) (0 . 0)) \etc
slurShapeT = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0.5) (0 . 0.5) (0 . 0))
                      ) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0.2) (0 . 0.2) (0 . 0))
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                     ) \etc
tieShapeB = \shape #'((0 . 0) (0 . -0.2) (0 . -0.2) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key cs \minor
  \set Staff.printKeyCancellation = ##f
  \set Score.extraNatural = ##f
  \beamThirtySeconds.38
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \osp #'(-2 . 0) cs''8( gs' e |
    \appoggiatura { ds16 } cs8. bs16 cs ds |
    \voiceOne e8. ds16 cs8~ |
    cs8. bs16 cs8) |
    \oneVoice fs,16-\slurShapeB ( ds' e gs, a fs' |
    gs16 cs, ds bs' cs gs |
    a16 cs, ds a gs cs |
    fs,16 bs cs a gs ds' |
    
    \barNumberCheck 9
    e16[ cs gs e)] \appoggiatura { fs'32 } \osp #'(0 . -1) fs16.(\trill
      e64 fs |
    gs16[ ds bs gs] ds bs |
    gs4.)-\tag layout _\prallprall -\tag midi \prall |
    r16 ds'-\slurShapeC ( ds'4-\tieShapeA ~ |
    ds16 cs b as gs fss |
    gs16) ds( ds'4~ |
    ds16 cs b as gs fss |
    gs16 as b cs ds es |
    
    \barNumberCheck 17
    fs16 cs as fs fs'8~ |
    fs16 e! ds cs b as |
    b16 cs ds8. es16 |
    fs16 gs as4~ |
    as16 b) \acciaccatura { as8 } gs32( fs es8 fs16) |
    r16 b \acciaccatura { as8 } gs32( fs es8 fs16) |
    r16 gs \acciaccatura { fs8 } es32( ds css8 ds16) |
    r16 gs \acciaccatura { fs8 } es32( ds css8 ds16) |
    
    \barNumberCheck 25
    r16 e \acciaccatura { ds8 } cs32( b as8 b16) |
    r16 e \acciaccatura { ds8 } cs32( b as8 b16) |
    r16 cs \acciaccatura { b8 } as32( gs fss8 gs16) |
    r16 cs \acciaccatura { b8 } as32([ gs fss16 gs as] |
    b16 bs cs ds e fss |
    gs16)[ ds-\slurShapeG \( e fss,] \grace { gs32( } 
      gs16.)-\insideSlur \trill fss64 gs\) |
    \appoggiatura { gs16 } as4. |
    \grace { cs32( } cs16.)(\trill bs64 cs  ds8. e16) |
    
    \barNumberCheck 33
    \grace { cs32( } cs16.)(\trill bs64 cs  ds8. e16) |
    \grace { as,32( } as16.)(\trill gs64 as  b8. cs16) |
    \grace { as32( } as16.)(\trill gs64 as  b8. cs16 |
    ds16 gs,) gs-\slurShapeH ( fss gs ds' |
    e16 cs b as gs fss) |
    \appoggiatura { fss8 } gs4. |
    \graceSpacing \grace { cs32( } cs16.)(\trill bs64 cs  as'8. gs16) |
    \grace { cs,32( } cs16.)(\trill bs64 cs  as'8. gs16) |
    
    \barNumberCheck 41
    \grace { as,32( } as16.)(\trill gs64 as  b16) as'8( gs16) |
    \grace { as,32( } as16.)(\trill gs64 as  b16) as'8( gs16~ |
    gs16 fss32 es  ds16) fss-\slurShapeI ( gs ds |
    % upper voice under lower
    \voiceFour e16 cs b as gs fss) |
    \oneVoice r16^\aTempo gs'32-\slurShapeJ ( as  b as gs fss  gs fs e ds |
    cs32 e ds cs  b cs ds e  ds cs b as |
    b32 cs ds e  ds cs b as  gs fs e ds |
    cs32 e ds cs  b cs ds cs  b as gs fss) |
    
    \barNumberCheck 49
    \appoggiatura { fss8 } gs4. |
  }
  \repeat volta 2 {
    r16 gs'(\noBeam ds'8. cs16~ |
    cs16 bs32 cs  ds16) gs,8( fs16) |
    r16 gs(\noBeam ds'8. cs16~ |
    cs16 b!32 as b8) b(~ |
    b16 as32 b cs8) b(~ |
    b16 as32 b cs8) \osp #'(-1.5 . 1) b(-\tieShapeB _~ |
    \bar "||"
    \key f \minor
    b!16 bf32 a bf16) a \voiceOne f'8~\noBeam |
    
    \barNumberCheck 57
    f4. |
    f4. |
    f8 \oneVoice \appoggiatura { bf,16 } c4 |
    r16 f \acciaccatura { ef8 } df32( c b8 c16) |
    r16 f \acciaccatura { ef8 } df32( c b8 c16) |
    r16 df \acciaccatura { c8 } bf32-\slurShapeK ( af g8 af16) |
    r16 df \acciaccatura { c8 } bf32-\slurShapeK ( af g8 af16) |
    r16 bf \acciaccatura { af8 } g32-\slurShapeL ( f e8 f16) |
    
    \barNumberCheck 65
    r16 bf \acciaccatura { af8 } g32-\slurShapeL ( f e8 f16) |
    r16 gf \acciaccatura { f8 } ef32-\slurShapeM ( df c8 df16) |
    r16 gf \acciaccatura { f8 } ef32\( df c8 df16~ |
    df16 ef f8 \grace { g!32( } \afterGrace 15/16 g8)\trill { f32 g } |
    af32\)-\slurShapeN ( ef af c  ef af, c ef  af c, ef af |
    c32 af ef c c' af ef c  af ef c ef |
    af,4.)-\tag layout _\prallprall -\tag midi \prall |
    \bar "||"
    \key cs \minor
    r16 gs'-\slurShapeO ( gs'4~ |
    
    \barNumberCheck 73
    gs16 fs e ds cs bs |
    cs16) gs( gs'4~ |
    gs16 fs e ds cs bs |
    cs16 gs) cs'4(~ |
    cs16 b a gs fs es |
    fs16) cs-\slurShapeP ( cs'4~ |
    cs16 b a gs fs es |
    fs16 cs') \acciaccatura { b8 } a32( gs fss8 gs16) |
    
    \barNumberCheck 81
    r16 \osp #'(-1 . 0) a( \acciaccatura { gs8 } fs!32 e ds8 e16) |
    r16 \osp #'(-1 . 0) fs( \acciaccatura { e8 } ds32 cs bs8 cs16) |
    r16 ds \acciaccatura { cs8 } bs32-\slurShapeQ ( as gs16)  a( gs32 a |
    gs16)\noBeam e'( ds bs cs) gs'-- |
    \appoggiatura { b32 } \tuplet 6/4 { a16\( gs32 fs e ds } cs8
      \grace { bs32( } \afterGrace 15/16 bs8)\trill { as64 bs\) } |
    \appoggiatura { bs8*1/4 } cs4. |
    \grace { fs,32( } fs16.)(\trill es64 fs  ds'8. cs16) |
    \grace { fs,32( } fs16.)(\trill es64 fs  ds'8. cs16) |
    
    \barNumberCheck 89
    \grace { bs32( } bs16.)(\trill as64 bs  gs'8. a!16) |
    \grace { bs,32( } bs16.)(\trill as64 bs  gs'8. a!16) |
    \grace { ds,32( } ds16.)(\trill cs64 ds  bs'8. cs16) |
    \grace { ds,32( } ds16.)(\trill cs64 ds  bs'8. cs16~ |
    cs16 bs32 as  gs16) bs-\slurShapeS ( cs gs |
    % upper voice under lower
    \voiceFour a16 fs e ds cs bs) |
    \oneVoice r16^\aTempo e32( fs  gs a gs fs  e ds cs b! |
    a32 cs b a  gs fs e ds  cs bs cs ds |
    
    \barNumberCheck 97
    e32 fs gs a  gs fs e ds  cs b! a gs |
    a32 b cs ds  gs,16 cs fs, bs) |
    \appoggiatura { bs8 } cs4. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*2 |
    \voiceFour e''16( cs gs8. fs16 |
    e16 cs ds8. e16 |
    \hideNoteHead fs16) s16 s4 |
    s4.*3 |
    
    \barNumberCheck 9
    s4.*32 |
    
    \barNumberCheck 41
    s4.*3 |
    % lower voice over upper
    \voiceOne r8 ds'4 |
    s4.*4 |
    
    \barNumberCheck 49
    s4. |
  }
  \repeat volta 2 {
    s4.*6 |
    \key f \minor
    s8. \voiceFour \hideNoteHead af16(\noBeam bf c |
    
    \barNumberCheck 57
    df16\prall c32 bf  c16) a( bf c |
    df16\prall c32 bf  c16) a( bf c |
    df16\prall c32 bf) s4 |
    s4.*5 |
    
    \barNumberCheck 65
    s4.*7 |
    \key cs \minor
    s4. |
    
    \barNumberCheck 73
    s4.*16 |
    
    \barNumberCheck 89
    s4.*5 |
    % lower voice over upper
    \voiceOne r8 gs'4 |
    s4.*2 |
    
    \barNumberCheck 97
    s4.*3 |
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
    \voiceThree b8. b16( as8 |
    gs8.) cs16( b as |
    b8.) b16( as8 |
    gs8.) cs16( b as |
    \hideNoteHead b8.) \hideNoteHead as16( s8 |
    
    \barNumberCheck 17
    as8. b16 cs8 |
    \hideNoteHead ds4) s8 |
    s4.*2 |
    s8. \clef treble ds'16( cs8 |
    ds8.) ds16-\slurShapeF ( cs8 |
    b8.) b16( as8 |
    b8.) b16( as8 |
    
    \barNumberCheck 25
    gs8.) gs16( fs8 |
    gs8.) gs16( fs8 |
    e8.)\noBeam \clef bass e16( ds8 |
    \hideNoteHead e8.) s |
    s4.*4 |
    
    \barNumberCheck 33
    s4.*16 |
    
    \barNumberCheck 49
    s4. |
  }
  \repeat volta 2 {
    s4.*2 |
    s8. \hideNoteHead ds16( s8  |
    ds8.) cs16( ds e |
    fs8.) e16( ds b |
    cs8.) e16( ds b |
    \key f \minor
    df8.) c16( df ef |
    
    \barNumberCheck 57
    f8.) ef16( df c |
    f8.) ef16( df c |
    f8) s4 |
    \clef treble af8. af16( g8 |
    af8.) af16( g8 |
    f8.) f16( ef!8 |
    f8.) f16( ef8 |
    df8.)\noBeam df16( c8 |
    
    \barNumberCheck 65
    df8.) df16( c8 |
    bf8.) \osp #'(0 . -2) bf16( af8 |
    \hideNoteHead bf8.) s |
    s4.*4 |
    \key cs \minor
    e8. e16( ds8 |
    
    \barNumberCheck 73
    cs8.) fs16( e ds |
    e8.) e16( ds8 |
    cs8.) fs16( e ds |
    \oneVoice <cs e>8.) ds16( es cs |
    \clef treble \voiceThree a'8.) b16( a gs |
    a8.) a16( gs8 |
    a8.) \osp #'(0 . -2) b16( a gs |
    \hideNoteHead fs8) s4 |
    
    \barNumberCheck 81
    s4.*3 |
    fs4. |
    s8 \clef bass e8( ds) |
    s4.*3 |
    
    \barNumberCheck 89
    s4.*8 |
    
    \barNumberCheck 97
    s4. |
    s8 e,( ds) |
    s4. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4. |
    cs'8-\slurShapeA ( gs' e |
    cs8. b!16 a8 |
    gs8. fs16 e8 |
    ds8 cs fs |
    e8 ds cs |
    fs8 b e, |
    ds8 cs bs |
    
    \barNumberCheck 9
    cs8. b!16 a8 |
    gs4.) |
    gs4. |
    \voiceTwo gs'8.-\slurShapeD ( gs16 fss ds |
    e8.) e16( ds8 |
    gs8.) gs16( fss ds |
    e8.) e16( ds8 |
    <gs b>8.) as16 b gs |
    
    \barNumberCheck 17
    \voiceTwo fs8.-\slurShapeE ( gs16 as fs |
    \oneVoice <b ds>4) <cs e>8( |
    <ds fs>16 <cs e> <b ds> <as cs> <gs b>8 |
    <fs as>8. <e gs>16 <ds fs> <cs e> |
    <b ds>8) r16 \clef treble \voiceTwo \osp #'(0 . 1) b''16( as fs |
    b8.) b16( as fs |
    gs8.) \osp #'(0 . 0.5)gs16( fss ds |
    gs8.) gs16( fss ds |
    
    \barNumberCheck 25
    e8.) e16( ds b |
    e8.) e16( ds b |
    cs8.)\noBeam \clef bass cs16( bs gs |
    \oneVoice <cs e>8.) cs16( b! as |
    gs16 fs e ds cs8 |
    b8 cs e |
    ds4.) |
    \clef treble <fss' as>8. q16( <gs b>8) |
    
    \barNumberCheck 33
    <fss as>8. q16( <gs b>8) |
    <ds fss>8. q16( <e gs>8) |
    <ds fss>8. q16( <e gs>8) |
    \clef bass ds8.( cs16 b8 |
    cs8 ds ds, |
    gs4.) |
    \clef treble <fss' as>8. q16( <gs b>8) |
    <fss as>8. q16( <gs b>8) |
    
    \barNumberCheck 41
    <ds fss>8. q16( <e gs>8) |
    <ds fss>8. q16( <e gs>8) |
    \clef bass ds8.( cs16 b8 |
    cs8 \after 16 -\noPriority ^\pocoRit ds ds, |
    gs8 as b |
    cs8 ds) ds,_( |
    gs,8 as b |
    cs8 ds ds, |
    
    \barNumberCheck 49
    gs4.) |
  }
  \repeat volta 2 {
    <gs' ds'>8. q16( <fss e'>8 |
    <gs ds'>8.) q16( <a cs>8) |
    <gs ds'>8. q16 <fss e'>8 |
    \voiceTwo gs4 gs8( |
    fs4.) |
    fs4. |
    \key f \minor
    g4. |
    
    \barNumberCheck 57
    f4. |
    f4. |
    f8 \oneVoice f,4 |
    \clef treble \voiceTwo f''8. f16( e c |
    f8.) f16( e c |
    df8.) df16( c af |
    df8.) df16( c af |
    bf8.)\noBeam \clef bass bf16( af f |
    
    \barNumberCheck 65
    bf8.) bf16( af f |
    gf8.) gf16( f df |
    \oneVoice <gf bf>8.) q16( <f af> <ef gf> |
    <df f>16 <c ef> <bf df>8) q_( |
    <af af'>4.) |
    q4. |
    af4. |
    \key cs \minor
    \voiceTwo cs'8. cs16( bs gs |
    
    \barNumberCheck 73
    a8.) a16( gs8 |
    cs8.) cs16( bs gs |
    a8.) a16( gs8 |
    \hideNoteHead cs8.) s |
    \clef treble fs4 cs8( |
    fs8.) fs16( es cs |
    fs4) cs8 |
    \oneVoice fs8 fs'( e! |
    
    \barNumberCheck 81
    ds4) \osp #'(-2 . 0) cs8_( |
    <fs, a>4 <e gs>8 |
    <ds fs>4) <cs fs>8-\slurShapeR _( |
    \voiceTwo bs8 gs a |
    \clef bass <fs cs' ds>8) <gs cs>4 |
    \oneVoice <cs, cs'>4. |
    <bs' ds>8. q16( <cs e!>8) |
    <bs ds>8. q16( <cs e!>8) |
    
    \barNumberCheck 89
    <gs ds'>8. q16( <fs cs'>8) |
    <gs ds'>8. q16( <fs cs'>8) |
    <gs ds'>8. q16( <a e'>8) |
    <gs ds'>8. q16( <a e'>8) |
    gs8.-\slurShapeT ( fs16 e8 |
    \stemDown fs8 \after 16 ^\pocoRit gs gs, |
    cs8 ds e |
    fs8 gs gs, |
    
    \barNumberCheck 97
    cs8 ds e |
    \stemNeutral <fs, fs'>8) \voiceTwo gs4 |
    \oneVoice <cs, cs'>4. |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\mf |
    s4.*3 |
    s4\< s16 s\! |
    s4.*2 |
    s4-\tweak Y-offset #1 \< s16 s\! |
    
    \barNumberCheck 9
    s4 s8\f |
    s4.*2 |
    s4.-\tweak Y-offset #1 \mf |
    s4. |
    s16 s\p s4 |
    s4. |
    s4\< s16 s\! |
    
    \barNumberCheck 17
    s4.\mf |
    s4. |
    s4.\< |
    s8 s4\f |
    s4. |
    s16 s\p s4 |
    s16 s\f s4 |
    s16 s\p s4 |
    
    \barNumberCheck 25
    s16 s\f s4 |
    s16 s\p s4 |
    \override DynamicLineSpanner.Y-offset = #-5
    s16 s-\tweak Y-offset #-1 \f s4 |
    s16 s8\p s8.\cresc |
    s4. |
    s4.\f |
    \grace { s16\> } s4.\! |
    \grace { s32\f } s8 s8.\> s16\! |
    
    \barNumberCheck 33
    \grace { s32\p } s4. |
    \grace { s32-\tweak Y-offset #0 \mf } s4. |
    \grace { s32-\tweak Y-offset #0 \p } s4. |
    s8. s-\tweak Y-offset #1.5 \< |
    s4.\! |
    \grace { s8-\tweak extra-offset #'(0 . 1) \> } s4.\! |
    \grace { s32\f } s4. |
    \grace { s32\p } s4. |
    
    \barNumberCheck 41
    \grace { s32\mf } s4. |
    \grace { s32\p } s4 s16 s\mf |
    s4. |
    s8 s8.\> s16\! |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 49
    s4. |
  }
  \repeat volta 2 {
    s4.\p |
    s16 s8\< s8\> s16\! |
    s4. |
    s8. s8-\tweak Y-offset #2 \< s16\! |
    s4.-\tweak Y-offset #1.5 \mf |
    s16 s\p s4 |
    % f minor
    s16 s\mf s4 |
    
    \barNumberCheck 57
    s4.*2 |
    s8 \grace { s16\> } s4\! |
    s16 s\f s4 |
    s16 s\p s4 |
    s16 s\f s4 |
    s16 s\p s4 |
    s16 s-\tweak Y-offset #-2.5 \f s4 |
    
    \barNumberCheck 65
    s16 s\p s4 |
    s16 s\f s4 |
    s16 s8-\tweak Y-offset #-1.5 \p s8.-\tweak Y-offset #-2 \cresc |
    s4.*2 |
    s4.\f |
    s4. |
    % cs minor
    s4.\mf |
    
    \barNumberCheck 73
    s4. |
    s16 s-\tweak extra-offset #'(0 . 0.5) \p s4 |
    s4. |
    s8 s4-\tweak extra-offset #'(0 . -1) \mf |
    s4. |
    s16 s-\tweak extra-offset #'(0 . -1) \p s4 |
    s4. |
    
    s8-\tweak extra-offset #'(0 . 2) \> \grace { s8-\tweak extra-offset #'(0 . 2) \mf } s4 |
    
    \barNumberCheck 81
    s4.*6 |
    \grace { s32-\tweak X-offset #0.2 \mf } s4. |
    \grace { s32-\tweak X-offset #0.3 \p } s4. |
    
    \barNumberCheck 89
    \grace { s32\f } s4. |
    \grace { s32\p } s4. |
    \grace { s32-\tweak X-offset #0.2 -\tweak Y-offset #-1 \f } s4. |
    s4.*2 |
    s8 s8.\> s16\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 97
    s4.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 8 = 144
    s4.*40 |
    
    \barNumberCheck 41
    s4.*3 |
    \set Score.tempoHideNote = ##t
    \tempo 8 = 132 s8 \tempo 8 = 120 s \tempo 8 = 112 s |
    \tempo 8 = 144
    s4.*3 |
    \tempo 8 = 132 s8 \tempo 8 = 120 s \tempo 8 = 112 s |
    
    \barNumberCheck 49
    \tempo 8 = 104 s4. |
  }
  \repeat volta 2 {
    \tempo 8 = 144
    s4.*7 |
    
    \barNumberCheck 57
    s4.*32 |
    
    \barNumberCheck 89
    s4.*5 |
    \tempo 8 = 132 s8 \tempo 8 = 120 s \tempo 8 = 112 s |
    \tempo 8 = 144
    s4.*2 |
    
    \barNumberCheck 97
    s4. |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 8 = 132 s8 \tempo 8 = 120 s \tempo 8 = 112 s |
          \tempo 8 = 104 s4. |
        }
        {
          \tempo 8 = 126 s8 \tempo 8 = 112 s \tempo 8 = 100 s |
          \tempo 8 = 80 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*5 \break
  s4.*4 \pageBreak
  
  % page 2
  s4.*5 \break
  \grace { s32 } s4.*5 \break
  s4.*5 \break
  \grace { s32 } s4.*4 \break
  s4.*4 \pageBreak
  
  % page 3
  s4.*5 \break
  s4.*4 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \pageBreak
  
  % page 4
  s4.*5 \break
  s4.*5 \break
  s4.*6 \break
  \grace { s32 } s4.*5 \break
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
