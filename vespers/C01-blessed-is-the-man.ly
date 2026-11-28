\include "common.ly"

#(set-global-staff-size 24)

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Blessed is the Man"
        "First Kathisma"
      }
      \right-column {
        \fontsize #8 \bold "C1"
        "Valaam Chant"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { C1 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { C1 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

% \paper {
%     oddFooterMarkup = \markup {
%     \fill-line {
%       ""
%       \italic "DRAFT"
%       ""
%     }
%   }

%   evenFooterMarkup = \markup {
%     \fill-line {
%       ""
%       \italic "DRAFT"
%       ""
%     }
%   }
% }

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}
% \paper {
%   systems-per-page = 6
% }

\layout {
  \context {
    \Score
    % \override SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/2)
    % \override SpacingSpanner.packed-spacing = ##t
    % \override SpacingSpanner.uniform-stretching = ##f
    % \override SpacingSpanner.spacing-increment = #0
    % \override SpacingSpanner.shortest-duration-space = #0.5
  }
}

\layout {
  \override Staff.StaffSymbol.thickness = 0.5
  \context {
    \Lyrics
    \override LyricText.font-size = #1
    % \override LyricHyphen.minimum-distance = #7
    % \override LyricSpace.minimum-distance =  #7
  }
}

\score {
  \layout
  {
    indent = 35\mm
  }
  <<
    \new Staff  \with {
      instrumentName = \markup { "Head Chanter:" }
    } <<
      \new Voice = "melody" \relative c'
      {
        \melody
        c4 (d4.) e8 s2 d4 s2 c4 s2  d2 (c1) \bar "||"
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Bless -- ed is the man __
    }
  >>
}

\score {
  % \layout { ragged-last = ##f }
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        \startGroup
        d4 s2 d4 s2 c8
        \stopGroup
        ([d]) s2 e4 s2 e4 s2 f8 ([e]) s2 d2 (c2)
        d4 s2 d4 s2

        d4 s2 e4 s4 f4 (e2 f4 e8 [d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"
        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
      \new Voice = "ison" \relative c'
      {
        \ison
        r4 s2 r4 s2 r8 b4 s8 s4 a4
      }
    >>

    \new Lyrics \lyricsto "melody" {
      That hath not walked in the coun -- sel of the
      \break
      un -- god -- ly;
      Al -- le -- lu -- i -- a.

    }
  >>
}

\markup {
  \override #'(line-width . 38) \column
  {
    \justify { "    " Nor stood in the way of sinners, nor sat in the seat of the pestilent. }
    \vspace #0.5
    \justify { "    " But his will is rather in the law of the Lord, and in His law will he meditate day and night. }
    \vspace #0.5
    \justify { "    " And he shall be like the tree which is planted by the streams of the waters, which shall bring forth its fruit in its season; and its leaf shall not fall, and all things whatsoever he may do shall prosper. }
    \vspace #0.5
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { "    " Not so are the ungodly, not so; but rather they are like the chaff which the wind doth hurl away from the face of the earth. }
    \vspace #0.5
    \justify { "    " For this reason shall the ungodly not stand up in judgement, nor sinners in the council of the righteous. }
    \vspace #0.5
    \justify { "    " For the Lord knoweth the way of the righteous, and the way of the ungodly shall perish. }
    \vspace #0.5
    \with-color #white extra_space
  }

  % \vspace #8

}

\score {
  % \layout { ragged-last = ##f }
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 s2 d4 s2 c8 ([d]) s2 e4 s2 e4 s2 f8 ([e]) s2 d2 (c2)
        d4 s2 e4 s4 f4 (e2 f4 e8 [d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      And the way of the un -- god -- ly shall
      \break
      per -- ish.
      Al -- le -- lu -- i -- a.

    }
  >>
}

\markup {
  \override #'(line-width . 38) \column
  {
    \justify { "    " Why have the heathen raged, and the peoples meditated empty things? }
    \vspace #0.5
    \justify { "    " The kings of the earth were aroused, and the rulers were assembled together, against the Lord, and against His Christ. }
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { "    " Let us break their bonds asunder, and let us cast away their yoke from us. He that dwelleth in the heavens shall laugh them to scorn, and the Lord shall deride them. }
  }
}

\pageBreak

\markup {
  \vspace #1
  \override #'(line-width . 38) \column
  {
    \justify { "    " Then shall He speak unto them in His wrath, and in His anger shall He trouble them. }
    \vspace #0.5
    \justify { "    " But as for Me, I was established as king by Him, upon Sion His holy mountain, proclaiming the commandment of the Lord. }
    \vspace #0.5
    \justify { "    " The Lord said unto Me: Thou art My Son, this day have I begotten Thee. }
    \vspace #0.5
    \justify { "    " Ask of Me, and I will give Thee the nations for Thine inheritance, and
      \with-color #white justify_previous_line
    }
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { the uttermost parts of the earth for Thy possession. }
    \vspace #0.5
    \justify { "    " Thou shalt herd them with a rod of iron; Thou shalt shatter them like a potter's vessels. }
    \vspace #0.5
    \justify { "    " And now, O ye kings, understand; be instructed, all ye that judge the earth. }
    \vspace #0.5
    \justify { "    " Serve ye the Lord with fear, and rejoice in Him with trembling. }
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 e4 e4 s2 f8 ([e]) s2 d2 (c2)
        s2 d4 (e4) s4 f4 (e2 f4 e8 [d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Serve
          \once \override LyricText.self-alignment-X = #LEFT
      ye_the_Lord_with_fear,_and rejoice
      in Him with
      \break
      tremb -- ling.
      Al -- le -- lu -- i -- a.
    }
  >>
}

\markup {
  \override #'(line-width . 38) \column
  {
    \justify { "    " Lay hold of instruction, lest at any time the Lord be angry, and ye perish from the righteous way. }
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { "    " When quickly His wrath be kindled, blessed are all that have put their trust in Him. }
    \vspace #0.5
    \with-color #white extra_space
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 e4 s2 f8 ([e]) s2 d2 (c2)
        s2 e4 e4 s4 f4 (e2 f4) s2 e8 ([d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Bless -- ed are all
          \once \override LyricText.self-alignment-X = #LEFT
      that_have_put their
      trust
      in
      \break
      Him.
      Al -- le -- lu -- i -- a.
    }
  >>
}

\markup {
  \override #'(line-width . 38) \column
  {
    \justify { "    " O Lord, why are they multiplied that afflict me? Many rise up against me. }
    \vspace #0.5
    \justify { "    " Many say unto my soul: There is no salvation for him in his God. }
    \vspace #0.5
    \justify { "    " But Thou, O Lord, art my helper, my glory, and the lifter up of my head. }
    \vspace #0.5
    \justify { "    " I cried unto the Lord with my
      \with-color #white justify_line_before
    }
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { "    " I cried unto the Lord with my voice, and He heard me out of His holy mountain. }
    \vspace #0.5
    \justify { "    " I laid me down and slept; I awoke, for the Lord will help me. }
    \vspace #0.5
    \justify { "    " I will not be afraid of ten thousands of people that set themselves against me round about. }
    \vspace #0.5
    \justify { "    " Arise, O Lord, save me, O my God. }
    \vspace #0.5
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 e2 s2 f8 ([e]) s2
        d2 (c2 d4 e4) s2 f4 (e2) s2 f4 s2 e8 ([d]) s2 e4 s2 d4. (e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      A -- rise, O Lord, save me,
      \break
      O my God.
      Al -- le -- lu -- i -- a.
    }
  >>
}

\markup {
  \override #'(line-width . 38) \column
  {
    \justify { "    " For Thou hast smitten all who without cause are mine enemies; the teeth of sinners hast Thou broken. }
    \with-color #white extra_space
  }
  \hspace #8
  \override #'(line-width . 38) \column
  {
    \justify { "    " Salvation is of the Lord, and Thy blessing is upon Thy people. }
    \with-color #white extra_space
  }
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 s2 e4 e4 s2 f8 ([e]) d2 (c2)
        s2 d4 (e4) s2 f4 (e2 f4 e8([d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      And
          \once \override LyricText.self-alignment-X = #LEFT
      Thy_blessing is up -- on Thy
      \break
      peo -- ple.
      Al -- le -- lu -- i -- a.
    }
  >>
}

\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 d4 s2 d4 s2 c8 ([d8]) s2 e4 e4 s2
        e4 s2 f8 ([e]) d2 (c2)
        s2 d4 (e4) s2 f4 (e2 f4 e8([d]) s2 e4 (d4. e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Glo -- ry to the
        \once \override LyricText.self-alignment-X = #LEFT
      Father,_and_to_the_Son, and to the Ho -- ly
      \break
      Spi -- rit.
      Al -- le -- lu -- i -- a.
    }
  >>
}


\score {
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        d4 s2 d4 s2 c8 ([d8]) s2 e4 e4
        f8 ([e]) s2 d2 (c2) d4 s2 e4
        f4 (e2 f4) s4 e8 ([d]) s2 e4 s4 d4. (e8 d4 c) s4 \bar "|"

        s4 d4 s2 e4 s2 f4 (e2 f4 e) s2 d (c) s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {
      Both now and
        \once \override LyricText.self-alignment-X = #LEFT
      ever_and un -- to a -- ges
      of
      \break
      a -- ges. A -- men.
      Al -- le -- lu -- i -- a.
    }
  >>
}

\score {
  \layout {ragged-last = ##f}
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody
        \bar ".|:"
        d4 d4 s2 d2 s2 d4 s2 d2 \bar ":|."
        d4 d4 s2 e2 e s2 e4 e4 s2 e2 s2 d1 \bar "|."
      }
    >>

    \new Lyrics \lyricsto "melody" {

        \once \override LyricText.self-alignment-X = #LEFT
      Alleluia,_Alleluia,_Alleluia,_Glory
      to Thee, O God.

      \break

        \once \override LyricText.self-alignment-X = #LEFT
      Alleluia,_Alleluia,
        \once \override LyricText.self-alignment-X = #RIGHT
      Alleluia,
      Glo -- ry to Thee, O God.
    }
  >>
}