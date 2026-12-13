\version "2.24.4"
\language "english"

\header {
  title = "Violin Harmonics"
  subtitle = "Natural Harmonics — touch point + sounding pitch"
  tagline = ""
}

global = {
  \cadenzaOn
  \omit Staff.TimeSignature
  \override Staff.BarLine.stencil = ##f
  \override Staff.SpanBar.stencil = ##f
  \omit Score.BarNumber
}

\markup \large \bold "A string"

\relative c'' { 
  \override Staff.NoteColumn.ignore-collision = ##t 
  \override NoteHead.style = #'harmonic-mixed 
  << { \oneVoice 
       <a_0 e'_2 \harmonic>4 
       <a_0 d_1 \harmonic>4 
     } 
     \\
     { %
       \oneVoice 
       \tiny \override Stem.stencil = ##f 
       \override Flag.stencil = ##f 
       <\parenthesize e''> 
       <\parenthesize e> } 
>> }


% ------------------------------------------------------------
% Function: harmonic event + tiny parenthesized sounding event
%
% Usage:
%   \harmWithSound <HARMONIC_EVENT> <SOUNDING_EVENT>
%
% Example:
%   \harmWithSound <a e'\harmonic>4 <\parenthesize e''>4
%   \harmWithSound <a_0 d_1\harmonic>4 <\parenthesize a'>4
% ------------------------------------------------------------
harmWithSound =
#(define-music-function (parser location harmEvent soundEvent)
   (ly:music? ly:music?)
#{
  \override Staff.NoteColumn.ignore-collision = ##t
  \override NoteHead.style = #'harmonic-mixed
  <<
    {
      \oneVoice
      $harmEvent
    }
    \\
    {
      \tiny
      \override Stem.stencil = ##f
      \override Flag.stencil = ##f
      \override Parentheses.font-size = #0
      % optional: make the small note sit a touch higher
      \override NoteHead.extra-offset = #'(0 . 1.2)
      $soundEvent
      \revert NoteHead.extra-offset
      \revert Parentheses.font-size
      \revert Flag.stencil
      \revert Stem.stencil
    }
  >>
  \revert NoteHead.style
  \revert Staff.NoteColumn.ignore-collision
#})

% ============================================================
% 4 separate scores — one per violin string
% (These are “reference ladders” you can replace with your
% preferred finger/position sequence later.)
% ============================================================

\markup \large \bold "G string"
\score {
  \new Staff {
    \relative c'' {
      \global
      % Natural harmonic ladder on G string
      % (touch pitch shown as harmonic; sounding in parentheses)
      \harmWithSound <g,\harmonic>4   <\parenthesize g'>4
      \harmWithSound <d\harmonic>4    <\parenthesize d''>4
      \harmWithSound <g\harmonic>4    <\parenthesize g''>4
      \harmWithSound <b\harmonic>4    <\parenthesize b''>4
      \harmWithSound <d'\harmonic>4   <\parenthesize d'''>4
    }
  }
  \layout { }
}

\markup \large \bold "D string"
\score {
  \new Staff {
    \relative c'' {
      \global
      \key d \major
      \harmWithSound <d,\harmonic>4   <\parenthesize d'>4
      \harmWithSound <a\harmonic>4    <\parenthesize a'>4
      \harmWithSound <d\harmonic>4    <\parenthesize d''>4
      \harmWithSound <fs\harmonic>4   <\parenthesize fs''>4
      \harmWithSound <a\harmonic>4    <\parenthesize a''>4
    }
  }
  \layout { }
}

\markup \large \bold "A string"
\score {
  \new Staff {
    \relative c'' {
      \global
      \key a \major
      \harmWithSound <a,\harmonic>4     <\parenthesize a'>4
      \harmWithSound <e\harmonic>4      <\parenthesize e''>4
      \harmWithSound <a\harmonic>4      <\parenthesize a''>4
      \harmWithSound <cs'\harmonic>4    <\parenthesize cs'''>4
      \harmWithSound <e'\harmonic>4     <\parenthesize e'''>4
    }
  }
  \layout { }
}

\markup \large \bold "E string"
\score {
  \new Staff {
    \relative c'' {
      \global
      \harmWithSound <e\harmonic>4      <\parenthesize e''>4
      \harmWithSound <b\harmonic>4      <\parenthesize b''>4
      \harmWithSound <e'\harmonic>4     <\parenthesize e'''>4
      \harmWithSound <gs'\harmonic>4    <\parenthesize gs'''>4
      \harmWithSound <b'\harmonic>4     <\parenthesize b'''>4
    }
  }
  \layout { }
}
                                                                                                                   