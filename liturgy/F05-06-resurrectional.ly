\include "common.ly"

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\markup \fill-line {
  \null
  \center-column {
    \fontsize #4 \bold "Resurrectional Troparion"
    "Tone 5"
  }
  \right-column {
    \fontsize #8 \bold "F5"
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-22"
      "DRAFT"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \key f \major
        \voiceOne
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        bes4 bes2 bes4 bes c2 a2 \bar "|"
        c4 c4 c4 c2 bes2 \bar "|"
        bes2 bes4 bes4 r2 g4 r4 a2. (g4) f2 \bar "||"

        bes4 bes2 bes4 bes c2 a4 a4 a2 \bar "|"
        c4 c4 c4 c2 bes2 \bar "|"
        bes2 g4 a2. g4 f2 \bar "||"

        bes4 r4 bes4 r2 bes2 bes4 bes4 r2 g4 g4 a4 (g4) f1 \bar "|."
      }
      \new Voice = "alto" \relative c''
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        g4 g2 g4 g4 a2 f2 \bar "|"
        a4 a4 a4 a2 g2 \bar "|"
        g2 g4 g4 r2 e4 r4 f2. (e4) d2 \bar "||"

        g4 g2 g4 g4 a2 f4 f f2 \bar "|"
        a4 a4 a4 a2 g2 \bar "|"
        g2 e4 f2. e4 d2 \bar "||"

        g4 r4 g4 r2 g2 g4 g r2 e4 e f (e) d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "soprano"
    {
        The Word,
          \once \override LyricText.self-alignment-X = #LEFT
        Who_with_the_Father_and_the_Spirit,_hath_no be -- gin -- ning,
          \once \override LyricText.self-alignment-X = #LEFT
        And_Who_for_our
      \break
          \once \override LyricText.self-alignment-X = #LEFT
        salvation_was_born_of a Vir -- gin,
        Let
          \once \override LyricText.self-alignment-X = #LEFT
        us_faithful_believers hymn and wor -- ship.
      \break

        For He
          \once \override LyricText.self-alignment-X = #LEFT
        was_pleased_to_ascend the cross in the flesh,
        And to en -- dure death,
      \break
        And to raise the dead,
        By His glor -- i -- ous res -- ur -- rec -- tion.
    }


    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \cadenzaOn
        \voiceOne
        \clef bass
        % \clef "treble_8"
        \omit Staff.TimeSignature
        \omit Rest

        <e c>4 <e c>2 <e c>4 <e c>4 <c f>2 c2 \bar "|"
        <c f>4 <c f> <c f> <c f>2 <e c>2 \bar "|"
        <e c>2 <e c>4 <e c>4 r2 c4 r4 c1 a2 \bar "||"

        <e' c>4 <e c>2 <e c>4 <e c>4 <c f>2 c4 c c2 \bar "|"
        <c f>4 <c f> <c f> <c f>2 <e c>2 \bar "|"
        <e c>2 c4 c2. c4 a2 \bar "||"

        <e' c>4 r4 <e c>4 r2 c2 c4 c4 r2 c4 c4 c4 (<cis a>4) <d a>1 \bar "||"
      }

      \new Voice = "bass" \relative c
      {
        \key f \major
        \voiceTwo
        \cadenzaOn
        \omit Rest

        c4 c2 c4 c f2 f2 \bar "|"
        f4 f4 f4 f2 c2 \bar "|"
        c2 c4 c4 r2 c4 r4 f2. (c4) d2 \bar "||"

        c4 c2 c4 c f2 f4 f f2 \bar "|"
        f4 f4 f4 f2 c2 \bar "|"
        c2 c4 f2. c4 d2 \bar "||"

        f4 r4 f4 r2 e2 f4 f4 r2 c4 c4 a2 d1 \bar "|."
      }
    >>

  >>
}

\pageBreak

% \markup \fill-line {
%   \null
%   \center-column {
%     \fontsize #4 \bold "Resurrectional Troparion"
%     "Tone 8"
%   }
%   \right-column {
%     \fontsize #8 \bold "F8"
%   }
% }

% \score {
%   <<
%     \new Staff <<
%       \new Voice = "soprano" \relative c''
%       {
%         \key f \major
%         \voiceOne
%         \cadenzaOn
%         \omit Staff.TimeSignature

%         a4 g a bes bes bes a a g g a2 \bar "|"

%         a4 g a bes bes a a g g a2 \bar "|"

%         a4 g a a bes bes a a g2 a \bar "|"

%         a4 g a a bes bes a a <g bes>2 <g bes>4 g4 a2 \bar "|."
%       }
%       \new Voice = "alto" \relative c'
%       {
%         \voiceTwo
%         \cadenzaOn

%         f4 e f f f f f f e e f2 \bar "|"

%         f4 e f f f f f e e f2 \bar "|"

%         f4 e f f f f f f e2 f2 \bar "|"

%         f4 e f f f f f f e2 e4 e f2 \bar "|."
%       }
%     >>

%     \new Lyrics \lyricsto "soprano" {
%         THOU DIDST DE -- SCEND FROM ON
%           \once \override LyricText.self-alignment-X = #LEFT
%         HIGH,_O_TEN -- DER -- HEART -- ED ONE;

%       \break
%         THOU DIDST EN -- DURE THE THREE DAY BUR -- I -- AL,

%         THAT THOU MIGHT -- EST
%       \break
%         FREE US FROM OUR PAS -- SIONS,

%         O OUR
%           \once \override LyricText.self-alignment-X = #LEFT
%         LIFE_AND_RE -- SUR -- REC -- TION,
%         O LORD,
%       \break
%         GLO -- RY TO THEE.

%     }


%     \new Staff <<

%       \new Voice = "tenor" \relative c'
%       {
%         \key f \major
%         \cadenzaOn
%         \voiceOne
%         % \clef "treble_8"
%         \clef bass
%         \omit Staff.TimeSignature

%         c4 c c d d d c c c c c2 \bar "|"

%         c4 c c d d c c c c c2 \bar "|"

%         c4 c c c d d c c c2 c2 \bar "|"

%         c4 c c c d d c c c2 c4 c c2 \bar "|."
%       }

%       \new Voice = "bass" \relative c
%       {
%         \key f \major
%         \voiceTwo
%         \cadenzaOn
%         \omit Staff.TimeSignature

%         f4 c f <bes bes,> <bes bes,> <bes bes,> f f c c f2 \bar "|"

%         f4 c f <bes bes,> <bes bes,> f f c c f2 \bar "|"

%         f4 c f f <bes bes,> <bes bes,> f f c2 f2 \bar "|"

%         f4 c f f <bes bes,> <bes bes,> f f g2 c,4 c f2 \bar "|."
%       }
%     >>

%   >>
% }

\paper {
  systems-per-page = 6
  print-page-number = ##f
  ragged-bottom = ##t
}