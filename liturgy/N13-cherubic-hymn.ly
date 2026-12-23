\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Cherubic Hymn"
      }
      \right-column {
        \fontsize #8 \bold "N13"
        "D. Bortniansky #5"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { B2 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { B2 - \fromproperty #'page:page-number-string }
      \null
    }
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

\layout {
  ragged-last = ##f
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}
% \paper {
%   systems-per-page = 6
% }

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \key f \major
        \voiceOne
        \omit Rest
        \time 3/4

        \mark \default
        a2. g2. f4 (g a bes) bes a4 g2.
        bes2 bes4 a2 a4 bes2 bes4 a2.
        g2 g4 f4 (g) a
        \break
        g4 (f) e f2. \bar "||"

        a2. g4 g g f g a bes2 a4 g2. bes2 bes4 a2 a4
        \break
        bes4 bes bes a2. g2 g4 f (g) a g f e f2. \bar "||"

        a2. g2. f4 (g a)
        \break
        bes2 a4 g2. bes2 bes4 a2. bes2 bes4 a2. g2 g4 f (g) a g (f) e f2. \bar "|."

        \pageBreak
        \mark \default

        a2. a2. \bar "||"
        a4 a a g2 g4 f (g) a bes2 a4 g2. bes2 bes4 a2 a4
        \break

        bes2 bes4 a a a g2. f4 (g) a bes (a) g a \breathe
        a4 a g2 g4
        \break
        f4 (g) a bes2 (a4) g2. bes2 bes4 a2 g4 f2 g4 f2 (e4) f2. \bar "|."


      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo

        f2. e f4 (e f g) g f e2. g2 g4 f2 f4 e2 e4 f2. e2 e4 f (e) f

        d4 (c) c c2. f e4 e e f e f g2 f4 e2. g2 g4 f2 f4

        e4 e e f2. e2 e4 f (e) f d c c c2. f2. e f4 (e f)

        g2 f4 e2. g2 g4 f2. e2 e4 f2. e2 e4 f (e) f d (c) c c2.


      }
    >>

    \new Lyrics \lyricsto "soprano" {
      We who my -- sti -- cal -- ly
        rep -- re -- sent the cher -- u -- bim,
        rep -- re -- sent the cher -- u -- bim.

      And un -- to the life -- giv -- ing Trin -- i -- ty,
        the thrice ho -- ly hymn, do in -- tone,
        the thrice ho -- ly hymn, do in -- tone:

      Let us now lay a -- side,
      let us now lay a -- side,
        lay a -- side
        all earth -- ly care.

        A -- men.

        That we may raise on high the King of all
        by an -- gel -- ic hosts in -- vis -- i -- bly,
        in -- vis -- i -- bly up -- borne.

        Al -- le -- lu -- ia,
        Al -- le -- lu -- ia,
        Al -- le -- lu -- ia,
        Al -- le -- lu -- ia.
    }


    \new Staff <<

      \new Voice = "tenor" \relative c'
      {
        \key f \major
        \voiceOne
        % \clef "treble_8"
        \clef bass

        c2. c c (c4) c c c2. c2 c4 c2 c4 c2 c4 c2. c2 c4 c2 c4
        bes (a) g a2. c2.  c4 c c c c c c2 c4 c2. c2 c4 c2 c4
        c4 c c c2. c2 c4 c2 c4 bes a g a2. c c c
        c2 c4 c2. c2 c4 c2. c2 c4 c2. c2 c4 c2 c4 bes (a) g a2.
        c2. c c4 c c c2 c4 c2 c4 c2 c4 c2. c2 c4 c2 c4
        c2 c4 c4 c c c2. c2 c4 c2 c4 c4 c c c2 c4
        c2 c4 c2. c c2 c4 c2 bes4 a2 bes4 a2 (g4) a2.
      }

      \new Voice = "bass" \relative c
      {
        \voiceTwo

        f2. c      a'4 (g f e) e  f  c2. e2 e4 f2 f4 g2 g4
        f2. <c' c,>2 <bes bes,>4 <a a,> (<g g,>) <f f,> bes,4 (c) c f2.

        f2. c4 c c a'   g f    e2 f4 c2. e2 e4 f2 f4 g4 g g
        f2. <c' c,>2 <bes bes,>4 <a a,> (<g g,>) <f f,> bes,4  c  c f2.

        f2. c      a'4 (g f)   e2 f4 c2. e2 e4 f2.   g2 g4
        f2. <c' c,>2 <bes bes,>4 <a a,> (<g g,>) <f f,> bes,4 (c) c f2.


        f2. f f4 f f c2 c4 a'4 (g) f e2 f4 c2. e2 e4 f2 f4
        g2 g4 f4 f f <c' c,>2 (<bes bes,>4) <a a,> (<g g,>) <f f,> bes,4  (c)  c f4 f f c2 c4
        a'4 (g) f e2 (f4) c2. e2 e4 f2 c4 d2 bes4 c2. <f f,>2.
      }
    >>

  >>
}