\include "common.ly"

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

\paper {

  oddHeaderMarkup = \markup {
    \if \on-first-page \fill-line {
      \null
      \center-column {
        \fontsize #4 \bold "Tatăl nostru"
        "The Lord's Prayer"
      }
      \right-column {
        \fontsize #8 \bold "X21"
        "N. Moldoveanu"
      }
    }
    \if \should-print-page-number \fill-line {
      \null
      \line { X21 - \fromproperty #'page:page-number-string }
    }
  }

  evenHeaderMarkup = \markup {
    \if \should-print-page-number \fill-line {
      \line { X21 - \fromproperty #'page:page-number-string }
      \null
    }
  }
}

\layout {
  ragged-last = ##f
}
\paper {
  % systems-per-page = 5
}

\score {
  <<
    \new Staff <<
      \new Voice = "soprano" \relative c''
      {
        \key g \major
        \voiceOne
        \time 4/4
        \omit Staff.TimeSignature
        \cadenzaOn

        d2 b4 d2 b \bar "|"
        c2 (b4) a b c d (c) b2. \bar "|"
        d4 e2 d4 e d2 c4 d b2. \bar "|"
        \break
        d2 c4 b  c d e e d2 \bar "|"
        d2 c4 d e e d2. \bar "|"
        d4 e c d2 c4 b a b2. \bar "|"
        \break
        d2 b4 d2 b2 \bar "|"
        c4 b c b a2 \bar "|"
        c2 (b4) a b c d (c) b2 \bar "|"
        d4 d e2 d4
        \break
        e2 d2 \bar "|"
        d4 e d8 c d2 b4 \bar "|"
        d4 e c d c8 ([b]) a2. \bar "|"
        b4 c2 b4 c d (c) b2 \bar "|"
        \break
        d4 e4 c d c8 b a2 \bar "|"
        b4 c d (c) b2 \bar "|"
        d4 d d d e2 d4 e d2 c b2. \bar "|."


      }
      \new Voice = "alto" \relative c'
      {
        \voiceTwo


      }
    >>

    \new Lyrics \lyricsto "soprano" {

    Ta -- tăl nos -- tru, ca -- re ești în ce -- ruri,
    Sfin -- țeas -- că -- se nu -- me -- le Tău;
    Vi -- e îm -- pă -- ră -- ți -- a Ta,
    Fa -- că -- se vo -- ia Ta,
    Pre -- cum în cer și pe pă -- mânt.
    Pâi -- nea noas -- tră cea de-a pu -- ru -- rea
    Dă -- ne-o no -- uă as -- tăzi.
    Și ne iar -- tă no -- uă gre -- șe -- li -- le noas -- tre,
    Pre -- cum și noi ier -- tăm gre -- și -- ți -- lor noș -- tri.
    Și nu ne du -- ce pe noi în is -- pi -- tă,
    Ci ne iz -- bă -- veș -- te de cel vi -- clean.
    }
    \new Lyrics \lyricsto "soprano" {
      Ta -- tel nos -- tru,
      ka -- re yesh in che --   ru,
      Sfin --   tya -- ka -- se nu -- meh -- le teh;
      Vi -- eh em -- pa -- ra -- tsi -- ah tah,
      Fa -- ka -- se vo -- yah tah,
      Pre -- koom in cher shi peh pa -- munt.
      Peh -- ne nos -- tra cha deh pu -- ru -- ra
      Deh -- ne-oh no -- uh ahs -- tuhz.
      Shi ne yar -- ta no -- a
      gre -- sheh -- li -- leh nos -- treh,
      Pre -- koom shi no yer -- tehm
      gre -- shi -- ti -- lor nos -- tri.
      Shi nu ne du -- che pe noy
      in ees -- pi -- tuh,
      Chi ne iz -- ba -- vesh -- teh deh chel vil -- klahn.
    }

    % \new Staff <<

    %   \new Voice = "tenor" \relative c'
    %   {
    %     \key g \major
    %     \voiceOne
    %     % \clef "treble_8"
    %     \clef bass
    %     \omit Staff.TimeSignature
    %   }

    %   \new Voice = "bass" \relative c
    %   {
    %     \voiceTwo
    %   }
    % >>

  >>
}


% \markup \fontsize #3 { \vspace #2 "Romanian:"}
% \markup {
%   \override #'(line-width . 42)
%   \column
%   {
%     \vspace #0.5 \wordwrap {
%       Tatăl nostru, care ești în ceruri,
%     } \vspace #0.5 \wordwrap {
%       Sfințească-se numele Tău;
%     } \vspace #0.5 \wordwrap {
%       Vie împărăția Ta,
%     } \vspace #0.5 \wordwrap {
%       Facă-se voia Ta,
%     } \vspace #0.5 \wordwrap {
%       Precum în cer și pe pământ.
%     } \vspace #0.5 \wordwrap {
%       Pâinea noastră cea de-a pururea
%     } \vspace #0.5 \wordwrap {
%       Dă-ne-o nouă astăzi.
%     } \vspace #0.5 \wordwrap {
%       Și ne iartă nouă greșelile noastre,
%     } \vspace #0.5 \wordwrap {
%       Precum și noi iertăm greșiților noștri.
%     } \vspace #1.1 \wordwrap {
%       Și nu ne duce pe noi în ispită,
%     } \vspace #0.5 \wordwrap {
%       Ci ne izbăvește de cel viclean.
%     }
%   }
%   \hspace #8
%   \override #'(line-width . 48)
%   \column
%   {
%   }
% }