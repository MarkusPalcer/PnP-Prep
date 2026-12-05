% pnpcards.cls: Class to create flash-card-like documents
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pnpcards}[2026/12/05 Custom flash cards]

\newif\ifpnpcards@aFiveCards
\pnpcards@aFiveCardsfalse
\newif\ifpnpcards@aFiveImposed
\pnpcards@aFiveImposedfalse
\DeclareOption{a6cards}{\pnpcards@aFiveCardsfalse\pnpcards@aFiveImposedfalse}
\DeclareOption{a5cards}{\pnpcards@aFiveCardstrue\pnpcards@aFiveImposedfalse}
\DeclareOption{a5imposed}{\pnpcards@aFiveCardstrue\pnpcards@aFiveImposedtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass{article}
\ifpnpcards@aFiveImposed
    \RequirePackage{pnpcards-layout-a5imposed}
\else\ifpnpcards@aFiveCards
    \RequirePackage{pnpcards-layout-a5cards}
\else
    \RequirePackage{pnpcards-layout-a6cards}
\fi\fi
\RequirePackage{pnpcards-common}
\pnpcards@SetupLayout
