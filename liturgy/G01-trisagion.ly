\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Trisagion"
      }
      \right-column {
        \fontsize #8 \bold "G1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { G1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { G1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-20"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\layout {
  % ragged-last = ##f
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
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

        a2 a2 \bar ".|:"
        \mark \markup { \musicglyph "scripts.segno" }
        c4. a8 bes4 (a4) \bar "|"
        g4. a8 bes4 a4 \bar "|"
        g4. (a8) bes4 c4 d2 c4
        d4 c2 bes4 bes4 a1 \bar ":|."
        \textEndMark "Fine"
        \textEndMark \markup { \with-color #chant_red "Thrice" }

        a4 a4 \bar "|"
        a4 a4 a2 \bar "||"

        g4. (a8) bes4 c4 d2 c4
        d4 c2 bes4 bes4 a1 \bar "|."
        \textEndMark "D.S. al Fine"
      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo
        \cadenzaOn
        \omit Rest

        f2 f2

        a4. f8 g4 (f)
        e4. f8 g4 f4
        e4. (f8) g4 a4 bes2 a4 bes4 a2 g4 g4 f1

        f4 f4
        f4 f4 f2

        e4. (f8) g4 a4 bes2 a4 bes4 a2 g4 g4 f1
      }
    >>

    \new Lyrics \lyricsto "soprano" {

        A -- men.
        Ho -- ly God, Ho -- ly Might -- y,
        Ho -- ly Im -- mor -- tal,
      \break
        have mer -- cy on us.

          \once \override LyricText.self-alignment-X = #LEFT
        Glory_to_the_Father,_and_to_the_Son,_and_to_the_Holy Spirit
          \once \override LyricText.self-alignment-X = #LEFT
      \break
        Both_now_and_ever_and_unto_ages_of_ages. A -- men.

        Ho -- ly Im -- mor -- tal,
      \break
        have mer -- cy on us.

    }

    \new Lyrics \lyricsto "soprano" {
      \override LyricText.font-name = #"Pochaevsk"
      \override LyricText.font-size = #+1

      \skip 1
      \skip 1
      Свѧ -- тыи Бо-же,
      Свѧ -- тыи Крѣп -- кии,
      Свѧ -- тыи Без -- смерт -- ныи,
      по -- ми -- лꙋи __ \skip 1 насъ.
    }

    \new Lyrics \lyricsto "soprano" {
      \override LyricText.font-size = #-3
      \skip 1
      \skip 1
      % Свѧ -- тыи Бо -- же,
      SVYA -- TI BO-ZHYE,
      % Свѧ -- тыи Крѣп -- ки -- и,
      SVYA -- TI KREP -- KI
      % Свѧ -- тыи Без -- смерт -- ны -- и,
      SVYA -- TI BEZ -- SMET -- NI,
      % по -- ми -- лꙋ -- и насъ.
      PO -- MI -- LOO __ \skip 1 NAS.
    }

    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \cadenzaOn
        \voiceOne
        % \clef "treble_8"
        \clef bass
        \omit Staff.TimeSignature
        \omit Rest

        c2 c2

        c4. c8 c2
        c4. c8 c4 c4
        c2 c4 f4 f2 f4 f4 c2 c4 c4 c1

        c4 c4
        c4 c4 c2

        c2 c4 f4 f2 f4 f4 c2 c4 c4 c1

      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo
        \cadenzaOn
        \omit Staff.TimeSignature
        \omit Rest

        f2 f2

        f4. f8 c2
        c4. c8 c4 f4
        c4. (f8) g4 f4 bes,2 f'4 bes,4 c2 c4 c4 f1

        f4 f4
        f4 f4 f2

        c4. (f8) g4 f4 bes,2 f'4 bes,4 c2 c4 c4 f1

      }
    >>

  >>
}