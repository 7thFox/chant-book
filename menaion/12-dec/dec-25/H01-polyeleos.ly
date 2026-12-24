\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Praise Ye the Name of the Lord"
        "Polyeleos of the Feast of Nativity"
      }
      \right-column {
        \fontsize #8 \bold "H1"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { H1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { H1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
    oddFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }

  evenFooterMarkup = \markup {
    \fill-line {
      ""
      \italic "DRAFT"
      ""
    }
  }
}

\layout {
  \context {
    \Score
    \override BarNumber.break-visibility = ##(#f #f #f)
    % \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

\score {
  \layout {ragged-last = ##f }
  <<

    \transpose f c
    \new Staff \with { \consists Merge_rests_engraver }
    <<
      \new Voice = "soprano" \relative c''
      {
        \set Score.rehearsalMarkFormatter = #format-mark-box-alphabet
        \key f \major
        \voiceOne
        \time 4/4

        \mark \default
        \partial 2.
        a4 a4 a4
        bes (a) bes c d2
        d2 c2 c4 d4 ees (d c) bes a2 a
        \partial 2
        bes2 \bar "||"

        \mark \default
        \partial 2
        a4 a bes2 a4 r
        d c bes a
        bes4 (d c) bes a1
        \partial 2
        bes2 \bar "||"

        \mark \default
        \partial 2.
        a4 a a bes (a bes c) d2 d c c4
        d4 ees d c bes a2 a bes \bar "||"

        \mark \default
        \partial 2
        a4 a bes2 a4 r
        d c bes a
        bes4 (d c) bes a1
        \partial 2
        bes2 \bar "||"

        \mark \default
        \partial 2
        c4 c d c d ees f f ees d c c
        c d ees (d) c bes a2 a4 a
        \partial 2
        bes bes \bar "||"

        \mark \default
        \partial 2
        a4 a bes2 a4 r
        d c bes a
        bes4 (d c) bes a1
        \partial 2
        bes2 \bar "||"

        \mark \default
        \partial 2
        c4 c d c d ees f2 ees4 (d) c c
        c4 d ees (d) c bes a2 a4 a bes bes \bar "||"

        \mark \default
        \partial 2
        a4 a bes2 a4 r
        d c bes a
        bes4 (d c) bes a1
        \partial 2
        bes2 \bar "|."
      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo

        fis4 fis fis g fis g a bes2 bes
        a2 a4 bes c (bes a) g fis2 fis g

        fis4 fis g2 fis4 r bes a g fis g (bes a) g fis1 g2

        fis4 fis fis g (fis g a) bes2 bes a a4 bes c bes a g fis2 fis g

        fis4 fis g2 fis4 r bes a g fis g (bes a) g fis1 g2

        a4 a bes a bes c d d c bes a a a bes c (bes) a g fis2
        fis4 fis g g

        fis4 fis g2 fis4 r bes a g fis g (bes a) g fis1 g2

        a4 a bes a bes c d2 c4 (bes) a a a bes c (bes) a g fis2 fis4 fis g g

        fis4 fis g2 fis4 r bes a g fis g (bes a) g fis1 g2
      }
    >>

    \new Lyrics \lyricsto "soprano" {

        Praise ye the name of the Lord,
        O praise Him ye ser -- vants of the Lord.
      \break
        Al -- le -- lu -- ia, Al -- le -- lu -- ia, Al -- le -- lu -- ia.

        Bless'd be the Lord
      \break
        out of Zi -- on who dwell -- eth at Jer -- u -- sal -- em.
        Al -- le -- lu -- ia, Al -- le -- lu -- ia, Al -- le -- lu -- ia.

        O give thanks un -- to the Lord for He is grac -- ious,
        For His mer -- cy en -- dur -- eth for -- ev -- er.
      \pageBreak
        Al -- le -- lu -- ia, Al -- le -- lu -- ia, Al -- le -- lu -- ia.

        O give thanks un -- to the God of hea -- ven,
        For His mer -- cy en -- dur -- eth for -- ev -- er.
        Al -- le -- lu -- ia, Al -- le -- lu -- ia, Al -- le -- lu -- ia.

    }


    \transpose f c
    \new Staff  \with { \consists Merge_rests_engraver }
    <<
      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \voiceOne
        % \clef "treble_8"
        \clef bass

        d4 d d d2 d4 f f2 f f f4 f f2. d4 d2 d d

        d4 d d2 d4 r f f d d d2. d4 d1 d2

        d4 d d d2. (f4) f2 f f f4 f f f f d d2 d d

        d4 d d2 d4 r f f d d d2. d4 d1 d2

        f4 f f f f f f f f f f f f f f2 f4 d d2
        d4 d d d

        d4 d d2 d4 r f f d d d2. d4 d1 d2

        f4 f f f f f f2 f f4 f f f f2 d4 d d2 d4 d d d

        d4 d d2 d4 r f f d d d2. d4 d1 d2
      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo

        d4 d d g (d) g f bes2
        <<\voiceTwo {bes2}\\{bes,4 (d)}>>
        f2 f4 bes a (bes f) g d2 d g

        d4 d g2 d4. (c8) <bes' bes,>4 f g d g2 (fis4) g d1 g2

        d4 d d g4 (d g f) bes2 <<\voiceTwo {bes2}\\{bes,4 (d)}>>
        f2 f4 <bes bes,>4 <a a,> <bes bes,> f g d2 d g

        d4 d g2 d4. (c8) <bes' bes,>4 f g d g2 (fis4) g d1 g2

        f4 f bes f d
        <c f> <bes bes'> <bes bes'> <a a'> <bes bes'>
        f'4 f f <bes, bes'> <a a'> <bes bes'>
        f'4 g d2 d4 d g g

        d4 d g2 d4. (c8) <bes' bes,>4 f g d g2 (fis4) g d1 g2

        f4 f bes f d
        <c f> <bes bes'>2 <a a'>4 (<bes bes'>)
        f'4 f f <bes, bes'>4 <a a'>4 (<bes bes'>)
        f'4 g d2 d4 d g g

        d4 d g2 d4. (c8) <bes' bes,>4 f g d g2 (fis4) g d1 g2

      }
    >>

  >>
}