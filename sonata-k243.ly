%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.243"
  source = "https://s9.imslp.org/files/imglnks/usimg/f/fa/IMSLP914181-PMLP505676-E4526_28-30-Scarlatti_-_Keyboard_Sonatas,_L.346-362.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 1.3) (-0.5 . 0) (0 . 0.1) (0 . 0.1)) Slur
slurShapeB = \shape #'((0 . -1) (0 . -1) (0 . -0.5) (0 . -0.5)) \etc
slurShapeC = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0)) \etc

beamPositionsA = \once \override Beam.positions = #'(-3.5 . -3)
beamPositionsB = \once \override Beam.positions = #'(-4.5 . -4)
beamPositionsC = \once \override Beam.positions = #'(3 . 4.5)
beamPositionsD = \once \override Beam.positions = #'(-3.5 . -3)
beamPositionsE = \once \override Beam.positions = #'(-4.5 . -4)
beamPositionsF = \once \override Beam.positions = #'(-5 . -4.5)
beamPositionsG = \once \override Beam.positions = #'(3 . 4.5)
beamPositionsH = \once \override Beam.positions = #'(-3.5 . -3)
beamPositionsI = \once \override Beam.positions = #'(-4 . -3.5)
beamPositionsJ = \once \override Beam.positions = #'(-4.5 . -4)

%
% Music
%

