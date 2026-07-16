%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C♯ minor"
  opus   = "K.246"
  source = "https://ks15.imslp.org/files/imglnks/usimg/9/94/IMSLP914447-PMLP506106-E4488_6-8-Scarlatti_-_Keyboard_Sonatas,_L.259-271.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (-0.2 . 0) (-0.2 . 0))
                        ((0.3 . 0) (0.3 . 1) (0 . -1) (-0.3 . -3))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 1.8) (0 . 1.5) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeF = \shape #'((0 . -0.5) (0 . 1) (0 . 0) (0 . -1)) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (3 . -5) (0 . 6)) \etc
slurShapeH = \shape #'(
                        ((0 . 1.5) (0 . 1.5) (0 . 1.5) (0 . 1.5))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 2))
                        ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . -2) (0 . 2.5)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . -3.2)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . -2.5)) \etc
slurShapeL = \shape #'(
                        ((0 . 1.8) (0 . 1.5) (0 . 0.5) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . -1.5) (0 . 1.5) (0 . -0.5) (-0.2 . 0.2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'((0 . 2) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeP = \shape #'(
                        ((0 . 2) (0 . 1.5) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -1.7) (0 . -1.5) (0 . -1.5) (0 . -1.5))
                      ) \etc
slurShapeR = \shape #'((0 . 0) (3 . 0) (0 . 0) (0 . 0)) \etc

\defineBarLine "!!" #'(#f #f #t)

%
% Music
%

