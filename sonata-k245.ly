%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B major"
  opus   = "K.245"
  source = "https://ks15.imslp.org/files/imglnks/usimg/2/24/IMSLP914088-PMLP505916-E4550_63-66-Scarlatti_-_Keyboard_Sonatas,_L.436-450.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . -1) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . -0.5) (0 . 0.8) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 0) (0 . 1.8) (0 . -10.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 2.7) (0 . 1) (0 . -0.5) (0 . 0))
                        ((0 . 0.2) (0 . -1) (0 . 1.5) (0 . 3.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.2) (0 . 1) (0 . 1) (0 . -1))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . -1) (0 . 0.5) (0 . 1) (0 . 0))
                        ((0 . 1) (0 . 0.5) (0 . 0.5) (0 . 0.2))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . -1.2)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1.5))
                      ) \etc
slurShapeM = \shape #'((0 . 0) (0 . 0) (4 . 7) (0 . -10)) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (2.6 . 0.7))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeQ = \shape #'(
                        ((0 . 0) (-0.5 . 0.4) (0 . 0.9) (0 . 1))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2))
                      ) \etc

%
% Music
%

global = {
  \time 6/8
  \key b \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    b'8-\slurShapeA ( ds b  ds fs ds |
    b'8 fs ds  b ds fs |
    gs8 e cs \stemDown as fs e' |
    ds8 fs ds  b ds fs |
    gs8 e cs  as fs e' |
    ds4.) fs( |
    ds4. fs) |
    e8-\slurShapeB ( fs gs~  gs fs e |
    
    \barNumberCheck 9
    fs4. ds) |
    e8-\slurShapeC ( fs gs~  gs fs e |
    fs4.~ fs8) fs8( cs |
    ds8 b ds  es cs es |
    fs8 cs as  fs fs' cs |
    ds8 b ds  es cs es |
    fs8 cs as  \stemNeutral fs) r r |
    b8( cs ds~  ds cs b |
    
    \barNumberCheck 17
    as8 b cs~ cs4.) |
    b8( cs ds~  ds cs b |
    as8 b cs)  r fs( as) |
    as( gs) gs-.  gs( fs) fs-. |
    fs8( es) es-.  es( ds) ds-. |
    ds8( cs) cs-.  cs( bs) bs-. |
    cs4.\prall r8 cs( b! |
    as8 b cs  ds cs b |
    
    \barNumberCheck 25
    as8 b cs)  r cs-\slurShapeD ( bs |
    as bs cs  ds cs bs |
    as-\insideSlur \prall ^\trillSharp gss as  ds cs bs |
    as8) as( b!  cs b as |
    gs\prall fss gs  cs b as |
    gs8) gs( as  b as gs |
    fs8\prall es fs  b as gs |
    fs8\prall es fs)  gs(\prall fs gs) |
    
    \barNumberCheck 33
    as8(\prall gs as)  bs(\prall as bs) |
    cs(\prall bs cs)  ds(\prall ^\trillSharp cs ds) |
    es8(\prall ds es)  fs(\prall es fs) |
    gs8(\prall fs gs)  as4-\slurShapeE ( bs8 |
    cs8 gs es  cs gs es |
    cs gs es r4 r8 |
    << 
      { \staffDown \hideNoteHead cs,4.) } 
      \new Voice { r4 r8 } 
    >>
    \staffUp r8 \osp #'(0 . -0.5) cs''''( b! |
    as8 cs as  fs as fs |
    
    \barNumberCheck 41
    ds8 fs ds  b fs b |
    gs8 ds' cs  b as gs |
    as8 cs as  fs) r r |
    r4 r8 fs'4.~\prall |
    fs4. gs~\prall |
    gs4. as\prall |
    b8( gs es  cs es b' |
    <fs as>8 <es gs> <fs as>  <gs b> <fs as> <es gs> |
    
    \barNumberCheck 49
    \override Parentheses.font-size = #-3
    <\parenthesize fs as>8) cs'-\slurShapeG ( as  fs as fs |
    ds8 fs ds  b ds b |
    gs8 ds' cs  b as gs |
    as8 cs as  fs) r r |
    r4 r8 fs'4.~\prall |
    fs4. gs~\prall |
    gs4. as\prall |
    \osp #'(0 . -0.5) b8( gs es  cs es b' |
    
    \barNumberCheck 57
    <fs as>8 <es gs> <fs as>  <gs b> <fs as> <es gs> |
    <fs as>8 <es gs> <fs as>  <gs b> <fs as> <es gs> |
    <fs as>8 <es gs> <fs as>  <gs b> <fs as> <es gs> |
    cs' <gs b> <fs as>)  <es gs>( fs gs |
    fs4.)-\tag layout \prallprall -\tag midi \prall r4 r8 |
  }
  \repeat volta 2 {
    fs,8( as fs  as cs as |
    b8 fs ds'  cs fs, as |
    b8 fs fs')  \acciaccatura { fs } e-\slurShapeH ( ds cs |
    
    \barNumberCheck 65
    ds8 fs, ds'  cs fs, cs' |
    bs8 gs e'  ds as! bs |
    cs8 gs e'  ds as bs |
    cs8 gs) gs'-\slurShapeI (  fs e ds |
    e8 gs e  cs e cs |
    a8 cs a  fs a fs |
    ds8 a' gs  fs e ds |
    e8 gs e  cs) r r |
    
    \barNumberCheck 73
    r4 r8 e'4.~-\tag layout \prallprall -\tag midi \prall |
    e4. fs~-\tag layout \prallprall -\tag midi \prall |
    fs4. fss\prall |
    gs8-\slurShapeJ ( ds bs  gs ds' fs! |
    <cs e>8 <bs ds> <cs e>  <ds fs> <cs e> <bs ds> |
    cs8)( d cs  d b es |
    fs8 a, cs  gs' b, cs |
    a'8 a, cs  g' g, c |
    
    \barNumberCheck 81
    fs8 fs, b  \stemDown e e, a |
    e'8 g, b  ds fs, a |
    e'8 g, b fs' as,! b |
    g'8 g, b  g' g, b |
    g'8 g, cs  g' g, d' |
    g8 g, e' g g, d' |
    g8 g, cs  g' g, b |
    g' g, as!  g' g, b |
    
    \barNumberCheck 89
    g' g, cs  g' g, d' |
    e8 g fs  e d cs |
    d8 fs e  d cs b |
    cs8 d e) \acciaccatura { e } d-\slurShapeM ( cs b |
    cs8 fs cs  as! cs as |
    \stemNeutral fs8 cs' as  fs cs as |
    << 
      { \staffDown \hideNoteHead fs,4.) } 
      \new Voice { r4 r8 } 
    >>
    \staffUp r8 fs'''-\slurShapeN ( e |
    ds8 fs ds  b ds b |
    
    \barNumberCheck 97
    gs8 b gs  e gs e |
    cs8 gs' fs  e ds cs |
    ds8 fs ds  b8) r r |
    r4 r8 gs''4.~-\tag layout \prallprall -\tag midi \prall |
    gs4. as~-\tag layout \prallprall -\tag midi \prall |
    as4. b-\tag layout \prallprall -\tag midi \prall |
    cs8_( as gs  fs as e |
    << 
      { \voiceFour ds8 e fs  e ds cs) | } 
      \new Voice { \voiceOne b'4.(~ b4 as8) | } 
    >>
    
    \barNumberCheck 105
    \oneVoice ds,8-\slurShapeP ( fs ds  b ds b |
    gs8 b gs  e gs e |
    cs8 gs' fs  e ds cs |
    ds8 fs ds  b8) r r |
    r4 r8 gs''4.~-\tag layout \prallprall -\tag midi \prall |
    gs4. as~-\tag layout \prallprall -\tag midi \prall |
    as4. b-\tag layout \prallprall -\tag midi \prall |
    cs8_( as gs  fs cs' e, |
    
    \barNumberCheck 113
    << 
      { 
        \voiceFour ds8 e fs  e ds cs |
        ds8 e fs  e ds cs |
        ds8 e fs  e ds cs) |
      } 
      \new Voice {  
        \voiceOne b'4.~ b4 as8-\slurShapeQ ( |
        b4.~ b4) \osp #'(0.5 . 0) as8( |
        b4.~ b4 as8) |
      } 
    >>
    \oneVoice <ds, fs>8( <cs e> <b ds>  <cs e> <b ds> <as cs> |
    <ds fs>8 <cs e> <b ds>  <cs e> <b ds> <as cs> |
    <ds fs>8 <cs e> <b ds>)  cs8(\prall b as) |
    \appoggiatura { as8-> } b4. r4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \osp #'(2.5 . 0) b,4.( b') |
    <b ds>4. q |
    <b cs e>4. q |
    <b ds fs>4. <b ds> |
    <b cs e>4. q |
    \clef treble b8( ds b  ds fs ds |
    b'8 fs ds  b ds fs |
    gs8 e cs  as fs e' |
    
    \barNumberCheck 9
    ds8 fs ds  b ds fs |
    gs8 e cs  as fs e' |
    ds8 cs b as4. |
    b4.)\clef bass gs( |
    fs4. as |
    b4. gs |
    fs4.~ fs8) fs'( cs |
    ds8 b ds  es cs es |
    
    \barNumberCheck 17
    fs8 cs as  fs fs' cs |
    ds8 b ds  es cs es |
    fs4.) \clef treble <fs as>( |
    <es gs>4. <ds fs> |
    <cs es>4.) <fs as>( |
    <es gs>4. <ds fs> |
    <cs es>4.) es( |
    fs4. es |
    
    \barNumberCheck 25
    fs4. es |
    fs4.) <ds fs gss>( |
    \override Parentheses.font-size = #-3
    <cs es>4.) <\parenthesize bs ds gss>( |
    <cs es>4.) <cs e! \parenthesize fss>( |
    <b ds>4.) <as cs fss>( |
    <b ds>4.) \clef bass q( |
    <as cs>4. <gs b> |
    <as cs>4.) es( |
    
    \barNumberCheck 33
    fs4. ds' |
    cs4. bs |
    b!4. as |
    es4. fs8 es ds |
    cs4.) r4 r8 |
    r4 r8  cs gs es |
    cs4. r4 r8 |
    \clef treble \osp #'(-0.5 . 0.5) fs''4.( as |
    
    \barNumberCheck 41
    b4. gs |
    es4. cs |
    fs,4.) r8 cs''( as |
    fs8 as fs  ds fs ds |
    b8 ds b \clef bass gs b gs |
    es8 fs es  \stemDown cs es cs) |
    \stemNeutral cs,4.~ cs4 \osp #'(3 . 0) cs'8( |
    fs4 b8 cs4) cs,8-. |
    
    \barNumberCheck 49
    \clef treble fs'4.-\slurShapeF ( as |
    b4. gs |
    es4. cs |
    fs,4.) r8 cs''( as |
    fs8 as fs  ds fs ds |
    b8 ds b \clef bass gs b gs |
    es8 fs es  \stemDown cs es cs) |
    \stemNeutral cs,4.~ cs4 cs'8( |
    
    \barNumberCheck 57
    fs4 fs,8) \osp #'(0 . 2.5) cs''4( cs,8) |
    fs'4( fs,8) \clef treble \osp #'(0 . 2.5) cs''4( cs,8) |
    \clef bass fs4( fs,8) \osp #'(0 . 2.5) cs'4( cs,8) |
    \osp #'(0 . 2.5) fs4( fs,8) cs'4( cs,8) |
    <fs fs'>4. r4 r8 |
  }
  \repeat volta 2 {
    fs'4. <fs e'!>( |
    <fs ds'>4. <fs e'> |
    <fs ds'>4.) <fs cs'>( |
    
    \barNumberCheck 65
    b4. a |
    gs4.) <gs fs'>( |
    <gs e'>4. <gs fs'> |
    <gs e'>4. <gs fs'> |
    cs4.) a'( |
    fs4. ds |
    bs4. gs |
    cs4.) r8 \clef treble gs''-\slurShapeK ( e |
    
    \barNumberCheck 73
    cs8 e cs  \stemDown a cs a |
    \stemNeutral fs8 a fs  ds fs ds |
    \clef bass bs8 ds bs  gs bs gs ) |
    gs,4.~ gs4 gs'8( |
    cs4 fs,8 gs4 gs,8) |
    cs'4.( b! |
    a4. gs |
    fs4. e |
    
    \barNumberCheck 81
    d4. c |
    <b b'>4.)-\slurShapeL _( a' |
    g4. fs |
    <e g>4. <d g> |
    <cs g'>4. <b g'> |
    <as! g'>4. <b g'> |
    <cs g'>4. <d g> |
    <e g>4. <d g> |
    
    \barNumberCheck 89
    <cs g'>4. <b g'> |
    as!4. fs |
    b4. d |
    e4. g |
    fs4.) r4 r8 |
    R2. |
    fs,4. r4 r8 |
    b'4.( ds |
    
    \barNumberCheck 97
    e4. cs |
    as4. fs |
    b4.) r8 \clef treble fs''-\slurShapeO ( ds |
    b8 ds b  gs b gs |
    e8 gs e  cs e cs |
    \clef bass as8 cs as  fs as fs) |
    fs,4.~ fs4 \osp #'(0 . 2.5) as'8( |
    b4 e,8 fs4 fs,8) |
    
    \barNumberCheck 105
    b'4.( ds |
    e4. cs |
    as4. fs |
    b4.) r8 \clef treble fs''( ds |
    b8 ds b  gs b gs |
    e8 gs e  cs e cs |
    \clef bass as8 cs as  fs as fs) |
    fs,4.~ fs4 fs'8( |
    
    \barNumberCheck 113
    b4 b,8) fs''4( fs,8) |
    b'4( b,8) fs'4( fs,8) |
    b4( b,8) fs'4( fs,8) |
    <ds ds'>4( <e e'>8 <fs fs'>4 <e e'>8 |
    <ds ds'>4 <e e'>8 <fs fs'>4 <e e'>8) |
    ds'4( e8 fs4 fs,8) |
    <b b'>4.-> r4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\p\< s4 s8\! |
    s8\f s4\p s4. |
    s2.*3 |
    s4.\< s4 s8\! |
    s8\f s4\p s4. |
    s2. |
    
    \barNumberCheck 9
    s2.*3 |
    s4. s\< |
    s4.\> s\! |
    s4. s-\tweak Y-offset #-1 \< |
    s4.-\tweak Y-offset #-1 \> s\! |
    s4. s4\< s8\! |
    
    \barNumberCheck 17
    s4.\> s\! |
    s4. s4\< s8\! |
    s4\> s8\!  s8 s\< s\! |
    s4.\f\> s4 s8\! |
    s4 s2\< |
    s4. s4 s8\! |
    s2.\f |
    s2. |
    
    \barNumberCheck 25
    s4. s\p |
    s2. |
    \override DynamicLineSpanner.Y-offset = #-4.5
    s4\< s8\! s4\> s8\! |
    s2.\cresc |
    s2.*3 |
    s4.\f\> s\p |
    
    \barNumberCheck 33
    s2.\cresc |
    s2.*2 |
    s4. s\f |
    s2.*2 |
    s4. s8 s4-\tweak extra-offset #'(0 . 0.5) \f |
    s8 s4-\tweak Y-offset #1 \p s4.-\tweak Y-offset #1.5 \cresc |
    
    \barNumberCheck 41
    s2.*2 |
    s2.-\tweak extra-offset #'(0 . 0.5) \f |
    s2.*5 |
    
    \barNumberCheck 49
    s2.*3 |
    s4. s8 s4-\tweak extra-offset #'(0 . 0.5) \p |
    s4. s-\tweak extra-offset #'(0 . 1) \cresc |
    s2.*3 |
    
    \barNumberCheck 57
    s2.*2 |
    s2.-\tweak Y-offset #1 \f |
    s2.*2 |
  }
  \repeat volta 2 {
    s2.\p |
    s2. |
    s4. s\mf\> |
    
    \barNumberCheck 65
    s2.\p |
    s2.*2 |
    s4. s\mf\> |
    s4.\p s\cresc |
    s2.*2 |
    s2.-\tweak Y-offset #-1.5 \f |
    
    \barNumberCheck 73
    s2.*5 |
    s8 s4\p\< s4.|
    s4. s4 s8\! |
    s4.\> s\! |
    
    \barNumberCheck 81
    s2.*2 |
    s4. s\< |
    s4. s4 s8\! |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 89
    s2.*6 |
    s4. s8 s4-\tweak Y-offset #4 \f |
    s8 s4\p s4. |
    
    \barNumberCheck 97
    s2.*2 |
    s2.\f |
    s2.*5 |
    
    \barNumberCheck 105
    s2.*3 |
    s4. s8 s4\p |
    s4. s-\tweak Y-offset #1 \cresc |
    s2.*3 |
    
    \barNumberCheck 113
    s2. |
    s2.-\tweak X-offset #-2 \f |
    s2.*5 |
  }
}

pedal = {
  \repeat volta 2 {
    s2.\sd |
    s2.\su |
    s2.*3 |
    s2.-\tweak Y-offset #-2 \sd |
    s2. |
    s2.\su |
    
    \barNumberCheck 9
    s2.*32 |
    
    \barNumberCheck 41
    s2.\sd |
    s2.\su |
    s2.-\tweak Y-offset #-2 \sd |
    s4. s -\tag layout \sd -\tag midi \sud |
    s4. s -\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tweak Y-offset #-1 \su |
    s2. |
    
    \barNumberCheck 49
    s2. |
    s2.\sd |
    s2.\su |
    s2.-\tweak Y-offset #-2 \sd |
    s4. s -\tag layout \sd -\tag midi \sud |
    s4. s -\tag layout \sd -\tag midi \sud |
    s2. |
    s2.\su |
    
    \barNumberCheck 57
    s2.*5 |
  }
  \repeat volta 2 {
    s2.*3 |
    
    \barNumberCheck 65
    s2.*4 |
    s4. s\sd |
    s2. |
    s2.\su |
    s2.\sd |
    
    \barNumberCheck 73
    s4. s -\tweak Y-offset #-0.5 -\tag layout \sd -\tag midi \sud |
    s2.*2 |
    s2.\su |
    s2.*4 |
    
    \barNumberCheck 81
    s2.*8 |
    
    \barNumberCheck 89
    s2.*5 |
    s2.\sd |
    s2.\su |
    s2. |
    
    \barNumberCheck 97
    s2.\sd |
    s2.\su |
    s2.\sd |
    s4. s -\tag layout \sd -\tag midi \sud |
    s4. s -\tweak Y-offset #-0.75 -\tag layout \sd -\tag midi \sud |
    s2. |
    s2.\su |
    s2. |
    
    \barNumberCheck 105
    s2. |
    s2.\sd |
    s2.\su |
    s2.\sd |
    s4. s -\tag layout \sd -\tag midi \sud |
    s4. s -\tag layout \sd -\tag midi \sud |
    s2. |
    s2.\su |
    
    \barNumberCheck 113
    s2.*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 138
    s2.*56 |
    
    \barNumberCheck 57
    s2.*3 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 126 s4. \tempo 4. = 116 s |
    \tempo 4. = 108 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 138
    s2.*3 |
    
    \barNumberCheck 65
    s2.*48 |
    
    \barNumberCheck 113
    s2.*5 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 126 s4. \tempo 4. = 116 s |
          \tempo 4. = 108 s2. |
        }
        {
          \tempo 4. = 120 s4. \tempo 4. = 104 s |
          \tempo 4. = 40 s4. \tempo 4. = 138 s |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*7 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 4
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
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
