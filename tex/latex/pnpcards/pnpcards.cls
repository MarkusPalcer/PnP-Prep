% pnpcards.cls: Class to create flash-card-like documents
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pnpcards}[2026/12/05 Custom flash cards]

\newif\ifpnpcards@aFiveCards
\pnpcards@aFiveCardsfalse
\newif\ifpnpcards@aFiveImposed
\pnpcards@aFiveImposedfalse
\newif\ifpnpcards@aFourImposed
\pnpcards@aFourImposedfalse
\DeclareOption{a6cards}{\pnpcards@aFiveCardsfalse\pnpcards@aFiveImposedfalse\pnpcards@aFourImposedfalse}
\DeclareOption{a5cards}{\pnpcards@aFiveCardstrue\pnpcards@aFiveImposedfalse\pnpcards@aFourImposedfalse}
\DeclareOption{a5imposed}{\pnpcards@aFiveCardstrue\pnpcards@aFiveImposedtrue\pnpcards@aFourImposedfalse}
\DeclareOption{a4imposed}{\pnpcards@aFiveCardstrue\pnpcards@aFiveImposedtrue\pnpcards@aFourImposedtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass{article}
\ifpnpcards@aFourImposed
    \RequirePackage{pnpcards-layout-a4imposed}
\else\ifpnpcards@aFiveImposed
    \RequirePackage{pnpcards-layout-a5imposed}
\else\ifpnpcards@aFiveCards
    \RequirePackage{pnpcards-layout-a5cards}
\else
    \RequirePackage{pnpcards-layout-a6cards}
\fi\fi\fi
\RequirePackage{pnpcards-common}
\RequirePackage{pnp-defaults}
\pnpcards@SetupLayout