global = {
  \time 2/2
  \key cs \minor
  \set Staff.printKeyCancellation = ##f
  \set Score.extraNatural = ##f
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \partial 4 gs''8( fs |
    e8 ds cs bs  cs gs cs ds |
    e4 ds) r4 s |
    s2. \voiceOne a'4->(~ |
    a8 gs cs,[ e]  fs a gs fs |
    e ds cs4) \oneVoice r8 gs'( a cs, |
    bs8 cs ds4)  r8 gs( a cs, |
    bs8 cs ds4)  r8 fs( gs b,! |
    a8 e' fs a,  gs a b cs |
    
    \barNumberCheck 9
    ds8 e fs4)  r8 b-\slurShapeB ( cs e, |
    ds8 e fs4)  r8 b-\slurShapeC ( cs e, |
    ds8) as'( b fs  gs ds e as, |
    b8 fs gs ds  e b cs as |
    b4) \voiceOne \appoggiatura { <as' as'>8 } <b b'>4~  b'8 b( a gs |
    fs4) \appoggiatura { <as, as'>8 } <b b'>4~  b'8 b( a gs) |
    <ds fs>8( a' gs fs  \oneVoice <gs b> <fs a> <e gs> <ds fs> |
    \voiceOne gs8 a b gs  fs e fs gs |
    
    \barNumberCheck 17
    a8 b cs a \bar "!!" \key af \major af! g! af bf |
    cf8 bf cf af  \oneVoice g af bf ef, |
    df8 cf bf af  g4) \appoggiatura { d'8 } ef4(~ |
    ef8 af, g af) \appoggiatura { af8 } bf4 \appoggiatura { d8 } ef4(~ |
    ef8 af, g af  bf df cf bf |
    % upper voice under lower
    \voiceFour cf8 af) bf( g  af4 gf) |
    \oneVoice cf8( bf) bf( af) \appoggiatura { af } g!4. \voiceOne bf'8( |
    cf8 af g af)  af( bf bf,) bf'( |
    
    \barNumberCheck 25
    cf8 af g af) s2 |
    s2 bf4-\slurShapeE ( af~ |
    af8 bf af g \oneVoice af) df,-\slurShapeF ( ef ff |
    ef8 df cf bf  cf ef ff bf, |
    \voiceOne ef4 s \oneVoice af,8) df,( ef ff |
    ef8 df cf bf  cf ef ff df) |
    \voiceOne ef8( af) df,( g) \oneVoice <af, af'>4->
  }
  \repeat volta 2 {
    \key cs \minor
    \osp #'(0 . -0.5) ds'8( cs |
    bs8 cs ds4  e4. ds8 |
    
    \barNumberCheck 33
    cs8 ds e4  ds4. cs8 |
    \voiceOne bs8 cs ds4  e4. ds8 |
    \oneVoice cs8 b! a gs  fs8) fs'4( e8 |
    ds8 cs b a  fs as b fs |
    e8-\insideSlur \prall ds e fs  ds4) \appoggiatura { as'8 } \voiceOne
      \osp #'(1 . 0) b4(~ |
    b4 a!8 gs  fs4) \appoggiatura { \once \slurDown as8 } \osp #'(1 . 0)
      b4(~ |
    b4 a!8 gs  fs4) b(~ |
    b8 d c4~  c8 a gs a |
    
    \barNumberCheck 41
    \oneVoice <gs b>8 c d c~  c a gs a |
    b4-.) s2. |
    \voiceOne a'8( gs fs e  ds cs b4) |
    \oneVoice b'8( a gs fs  e ds e fs |
    ds4) \voiceOne \appoggiatura { <as as'>8 } b'4~  b8 a4->-\slurShapeL (
      gs8 |
    fs4) \appoggiatura { <as, as'>8 } b'4~  b8 a4->( gs8 |
    fs4) b4-\slurShapeO (~  b8 a gs fs |
    \oneVoice es4) \voiceOne \appoggiatura { <bs bs'>8 } cs'4~  cs8 b4->( a8 |
    
    \barNumberCheck 49
    gs4) \appoggiatura { <bs, bs'>8 } cs'4~  cs8 b4->-\slurShapeP ( a8 |
    \oneVoice <es gs>8) <gs b>( <fs a> <es gs>  <fs a> <e gs> <ds fs> <cs e> |
    <bs ds>4) \appoggiatura { fss'8 } gs4(~  gs8 cs, bs cs |
    % third beat, css in the source
    \appoggiatura { css8 } ds4) \appoggiatura { fss8 } gs4(~  gs8 cs, bs cs |
    % third beat, css in the source
    \appoggiatura { css8 } ds4) r8 <ds, bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    <gs ds'>4-- r8 <ds bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    s2. \voiceOne \osp #'(-0.5 . 0) gs'4->(~ |
    gs8 fs) fs( e) \oneVoice \acciaccatura { fs } e( ds) \acciaccatura { e }
      ds( cs |
    
    \barNumberCheck 57
    bs4) r8 <ds bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    <bs gs'>4 r8 <ds bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    <bs gs'>4 r8 <ds, bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    <bs gs'>4 r8 <ds bs'>(  <e cs'>) <ds bs'>4( <e cs'>8) |
    % upper voice under lower
    <gs ds'>-. \voiceFour fs'( e ds  e cs ds bs |
    \oneVoice cs8-.) fs( gs a  gs fs e ds |
    \voiceOne e4. ds8~  ds cs4 bs8 |
    \oneVoice cs8) \osp #'(0 . -0.5) fs,^( gs a  gs fs e ds |
    
    \barNumberCheck 65
    \voiceOne e4. ds8~  ds cs4 bs8) |
    \oneVoice \appoggiatura { <fs bs>8 } <e cs'>2.
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \partial 4 s4 |
    s1 |
    s2. gs'4_( |
    e4 gs \voiceFour cs8 e ds cs |
    bs4 cs~ cs bs |
    cs4) s2. |
    s1*3 |
    
    \barNumberCheck 9
    s1*4 |
    s4 \appoggiatura { \hideNoteHead as8 } \hideNoteHead b4~ b ds8( e |
    ds4) \appoggiatura { \hideNoteHead as8 } \hideNoteHead b4~ b ds8( e) |
    b2 s |
    e2. ds8( es |
    
    \barNumberCheck 17
    fs2) \key af \major r4 f!8( g! |
    ef2) s |
    s1*3 |
    % lower voice over upper
    s4 \voiceOne ef(~  ef8 df) df( cf) |
    s2.. \voiceFour bf8 |
    cf2 r4 r8 bf( |
    
    \barNumberCheck 25
    cf2) \oneVoice af'8( bf bf,) bf'_( |
    % second beat, gf in source, but g in urtext (see also left hand part)
    \voiceFour cf af g ff  ef df cf bf |
    cf4) s2. |
    s1 |
    cf8 af bf g s2 |
    s1 |
    cf,4 bf s4
  }
  \repeat volta 2 {
    \key cs \minor s4 |
    s1 |
    
    \barNumberCheck 33
    s1 |
    gs'2. e4 |
    s1*3 |
    ds8( e ds e  ds4) r |
    ds8( e ds e  ds4) r |
    e2 s |
    
    \barNumberCheck 41
    s1 |
    s4 \oneVoice e'(~  e8 d cs! b |
    \voiceFour a4) s2. |
    s1 |
    s4 \appoggiatura { \hideNoteHead as8 } b4~  b4 ds8-\slurShapeM ( e |
    ds4) \appoggiatura { \hideNoteHead as8 } b4~  b4 ds8( e |
    ds4) b2. |
    s4 \appoggiatura { \hideNoteHead bs8 } cs4~  cs es8( fs |
    
    \barNumberCheck 49
    es4) \appoggiatura { \hideNoteHead bs8 } cs4~  cs es8-\slurShapeQ ( fs |
    \hideNoteHead es8) s2.. |
    s1*4 |
    <gs, ds'>8^. fs'( e ds  e cs ds bs |
    cs4) b! s2 |
    
    \barNumberCheck 57
    s1*4 |
    % lower voice over upper
    s2 \voiceOne gs'2-> |
    s1 |
    \voiceFour e8( gs, a!4 gs fs) |
    s1 |
    
    \barNumberCheck 65
    \osp #'(0 . 0.5) e8( gs, a!4 gs fs) |
    s2.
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
    \partial 4 s4 |
    s1*24 |
    
    \barNumberCheck 25
    s1*6 |
    s2.
  }
  \repeat volta 2 {
    s4 |
    s1 |
    
    \barNumberCheck 33
    s1 |
    r4 s2. |
    s1 |
    s2. \voiceThree b4-\slurShapeH (~ |
    b4 as) s2 |
    s1*3 |
    
    \barNumberCheck 41
    s1 |
    e8-\slurShapeJ ( b' e d  \oneVoice cs! b a gs |
    % upper voice under lower
    \voiceTwo fs e ds! cs b2) |
    s2 \voiceThree \osp #'(1 . 1) cs4( as') |
    s1*2 |
    % upper voice under lower
    \voiceTwo b,4.( cs8 d2 |
    \hideNoteHead cs8) s2.. |
    
    \barNumberCheck 49
    s1*8 |
    
    \barNumberCheck 57
    s1*6 |
    s4 \voiceThree \hideNoteHead \osp #'(-1.5 . 0) fs'( gs fs) |
    s1 |
    
    \barNumberCheck 65
    s4 \hideNoteHead fs,( e ds) |
    s2.
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \partial 4 r4 |
    R1 |
    r4 \clef treble gs'8( fs  e ds cs bs |
    cs8 gs cs ds e4 fs)^(~ |
    <fs gs>4) <e gs>( <ds fs>2 |
    cs4.) ds8(  e cs fs a |
    gs4.) fs8(  e cs fs a |
    gs4.) fs8_(  e ds cs e |
    fs8 e ds b  e fs gs a |
    
    \barNumberCheck 9
    b4.) a8_(  gs e a cs |
    b4.) a8_(  gs e a cs |
    b4) \clef bass b,-. b-. b-. |
    \addStaccato { b4 b, b b | }
    b8-\slurShapeD ( fs' b a!  gs b fs e |
    b8 fs' b a!  gs b fs e |
    b4) e8( b  b'4-.) b,-. |
    \addStaccato {
      r4 <e, e'> <b b'>2 |
      
      \barNumberCheck 17
      r4 <fs' fs'> \key af \major <df df'>2 |
      r4 <af' af'> <ef ef'> ef'' |
    }
    ff8( ef df ff  ef,) bf'( ef df! |
    cf8) cf( bf af  g) ef( ef' df! |
    cf8) cf( bf af  g ef af df, |
    ef4-.) ef'( ff ef |
    df8 ef ff df  ef,) bf'( ef df |
    cf8) cf( bf af  g) ef( ef' df |
    
    \barNumberCheck 25
    cf8) cf( bf af  g) ef( ef' df |
    cf8) cf( bf af  g ef af df, |
    ef4-.) ef'-. ff,8-. ff'( ef df |
    g8 f! ef g  af4-.) df,-. |
    ef4-. ef,-.  r8 ff( ef df |
    g8 f! ef g  af4-.) df,-. |
    ef4-. ef,-. af->
  }
  \repeat volta 2 {
    \key cs \minor r4 |
    r4 \clef treble gs''8-\slurShapeG _( fs  e fs gs4 |
    
    \barNumberCheck 33
    a4. gs8  fs gs a4 |
    \voiceUp \hideNoteHead gs4) \staffDown \oneVoice \clef bass gs,8( fs
      e cs cs' b! |
    a8 gs fs e  ds b b'4~ |
    b8 a gs fs e4) \voiceTwo ds( |
    cs2 \oneVoice b8)-\slurShapeI ( fs' b a! |
    gs8 b fs e  b fs' b a! |
    gs8 b fs e  b4) r |
    c2 <f d'>_( |
    
    \barNumberCheck 41
    <e b' e>2) <f d'>_( |
    \voiceTwo e2) s |
    % lower voice over upper
    s2 \voiceThree b8-\slurShapeK ( fs' b a |
    \oneVoice gs8 fs e ds \voiceTwo cs2)( |
    \oneVoice b8)-\slurShapeA ( fs' b a!  gs b fs e |
    b8 fs' b a!  gs b fs e |
    % lower voice over upper
    \voiceThree b8 fs' b4) s2 |
    \oneVoice cs,8-\slurShapeN ( gs' cs b!  a cs gs fs |
    
    \barNumberCheck 49
    cs8 gs' cs b!  a cs gs fs |
    cs8 gs' cs cs,  fs gs a fs |
    gs8) ds'( gs fs!  e) e( ds cs |
    bs8) gs( gs' fs!  e) e( ds cs) |
    \stemDown gs,8( ds' gs fs  e) e( ds cs |
    bs8) gs( gs' fs  e) \osp #'(-0.5 . -0.5) e( ds cs |
    \stemNeutral bs8 gs cs fs  gs4-.) gs,-. |
    a'4-. gs'-\slurShapeR (  fs8 gs a fs |
    
    \barNumberCheck 57
    gs,8) ds'( gs fs  e) e( ds cs |
    gs8) ds'( gs fs  e) e( ds cs) |
    \stemDown gs,8( ds' gs fs  e) e( ds cs |
    gs8) ds'( gs fs  e) e( ds cs |
    \stemNeutral bs8 gs cs fs  gs4-.) gs,-. |
    a8-. a'( gs fs  bs as gs bs |
    cs4-.) <fs, fs'>_( \voiceTwo gs2) |
    \oneVoice r8 a( gs fs  bs, as gs bs |
    
    \barNumberCheck 65
    cs4-.) <fs, fs'>_( \voiceTwo gs2) |
    \oneVoice <cs, cs'>2.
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
    \partial 4 s4\p |
    s1 |
    s4\> s2.-\tag midi \pp \! |
    s2. s4-\tweak Y-offset #-2 \mf |
    s1 |
    s4.\> s8\p s2 |
    s1\cresc |
    s1 |
    s1\f |
    
    \barNumberCheck 9
    s4. s8\p s2 |
    s1\cresc |
    s1\f |
    s1*2 |
    s4 \grace { s8-\tweak Y-offset #1 \p } s2 s8\< s8\! |
    s1\f |
    s1 |
    
    \barNumberCheck 17
    s2 %{af major%} s |
    s1*2 |
    s8 s8\p s2.\cresc |
    s1 |
    s4 s2.\mf |
    s2.. s8\f |
    s2.. s8\p |
    
    \barNumberCheck 25
    s2.. s8\f |
    s1 |
    s2 s8 s4.\p |
    s1\cresc |
    s2 s8 s4.-\tweak Y-offset #-3 \f |
    s1 |
    s2.
  }
  \repeat volta 2 {
    % cs minor
    s4\p |
    s4 s4.\< s8\> s s\! |
    
    \barNumberCheck 33
    s2 s4.\< s8-\tweak X-offset #-1.2 \mf |
    s1*4 |
    s2. \grace { s8\p } s4 |
    s2. s4-\tweak extra-offset #'(0 . -1) \mf |
    s1 |
    
    \barNumberCheck 41
    s1 |
    s4 s2.\cresc |
    s1-\tweak X-offset #0.5 \f |
    s1*2 |
    s4 \grace { s8\p } s4 s8 s4\< s8\! |
    s4 s2.\f |
    s1 |
    
    \barNumberCheck 49
    s4 \grace { s8\p } s4 s8 s4.\< |
    s1-\tweak Y-offset #-1.5 \f |
    s4 \grace { s8\mf } s2. |
    s4 \grace { s8\p } s2. |
    s4. s8-\tweak Y-offset #-2 \cresc s2 |
    s1 |
    s2.\mf s4\f |
    s1 |
    
    \barNumberCheck 57
    s1 |
    s8 s2..-\tweak Y-offset #1 \p |
    s4. s8\cresc s2 |
    s1 |
    s2\mf s\f |
    s1*3 |
    
    \barNumberCheck 65
    s1 |
    s2.
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 96
    \partial 4 s4 |
    s1*24 |
    
    \barNumberCheck 25
    s1*6 |
    \set Score.tempoHideNote = ##t
    \tempo 2 = 88 s4 \tempo 2 = 80 s \tempo 2 = 66 s
  }
  \repeat volta 2 {
    \tempo 2 = 96
    s4 |
    s1 |
    
    \barNumberCheck 33
    s1*32 |
    
    \barNumberCheck 65
    \tag layout { s1 | s2. }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 88 s4 \tempo 2 = 80 s \tempo 2 = 72 s |
          \tempo 2 = 66 s2.
        }
        {
          s4 \tempo 2 = 84 s4 \tempo 2 = 72 s \tempo 2 = 63 s |
          \tempo 2 = 56 s2.
          }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4 s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 2
  s1*4 \break
  s1*4 s2. \break
  s4 s1*5 \break
  s1*5 \break
  s1*4 \pageBreak
  
  % page 3
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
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
