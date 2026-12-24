\include "common.ly"

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Cherubic Hymn"
      }
      \right-column {
        \fontsize #8 \bold "N29"
        "Valaam Melody"
        "\"Let All Mortal Flesh\""
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { N29 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { N29 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\paper {
  my_footer = \markup {
    \fill-line {
      \fontsize #-1 \italic "Rev. 2026-12-20"
      "DRAFT"
      ""
    }
  }
  oddFooterMarkup  = #my_footer
  evenFooterMarkup = #my_footer
}

\layout {
  \context {
    \Score
    \override NonMusicalPaperColumn.line-break-permission = ##f
  }
}

% \score {
%   <<
%     \new Staff <<
%       \new Voice = "melody" \relative c'
%       {
%         \melody

%         d2 (e f1) f1 \bar "||"
%       }
%       \new Voice = "ison" \relative c'
%       {
%         \ison
%         % \undo \omit Voice.Rest
%         \ison_left d2
%       }
%     >>

%     \new Lyrics \lyricsto "melody" {
%       A -- men.
%     }
%   >>
% }

% \score {
%   % \layout { ragged-last = ##f }
%   <<
%     \new Staff <<
%       \new Voice = "melody" \relative c'
%       {
%         \melody

%         f1 (e2 f2)
%         e2 (d f1)
%         e2 (d e4 f d)
%         d4 (g1 a4 g2)
%         f2
%         (e1)
%           \startGroup
%           d2 (c1 d d4
%           \stopGroup
%           e)
%         )
%         f1
%         \break
%         e2 (d c4 d e1)
%         d2 (c)
%         d1 (e4 d)
%         e4 (f)
%         g2. (f4 e2. d4 f2. e4 d2. c4)
%         e2. (d4 c1)
%         d1 \bar "|"
%         \break

%         f1
%         d1
%         e2
%         f2 (e)
%         d4 (g1 a4) g2 f1 (e1
%           \startGroup
%           d2 c2)
%         d1
%         \stopGroup
%         f1 (e2 d)
%         d4 (e)
%         f1
%         \break

%         \startGroup
%         e2 (c2 d1)
%         \stopGroup
%         e2 (d4 e) f2. (g4 a1 g2
%         f2 g1)
%         g2 a
%         bes1 (a1 g2 f2 g1)
%         f1
%         d2
%         \break

%         e4 (f d2)
%         d4
%         g1 (f2)
%         e1 (d4)
%         c1
%         d1
%         \bar "|"

%         c4 (d e1 f2 e1
%         c2
%         d1)
%         d4 (e f e
%         f1)
%         \break

%         e2 (d
%         e2 f d2.)
%         g1 (
%         f1 e2
%         f1)
%         f4 (e f4 g)
%         a1 (g2 f g1 f4 g a1 g2 f1) e4 (f) g1
%         \break

%         f4 (d)
%         e4 (f)
%         g2. (f4 e2. d4 f2. e4 d2)
%         c4 (d) e1 (d4 c2)
%         c2
%         d1
%         \bar "|."


%       }
%       \new Voice = "ison" \relative c'
%       {
%         \ison
%         % \undo \omit Voice.Rest
%       }
%     >>

%     \new Lyrics \lyricsto "melody" {
%       % И́ -- же Хе -- ру -- ви́ -- мы,
%       % та́ -- йно о -- бра -- зу́ -- ю -- ще
%       Let us, who my -- sti -- cal -- ly
%       rep -- re -- sent the Cher -- (r)u -- bim

%       % и жи -- во -- тво -- ря́ -- щей Тро́ -- и -- це
%       and, un -- to the life- cre -- a -- ting Trin -- i -- y,
%       % Три -- свя -- ту́ -- ю -- песнь при -- пе -- ва́ -- ю -- ще,
%       sing the thrice- ho -- ly hymn,
%       us who sing the thrice- ho -- ly hymn,

%       % вся́ -- ко -- е ны́ -- не жи -- те́ -- йско -- е
%       % от -- ло -- жи́м по -- пе -- че́ -- ни -- е.
%       now lay a -- side
%       all earth -- ly care,
%       lay a -- side
%       all earth -- ly care.


%       % That we may receive the King of all, Who
%       % cometh invisibly upborne in triumph by
%       % the ranks of angels. Alleluia, alleluia,
%       % alleluia.

%       % Я́ко да Царя́ всех поды́мем,
%       % а́нгельскими неви́димо дориноси́ма
%       % чи́нми. Аллилу́иа, аллилу́иа, аллилу́иа.
%     }
%   >>
% }
\score {
  % \layout { ragged-last = ##f }
  <<
    \new Staff <<
      \new Voice = "melody" \relative c'
      {
        \melody

        \startGroup
        c2 d1
        \stopGroup
        \bar "||"

        f1
        e2 (d4 e4)
        f1
        e2 (d2)
        d4 (g1 f2 e)
        f1
        \break
        e2 (d

        c4 d e1 d2 c1 d e2 d2. e4 f1)
        e2 (d)
        f1
        \bar "|"
        e4 (f g1)
        f4 (d)
        e4 (f)
        g1
        \break

        f4 (g)
        a1
        g2 (f)
        g1
        g2. (f4)
        e2. (d4)
        f2. (e4)
        d2. (c4 e2. d4 c1)
        d1
        \break

        f1 (e2 d1 d4 e)
        f1
        \bar "|"
        e4 (d)
        e (f)
        g1
        f2
        e1
        f4 (e)
        f (g)
        a1
        \break

        g2
        f1
        g4 (f)
        g (a)
        bes1 (a2 g1 f2)
        e4 (f)
        g1
        \bar "|."
      }
      \new Voice = "ison" \relative c'
      {
        \ison
        % \undo \omit Voice.Rest
      }
    >>

    \new Lyrics \lyricsto "melody" {
      A -- men.

      % Я́ -- ко да Ца -- ря́ всех по -- ды́ -- мем,
      That we may re -- ceive the King of all,

      % а́н -- гель -- ски -- ми не -- ви́ -- ди -- мо
      % до -- ри -- но -- си́ -- ма чи́ -- нми.
      а́н -- гель -- ски -- ми не -- ви́ -- ди -- мо
      до -- ри -- но -- си́
      % Who com -- eth in -- vis -- i -- bly up -- borne
      % in tri -- umph by the
      of an -- gels.

      % Al -- le -- lu -- i -- a, al -- le -- lu -- i -- a, al -- le -- lu -- i -- a.
    }
  >>
}