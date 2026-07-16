%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in ♭ major"
  opus   = "K.244"
  source = "https://s9.imslp.org/files/imglnks/usimg/a/a8/IMSLP914790-PMLP494619-E4526_9-12-Scarlatti_-_Keyboard_Sonatas,_L.346-362.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.3))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . -1.5) (0 . 0) (0 . 1) (0 . -0.5)) \etc
slurShapeD = \shape #'((0 . -2) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -0.5)) \etc
slurShapeF = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0.5)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeK = \shape #'((0 . -0.5) (0 . 0.5) (0 . 1.5) (0 . -1)) \etc
slurShapeL = \shape #'((0 . -2) (0 . 0) (0 . 1.5) (0 . -1)) \etc
slurShapeM = \shape #'((0 . -1.5) (0 . 0) (0 . 1.5) (0 . -1)) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key b \major
  \set Staff.printKeyCancellation = ##f
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r8 b'( fs' |
    ds8 b as |
    b8) ds( e |
    ds8 b gs' |
    fs ds b) |
    as'8\( b fs |
    \grace { e32( } \afterGrace 15/16 e8)[\trill { ds32 e } ds8\) gs] |
    as,(\prall b) ds-. |
    
    \barNumberCheck 9
    es,(\prall fs) e-. |
    ds8-. fs-. b->^~ |
    b16 as( cs b e8~ |
    e16) ds( fs e gs8~ |
    gs16 fs e ds cs b) |
    \appoggiatura { b16 } as8.-\slurShapeB (\prall gs16 fs8) |
    r16 cs'-\slurShapeC ( as b cs ds |
    cs8-. gs'-. cs,-.) |
    
    \barNumberCheck 17
    r16 cs-\slurShapeC ( as b cs ds |
    cs8-. gs'-. cs,-.) |
    r16 cs-\slurShapeD ( as bs cs ds |
    cs8-. as'-. cs,-.) |
    r16 cs( as bs cs ds |
    cs8-. as'-. cs,-.) |
    r16 es-\slurShapeE ( css ds es fs |
    es8-. b'-. gs-.) |
    
    \barNumberCheck 25
    r16 es-\slurShapeE ( css ds es fs |
    es8-. b'-. gs-.) |
    r16 es( css ds es fs |
    es8-. b'-. gs-.) |
    r16 \osp #'(-0.5 . 0) gs( es fs gs as |
    gs8-. b-. gs-.) |
    r16 \osp #'(-0.5 . 0) a( fs gs a b |
    a8-. cs-. a-.) |
    
    \barNumberCheck 33
    r16 \osp #'(-0.5 . 0) g( e fs g a |
    g8-. b-. g-.) |
    r16 fs-. fs( cs a' gs!) |
    gs16( fs) fs( e) e( d) |
    d16( cs) cs( b) b( a) |
    a16( gs) gs( fs es fs) |
    fs8( es16) r r8 |
    r16 gs(\noBeam a8-.) b-. |
    
    \barNumberCheck 41
    \addStaccato {
      cs8 ds es |
      fs8 es fs |
    }
    gs16( es cs8) r |
    r16 gs(\noBeam a8-.) b-. |
    \addStaccato {
      cs8 ds es |
      fs8 es fs |
    }
    gs16( es cs8) r |
    r16 <as! cs>-. q4~ |
    
    \barNumberCheck 49
    q16 <b ds>-. q4~ |
    << 
      { 
        q16 <b es>-. q8-. \voiceFour as | 
        s4. | 
      } 
      \new Voice { 
        s4 \voiceOne fs'16( cs |
        \oneVoice ds16 b as gs fs es) |
      } 
    >>
    \oneVoice r16 <as cs>-. q4~ |
    q16 <b ds>-. q4~ |
    << 
      { 
        q16 <b es>-. q8 \voiceFour as | 
        s4. |
        \oneVoice fs16 
        
      } 
      \new Voice { 
        s4 \voiceOne \osp #'(0 . -1) fs'16( cs |
        \oneVoice ds16 b as gs fs es |
        \hideNoteHead fs16) 
      } 
    >>
    fs'( as gs) gs( fs |
    
    \barNumberCheck 57
    es16 ds) ds( cs) cs( b) |
    b16( as) as-\slurShapeG _( gs fs gs |
    as16 b as gs fs es |
    fs16) fs'( as gs) gs( fs |
    es16 ds) ds( cs) cs( b) |
    b16( as) as-\slurShapeH ( gs fs gs |
    as16 b as gs fs es |
    fs4.) |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    r8 as8.(-\tag layout \prallprall -\tag midi \prall b16 |
    cs8-. cs-. cs-.) |
    r8 as8.(-\tag layout \prallprall -\tag midi \prall b16 |
    cs8-. cs-. cs-.) |
    \bar "||"
    \key c \major
    r8 d8.(-\tag layout \prallprall -\tag midi \prall ^\trillFlat ef16 |
    f8-. f-. f-.) |
    r8 d8.(-\tag layout \prallprall -\tag midi \prall ^\trillFlat ef16 |
    f8-. f-. f-.) |
    
    \barNumberCheck 73
    % second beat, prallprall is missing in the source
    r8 f8.(-\tag layout \prallprall -\tag midi \prall  g16 |
    af8-. af-. af-.) |
    r8 f8.(-\tag layout \prallprall -\tag midi \prall  g16 |
    af8-. af-. af-.) |
    r8 af8.(-\tag layout \prallprall -\tag midi \prall ^\trillFlat bf16 |
    c8-. c-. c-.) |
    r8 af8.(-\tag layout \prallprall -\tag midi \prall ^\trillFlat bf16 |
    c8-. c-. c-.) |
    
    \barNumberCheck 81
    r8 c,8.(-\tag layout \prallprall -\tag midi \prall d16 |
    ef8-. ef-. ef-.) |
    r8 c8.(-\tag layout \prallprall -\tag midi \prall d16 |
    e!8-. e-. e-.) |
    r8 e8.(-\tag layout \prallprall -\tag midi \prall f16 |
    g8-. g-. g-.) |
    r8 e8.(-\tag layout \prallprall -\tag midi \prall f16 |
    g8-. g-. g-.) |
    
    \barNumberCheck 89
    r8 e8.(-\tag layout \prallprall -\tag midi \prall ^\trillSharp fs16 |
    g8-.) a-. b-. |
    a16( g fs e ds e) |
    \appoggiatura { e8 } ds4. |
    \bar "||"
    \key b \minor
    r16 fs( ds e fs g |
    fs8-. c'-. a-.) |
    r16 fs-\slurShapeJ (ds e fs g |
    e8-. b'-. g-.) |
    
    \barNumberCheck 97
    r16 e-\slurShapeK ( b cs d e |
    d8-. b'-. d,-.) |
    r16 d-\slurShapeL ( b cs d e |
    cs8-. b'-. cs,-.) |
    r16 cs-\slurShapeM ( as b cs d |
    b8-. b'-. b,-.) |
    r16 fs' fs( b) b( a) |
    a16( g) g( fs) fs( e) |
    
    \barNumberCheck 105
    e16( d) d( cs) cs( d) |
    b8( as16) r r8 |
    r16 cs,(\noBeam d8-.) e-. |
    \addStaccato {
      fs8 gs as |
      b8 as b |
    }
    cs16( as fs8) r |
    r16 cs(\noBeam d8-.) e-. |
    \addStaccato {
      fs8 gs as |
      
      \barNumberCheck 113
      b8 as b |
    }
    cs16( as fs8) r |
    \bar "||"
    \key b \major 
    r16 <ds' fs>-. q4~ |
    q16 <e gs>-. q4~ |
    << 
      { 
        q16 <cs as'>-. q8-. \voiceFour ds | 
        s4. |
      } 
      \new Voice { 
        s4 \voiceOne b'16( fs |
        \oneVoice gs16 e ds cs b as) |
      } 
    >>
    \oneVoice r16 <ds fs>-. q4~ |
    q16 <e gs>-. q4~ |
    
    \barNumberCheck 121
    << 
      { 
        q16 <cs as'>-. q8-. \voiceFour ds | 
        s4. |
        \oneVoice b16 b'
      } 
      \new Voice { 
        s4 \voiceOne \osp #'(0 . -2) b16( fs |
        \oneVoice gs16 e ds cs b as |
        s16 \hideNoteHead b')
      } 
    >>
    b( as) as( gs) |
    gs16( fs) fs( e) e( ds) |
    ds16( cs) cs( b) b( as) |
    as16( gs) gs( fs) fs( e) |
    e16( ds) ds( cs b cs |
    ds16 e ds cs b as |
    
    \barNumberCheck 129
    b4.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R4. |
    r8 b( fs' |
    ds8 b as |
    b8) ds( e |
    ds8 b gs' |
    fs ds b |
    as8 b) e-\slurShapeA (~ |
    e8 ds) b(~ |
    
    \barNumberCheck 9
    b8 as) fs-. |
    \addStaccato {
      b8 ds b |
      fs8 as fs |
      b8 ds b |
    }
    e4( es8) |
    fs8( fs,) r |
    \addStaccato {
      \clef treble fs'8( fs fs |
      <es gs>8 q q) |
      
      \barNumberCheck 17
      fs8( fs fs |
      <es gs>8 q q) |
      <fs as>8( fs q |
      <es as>8 q q) |
      <fs as>8( fs q |
      <es as>8 q q) |
      <es gs b>8( q q |
      q8 q q) |
      
      \barNumberCheck 25
      <ds gs b>8( q q |
      q8 q q) |
      <css gs' as>8( q q |
      q8 q q) |
      <cs! gs' b>8( q q|
      q8 q q) |
      <cs fs a>8( q q |
      q8 q q) |
      
      \barNumberCheck 33
      <b e g>8( q q |
      q8 q q) |
      <a cs fs>8( q q |
      q8 q q) |
      \clef bass <b d>( q) <cs, cs'> |
    }
    \mergeDifferentlyDottedOn
    << 
      { \voiceTwo d4.( | \oneVoice <cs cs'>8.) } 
      \new Voice { \voiceThree \osp #'(0 . -2) d8( fs b | \hideNoteHead cs8.) } 
    >>
    cs16-\slurShapeF ( d b |
    \clef treble es16 cs fs cs gs' cs, |
    
    \barNumberCheck 41
    a'16 cs, b' cs, cs' cs, |
    d'16 cs, cs' cs, d' cs,) |
    << 
      { \voiceTwo cs8. \osp #'(0 . 2) cs16( d b | } 
      \new Voice { \voiceThree cs'8 s4 | } 
    >>
    \oneVoice es,16 cs fs cs gs' cs, |
    a'16 cs, b' cs, cs' cs, |
    d'16 cs, cs' cs, d' cs,) |
    << 
      { \voiceTwo cs8. b'16( as! gs | } 
      \new Voice { \voiceThree cs8 s4 | } 
    >>
    \oneVoice fs,8. es16 ds cs |
    
    \barNumberCheck 49
    % second beat, source has a natural, but see measure 53
    \clef bass b16 as gs fs es ds |
    cs16 b as gs fs8-.) |
    b8( cs) cs,-. |
    fs''8.( es16 ds cs |
    b16 as gs fs es ds |
    cs16 b as gs fs8-.) |
    b8( cs) cs,-. |
    fs'8( gs as |
    
    \barNumberCheck 57
    b8 cs) cs,-. |
    fs8( gs as |
    b8 cs) cs,-. |
    fs8( gs as |
    b8 cs) cs,-. |
    fs8( gs as |
    b8 cs) cs,-. |
    fs4. |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    \addStaccato {
      \clef treble fs'8( fs fs |
      <es gs>8 q q) |
      fs8( fs fs |
      <es gs>8 q q) |
      \key c \major
      <f af b>8( q q |
      <ef af b>8 q q) |
      q8( q q |
      <d af' bf>8 q q) |
      
      \barNumberCheck 73
      <df f bf>8( q q |
      <c f af>8 q q) |
      <df f bf>8( q q |
      <c f af>8 q q) |
    }
    <bf df ef g>8 q q |
    <af ef' af>8 q q |
    <bf df ef g>8 q q |
    <af c g'>8 q q |
    
    \barNumberCheck 81
    <af c f>8 q q |
    \clef bass <g c ef>8 q q |
    <af c f>8 q q |
    <g bf e!>8 q q |
    <f a e'>8 <f a d> q |
    <e g d'> <e g cs> q |
    <d g bf>8 q q |
    <cs e g>8 q q |
    
    \barNumberCheck 89
    <b e g>8 q q |
    q8 q q |
    <as e' g>8 q q |
    b8( b') b,-. |
    \key b \minor
    \addStaccato {
      \clef treble b''-\slurShapeI ( b b |
      <a c>8 q q) |
      q8( q q |
      <g b>8 q q) |
      
      \barNumberCheck 97
      q8( g q |
      <fs b>8 q q) |
      q8( fs q |
      <e b'>8 q q) |
      <e as>8( e q |
      <d fs>8 q q) |
      \clef bass <d, fs b>8 q q |
      <e g b> q fs |
    }
    
    \barNumberCheck 105
    << { g8( b e) } \\ { g,4. } >> |
    <fs fs'>8. fs16( g e |
    as16 fs b fs cs' fs, |
    d'16 fs, e' fs, fs' fs, |
    g'!16 fs, fs' fs, g' fs,) |
    << 
      { \voiceTwo fs8. \oneVoice fs16( g e | } 
      \new Voice { \voiceThree fs'8 s4 | } 
    >>
    as,16 fs b fs cs' fs, |
    d'16 fs, e' fs, fs' fs, |
    
    \barNumberCheck 113
    g'!16 fs, fs' fs, g' fs,) |
    << 
      { \voiceTwo fs8. \oneVoice e'16_( ds cs | } 
      \new Voice { \voiceThree fs8 s4 | } 
    >>
    \key b \major
    \clef treble <b, b'>8.) as'16_( gs fs |
    e16[ ds] \clef bass cs b as gs |
    fs16 e ds cs b8-.) |
    e8( fs) fs,-. |
    \clef treble \osp #'(0 . -1) b''8.( as16 gs fs |
    e16[ ds] \clef bass cs b as gs |
    
    \barNumberCheck 121
    fs16 e ds cs b8-.) |
    e8( fs) fs,-. |
    b8-\slurShapeN ( cs ds |
    e8 fs) fs,-. |
    b8( cs ds |
    e8 fs) fs,-. |
    b8( cs ds |
    e8 fs) fs,-. |
    
    \barNumberCheck 129
    b4. |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s8 s4-\tweak Y-offset #-2 \p |
    s4.*5 |
    s8\> s4\! |
    s8\> s4\! |
    
    \barNumberCheck 9
    s8-\tweak Y-offset #-1 \> s4\! |
    s4.-\tweak Y-offset #-1.5 \mf |
    s4. |
    s4\< s8\! |
    s4. |
    s4\> s8\! |
    s4.\p |
    s4. |
    
    \barNumberCheck 17
    s4.*2 |
    s4.\mf |
    s4. |
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 25
    s4.*4 |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 33
    s4.*2 |
    s4.-\tweak Y-offset #-1 \mf |
    s4.*3 |
    s8. s\p |
    s4.\cresc
    
    \barNumberCheck 41
    s4.*2 |
    s8.\f\> s\p |
    s4.\cresc |
    s4.*2 |
    s8.\f\> s\! |
    s4.\p\cresc |
    
    \barNumberCheck 49
    s4. |
    s4 s8\f |
    s4. |
    s4.-\tweak Y-offset #1 \p-\tweak Y-offset #1.5 \cresc |
    s4. |
    s4 s8\f |
    s4.*2 |
    
    \barNumberCheck 57
    s4.*3 |
    s16 s\p s4 |
    s4.*4 |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    s4\p\< s16 s\! |
    s4\> s8\! |
    s4.*2 |
    % key of c
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 73
    s4.*4 |
    s4.\mf |
    s4.*3 |
    
    \barNumberCheck 81
    s4.\p |
    s4.*3 |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 89
    s4. | 
    s4.\mf |
    s4. |
    s4\> s8\! |
    % key b minor
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 97
    s4.\cresc |
    s4.*5 |
    s4.-\tweak extra-offset #'(0 . -1) \mf |
    s4. |
    
    \barNumberCheck 105
    s4. |
    s8.\> s\p |
    s4.\cresc |
    s4.*2 |
    s8.-\tweak X-offset #-0.5 -\tweak Y-offset #1.5 \f s\p |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 113
    s4. |
    s8.-\tweak X-offset #-0.5 -\tweak Y-offset #1 \f s8\> s16\! |
    % key b major
    s4.\p\cresc |
    s4. |
    s4 s8\f |
    s4. |
    s4.\p\cresc |
    s4. |
    
    \barNumberCheck 121
    s4 s8-\tweak Y-offset #-1 \f |
    s4.*3 |
    s4.\dim |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 129
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 76
    s4.*56 |
    
    \barNumberCheck 57
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 69 s8 \tempo 4. = 63 s \tempo 4. = 58 s |
    \tempo 4. = 54 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 76
    \barNumberCheck 65
    s4.*56 |
    
    \barNumberCheck 121
    s4.*7 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 69 s8 \tempo 4. = 63 s \tempo 4. = 58 s |
          
          \barNumberCheck 129
          \tempo 4. = 54 s4. |
        }
        {
          \tempo 4. = 66 s8 \tempo 4. = 58 s \tempo 4. = 52 s |
          
          \barNumberCheck 129
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 4
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*6 \break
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