global = {
  \time 3/8
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \acciaccatura { f''8 } e-. d16( e c8-.) |
    \acciaccatura { a'8 } g8-. f16( g e8-.) |
    c'8( a) fs-. |
    g8( e-.) b-. |
    c8( a) fs-. |
    b4 e8-. |
    c8( d) f-. |
    b,8( c) d-. |
    
    \barNumberCheck 9
    \appoggiatura { d8 } e4 f8-. |
    \appoggiatura { e8 } d4.\prall |
    d8( g,) f'->(~ |
    f8 e16 d c8~ |
    c8 b) d-. |
    g,4 c8-. |
    d8( g,) f'->(~ |
    f8 e16 d c8~ |
    
    \barNumberCheck 17
    c8 b) d-. |
    g,8( c) e(~ |
    \stemDown e8 a,) f-. |
    g8( f') e-. |
    a,8-. \afterGrace 15/16 d4-\slurShapeB (\trill { c32 d }
    c4) r8 |
    \acciaccatura { f8 } e-. d16( e c8) |
    \acciaccatura { f8 } e-. d16( e c8) |
    
    \barNumberCheck 25
    <g f'>8( <a f'>) <b d>->~ |
    q8 <c e>16( <b d> <c e>8-.) |
    << { \acciaccatura { \slurDown a'8 } g8-. f16^( g e8-.) } \\ { c4. } >> |
    << { \acciaccatura { \slurDown a'8 } g8-. f16^( g e8-.) } \\ { c4. } >> |
    <e g>8( <f a>) <d b'>~ |
    q8 <e c'>16( <d b'> <e c'>8-.) |
    r8 r e-. |
    c'8( c,) b'~( |
    
    \barNumberCheck 33
    b8 a g) |
    \appoggiatura { g16 } fs8.(\prall e16 d8) |
    \acciaccatura { e8 } d16( c d8) g-. |
    \acciaccatura { c,8 } \beamPositionsA b16( a b8) g'-. |
    \acciaccatura { a,8 } \beamPositionsB g16( fs g8) g'-. |
    \stemNeutral \acciaccatura { fs,8 } \beamPositionsC e16-\slurShapeC ( 
      d e8) g'-. |
    \override Beam.auto-knee-gap = #4
    \acciaccatura { d,8 } c16( b c8) c''-. |
    \clef bass d,,,,8( fs) g-. |
    
    \barNumberCheck 41
    \omit TupletBracket
    \clef treble \tuplet 3/2 { c'''16( b a } b8-.) a-. |
    \appoggiatura { a16 } g4. |
    \acciaccatura { e8 } d16( c d8) g-. |
    \acciaccatura { c,8 } \beamPositionsA b16( a b8) g'-. |
    \acciaccatura { a,8 } \beamPositionsB g16( fs g8) g'-. |
    \acciaccatura { fs,8 } \beamPositionsC e16-\slurShapeC ( d e8) g'-. |
    \acciaccatura { d,8 } c16( b c8) c''-. |
    \clef bass d,,,,8( fs) g-. |
    
    \barNumberCheck 49
    \clef treble \tuplet 3/2 { c'''16( b a } b8-.) a-. |
    \tupletOff \tuplet 3/2 { fs16( g a } g4) |
    \tuplet 3/2 { ds16( e fs } e4)
    \tuplet 3/2 { b16( d c } b8-.) a-. |
    \tuplet 3/2 { fs16( g a } g4) |
    \tuplet 3/2 { ds16( e fs } e4)
    \tuplet 3/2 { b16( d c } b8-.) a-. |
    g4.-> |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    \acciaccatura { c'8 } b16( a b8) g-. |
    \acciaccatura { e'8 } d16( c d8) b-. |
    g'8( e) c-. |
    \acciaccatura { c8 } b16-\slurShapeD ( a b8) g-. |
    g'8( e) c-. |
    \acciaccatura { c8 } b16-\slurShapeD ( a b8) g-. |
    g'8( e) cs-. |
    a'8( f!) d-. |
    
    \barNumberCheck 65
    a'8( fs) ds-. |
    b'8( d,!) b-. |
    c8-. d8.(\trill c32 d) |
    \appoggiatura { d8 } e4. |
    \acciaccatura { d8 } \beamPositionsD c16( b c8) a'-. |
    \acciaccatura { b,8 } \beamPositionsE a16( gs a8) a'-. |
    \acciaccatura { g,8 } \beamPositionsF f16( e f8) a'-. |
    \acciaccatura { e,8 } \beamPositionsG d16-\slurShapeE ( c d8) f'-. |
    
    \barNumberCheck 73
    \clef bass e,,,8( gs) a-. |
    \clef treble \tupletNumberOn 
    \acciaccatura { g'''8 } \tuplet 3/2 { f16( e d } c8-.) b-. |
    a8( a') fs-. |
    ds8 c8.(\trill ^\trillNatural b32 c |
    b8-.) g'-. e-. |
    cs8-. bf8.(\trill ^\trillNatural a32 bf |
    a8-.) f'-. d-. |
    b!8-. a8.(\trill g32 a |
    
    \barNumberCheck 81
    g8-.) c16( d e8-.) |
    a,8( d) c-. |
    b8-. c8.(\trill b32 c32) |
    \appoggiatura { c16 } d4. |
    \acciaccatura { f8 } e16( d e8) c'-. |
    \acciaccatura { d,8 } \beamPositionsH c16( b c8) c'-. |
    \acciaccatura { b,8 } \beamPositionsI a16( g a8) c'-. |
    \acciaccatura { g,8 } \beamPositionsJ f16( e f8) c''-. |
    
    \barNumberCheck 89
    \acciaccatura { e,,8 } d16-\slurShapeF ( c d8) d''-. |
    \clef bass g,,,,( b) c-. |
    \clef treble \tuplet 3/2 { a'''16( g f } e8-.) d-. |
    \acciaccatura { f8 } e16( d e8) c'-. |
    \acciaccatura { d,8 } \beamPositionsH c16( b c8) c'-. |
    \acciaccatura { b,8 } \beamPositionsI a16( g a8) c'-. |
    \acciaccatura { g,8 } \beamPositionsJ f16( e f8) c''-. |
    \acciaccatura { e,,8 } d16-\slurShapeG ( c d8) d''-. |
    
    \barNumberCheck 97
    \clef bass g,,,,( b) c-. |
    \clef treble \tuplet 3/2 { a'''16( g f } e8-.) d-. |
    \tupletOff \tuplet 3/2 { b'16( c d } c4) |
    \tuplet 3/2 { gs16( a b } a4) |
    \tuplet 3/2 { e16( g f } e8-.) d-. |
    \tuplet 3/2 { b16( c d } c4) |
    \tuplet 3/2 { gs16( a b } a4) |
    \tuplet 3/2 { e16( g f } e8-.) <\parenthesize g, d'>-. |
    
    \barNumberCheck 105
    << 
      { c4.^> | } 
      { \tweak Parentheses.font-size #1 \parenthesize <e, g>4. | } 
    >>
  }
}

leftHand = \relative{
  \global
  \clef bass
  \repeat volta 2 {
    \grace { s8 } R4.*5 |
    \clef treble \acciaccatura { \slurShapeA a'8 } g8-. f!16( g e8-.) |
    a8( f) d-. |
    g8( e) b-. |
    
    \barNumberCheck 9
    \clef bass c8( a) f-. |
    <g, g'>4. |
    b'4.( |
    c4.) |
    d8( g,) f'(~ |
    f8 e16 d c8-.) |
    b4.( |
    c4.) |
    
    \barNumberCheck 17
    d8( g,) f'(~ |
    f8 e16 d c8-.) |
    f4-> d8-. |
    b4 c8-. |
    f,8( g g,) |
    <c, c'>4. |
    q4. |
    q4. |
    
    \barNumberCheck 25
    q4. |
    q4. |
    q4. |
    q4. |
    q4. |
    q4. |
    \clef treble << { c'''8-. c, b'-. } \\ { s8 c,4-> } >> |
    <<
      { 
        a'8( c,) g'(~ | 
        
        \barNumberCheck 33
        g fs e) | 
      }
      \\
      { 
        s8 c4-> | 
        
        \barNumberCheck 33
        c4.-> | 
      }
    >> 
    \clef bass d4( d,8) |
    \clef treble b''8( a) b-. |
    g8( fs) g-. |
    e8( d) e-. |
    \clef bass c8( b) c-. |
    a8( g) a-. |
    << { <a c>4 <g b>8-. } \\ { d4. } >> |
    
    \barNumberCheck 41
    << { <g a c>8-. <g b>-. <a c>-. } \\ { c,8-. d4-> } >> |
    g8( g,) r |
    \clef treble b''8( a) b-. |
    g8( fs) g-. |
    e8( d) e-. |
    \clef bass c8( b) c-. |
    a8( g) a-. |
    << { <a c>4 <g b>8-. } \\ { d4. } >> |
    
    \barNumberCheck 49
    << { <g a c>8-. <g b>-. <a c>-. } \\ { c,8-. d4-> } >> |
    g8( a b |
    c4) c,8-. |
    d'4 d,8-. |
    g,8( a b |
    c4) c,8-. |
    d'4 d,8-. |
    g4.-> |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    \grace { s8 } <g g'>4. |
    q4. |
    << { e''4 fs8-. } \\ { g,4. } >> |
    << { g'4 r8 } \\ { g,4. } >> |
    << { e'4 fs8-. } \\ { g,4. } >> |
    << { g'4 r8 } \\ { g,4. } >> |
    <g cs e>4. |
    <f! a d>4. |
    
    \barNumberCheck 65
    <fs a b ds>4. |
    <gs b e>4. |
    <a e'>8-. g!( f! |
    e4 e,8) |
    \clef treble a''8( gs) a-. |
    f8( e) f-. |
    d8( c) d-. |
    \clef bass b8( a) b-. |
    
    \barNumberCheck 73
    << { <b d>4 <a c>8-. } \\ { e4. } >> |
    d8( e-.) e,-. |
    \clef treble 
    << 
      { \voiceThree r8 r a''->~ | a8 a8.(\trill g32 a | } 
      \new Voice { \voiceTwo a,4. | b4. | } 
    >>
    \oneVoice g'4) g,8-. |
    << 
      { \voiceThree g'8-. g8.(\trill f32 g | } 
      \new Voice { \voiceTwo a,4. | } 
    >>
    \oneVoice f'4) f,8-. |
    << 
      { \voiceThree f'8-. f8.(\trill e32 f } 
      \new Voice { \voiceTwo g,4. } 
    >>
    
    \barNumberCheck 81
    \oneVoice e'4) c8-. |
    f4 <e g>8-. |
    <d f>8-. <e g>( c |
    g'8 g,) r |
    c'8( b) c-. |
    a8( g) a-. |
    f8( e) f-. |
    d8( c) d-. |
    
    \barNumberCheck 89
    \clef bass b8( a) b-. |
    << { <d f>4 <c e>8-. } \\ { g4. } >> |
    << { <c f>8-. <c e>-. <d f>-. } \\ { f,8-. g4-> } >> |
    \clef treble c'8( b) c-. |
    a8( g) a-. |
    f8( e) f-. |
    d8( c) d-. |
    \clef bass b8( a) b-. |
    
    \barNumberCheck 97
    << { <d f>4 <c e>8-. } \\ { g4. } >> |
    << { <c f>8-. <c e>-. <d f>-. } \\ { f,8-. g4-> } >> |
    c8( d e |
    f8 c f,) |
    << { <c' e>4 <b d>8-. } \\ { g4. } >> |
    c,8( d e |
    f8 c f,) |
    << { <c' e>4 <b f'>8-. } \\ { g4. } >> |
    
    \barNumberCheck 105
    <c, g' c>4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \grace { s8 } s8\f s4\p |
    s4. |
    s4\mf\> s8\! |
    s4.\p |
    s4.*2 |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 9
    s4. |
    s4.\mf |
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 17
    s4.*5 |
    s4.\f |
    s4.\p |
    s4. |
    
    \barNumberCheck 25
    s4.*2 |
    s4.\mf |
    s4.*3 |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s4. |
    s4\> s8\! |
    s4.\p |
    s4.-\tweak Y-offset #-1.5 \cresc |
    s4.*3 |
    s4.\f |
    
    \barNumberCheck 41
    s4.*2 |
    s4.\p |
    s4.\cresc |
    s4.*3 |
    s4.-\tweak X-offset #-1 \f |
    
    \barNumberCheck 49
    s4. |
    s4.\p |
    s4.*2 |
    s4.\cresc |
    s4.*2 |
    s4.-\tweak Y-offset #-2 \f |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    \grace { s8 } s4.\f |
    s4.*3 |
    s4.-\tweak Y-offset #0.5 \p |
    s4. |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 65
    s4.*3 |
    s4\f\> s8\! |
    s4.\p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4.*2 |
    
    \barNumberCheck 73
    s4.\f |
    s4. |
    s4.\f |
    s4.*5 |
    
    \barNumberCheck 81
    s4.*3 |
    s4\> s8\! |
    s4.\p |
    s4.\cresc
    s4.*2 |
    
    \barNumberCheck 89
    s4. |
    s4.\f |
    s4. |
    s4.-\tweak Y-offset #-1.5 \p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4.*3 |
    
    \barNumberCheck 97
    s4.\f |
    s4. |
    s4.-\tweak Y-offset #1 \p |
    s4.*2 |
    s4.\cresc |
    s4.*2 |
    
    \barNumberCheck 105
    s4.-\tweak Y-offset #-2 \f |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 88
    \grace { s8 } s4.*48 |
    
    \barNumberCheck 49
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 88
    \barNumberCheck 57
    \grace { s8 } s4.*40 |
    
    \barNumberCheck 97
    s4.*7 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          
          \barNumberCheck 105
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 76 s8 \tempo 4. = 66 s \tempo 4. = 58 s |
          
          \barNumberCheck 105
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \grace { s8 } s4.*9 \break
  \grace { s8 } s4.*10 \break
  s4.*10 \break
  s4.*9 \break
  \grace { s8 } s4.*9 \break
  s4.*9 \pageBreak
  
  % page 2
  \grace { s8 } s4.*9 \break
  s4.*8 \break
  \grace { s8 } s4.*8 \break
  s4.*8 \break
  s4.*8 \break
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
