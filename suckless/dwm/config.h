/* See LICENSE file for copyright and license details. */

#include <X11/XF86keysym.h>
#define OPAQUE 0xffU


/* ──────────────────────────────── Appearance ──────────────────────────────── */
static const unsigned int borderpx        = 2;   /* border pixel of windows */
static const unsigned int tabModKey       = 0x40;
static const unsigned int tabCycleKey     = 0x17;
static const unsigned int snap            = 32;  /* snap pixel */
static const int          swallowfloating = 0;   /* 1 means swallow floating windows by default */

static const unsigned int gappih          = 2;   /* horiz inner gap between windows */
static const unsigned int gappiv          = 2;   /* vert inner gap between windows */
static const unsigned int gappoh          = 2;   /* horiz outer gap between windows and screen edge */
static const unsigned int gappov          = 2;   /* vert outer gap between windows and screen edge */
static const int          smartgaps       = 0;   /* 1 means no outer gap when there is only one window */

static const int          showbar         = 1;   /* 0 means no bar */
static const int          topbar          = 1;   /* 0 means bottom bar */
static const char *fonts[] = {
    "JetBrains Mono Nerd Font:size=11:antialias=true:autohint=true"
};

static const char dmenufont[]             = "JetBrains Mono Nerd Font:size=11";


/* DWM colors (Tokyo Night - Night variant) */
static const char col_bg[]          = "#1a1b26"; /* background */
static const char col_fg[]          = "#c0caf5"; /* foreground */

static const char col_tag_fg[]      = "#1a1b26"; /* selected tag fg */
static const char col_tag_bg[]      = "#7aa2f7"; /* selected tag bg (Tokyo blue) */

static const char col_border_norm[] = "#414868"; /* inactive window border */
static const char col_text_norm[]   = "#a9b1d6"; /* inactive window text */

static const char col_border_sel[]  = "#7aa2f7"; /* active border */
static const char col_text_sel[]    = "#c0caf5"; /* active text */

/* ──────────────────────────────── DWM Color Schemes ──────────────────────────────── */
static const char *colors[][3] = {
	/*               fg             bg         border         */
	[SchemeNorm]    = { col_text_norm, col_bg, col_border_norm },
	[SchemeSel]     = { col_text_sel,  col_bg, col_border_sel  },
	[SchemeTagNorm] = { col_text_norm, col_bg, col_border_norm },
	[SchemeTagSel]  = { col_tag_fg,    col_tag_bg, col_border_sel },
};

/* ──────────────────────────────── Tagging ──────────────────────────────── */
static const char *tags[] = { "1", "2", "3", "4", "5", "6", "7", "8", "9" };
static const char *defaulttagapps[] = { NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL };

static const Rule rules[] = {
	/* class        instance    title           tags mask  isfloating  isterminal  noswallow  monitor */
	{ "Lf",         NULL,       NULL,           0,         0,          1,          0,         -1 },
	{ "Nsxiv",      NULL,       NULL,           0,         0,          0,          0,         -1 },
	{ NULL,         NULL,       "Event Tester", 0,         0,          0,          1,         -1 }, /* xev */
};

/* ──────────────────────────────── Window Following ──────────────────────────────── */
#define WFACTIVE   '>'
#define WFINACTIVE ' '
#define WFDEFAULT  WFINACTIVE

/* ──────────────────────────────── Audio Control ──────────────────────────────── */

static const char *upvol[]   = { "pactl", "set-sink-volume", "@DEFAULT_SINK@", "+5%", NULL };
static const char *downvol[] = { "pactl", "set-sink-volume", "@DEFAULT_SINK@", "-5%", NULL };
static const char *mutevol[] = { "pactl", "set-sink-mute", "@DEFAULT_SINK@", "toggle", NULL };
static const char *mutemic[] = { "pactl", "set-source-mute", "@DEFAULT_SOURCE@", "toggle", NULL};

// static const char *upvol[]   = { "/usr/bin/pactl", "set-sink-volume", "0", "+10%", NULL };
// static const char *downvol[] = { "/usr/bin/pactl", "set-sink-volume", "0", "-10%", NULL };
// static const char *mutevol[] = { "/usr/bin/pactl", "set-sink-mute",   "0", "toggle", NULL };
// static const char *mutemic[] = { "/usr/bin/pactl", "set-source-mute", "1", "toggle", NULL };

/* ──────────────────────────────── Layouts ──────────────────────────────── */
static const float mfact         = 0.55; /* factor of master area size [0.05..0.95] */
static const int   nmaster       = 1;    /* number of clients in master area */
static const int   resizehints   = 1;    /* 1 means respect size hints in tiled resizals */
static const int   lockfullscreen= 1;    /* 1 will force focus on the fullscreen window */

#define FORCE_VSPLIT 1 /* nrowgrid layout: force two clients to always split vertically */
#include "tatami.c"
#include "vanitygaps.c"

static const Layout layouts[] = {
	/* symbol                                    arrange function */
	{ "[ T ]",                                               tile },                   /* default */
	{ "[ F ]",                                               NULL },                   /* floating */
	{ "[ M ]",                                            monocle },
	{ "[ @ ]",                                             spiral },
	{ "[ D ]",                                            dwindle },
	{ "[ Deck ]",                                            deck },
	{ "[ BStack_Vertical ]",                               bstack },
	{ "[ BStack_Horizontal ]",                        bstackhoriz },
	{ "[ Grid ]",                                            grid },
	{ "[ NGrid ]",                                       nrowgrid },
	{ "[ HGrid ]",                                      horizgrid },
	{ "[ GlessGrid ]",                                gaplessgrid },
	{ "[ CMaster ]",                               centeredmaster },
	{ "[ CFloating ]",                     centeredfloatingmaster },
	{ "[ Tatami ]",                                        tatami },
	{ NULL,                                                  NULL },
};

/* ──────────────────────────────── Key Definitions ──────────────────────────────── */
#define MODKEY Mod4Mask
#define TAGKEYS(KEY, TAG) \
	{ MODKEY,                       KEY, view,       {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask,           KEY, toggleview, {.ui = 1 << TAG} }, \
	{ MODKEY|ShiftMask,             KEY, tag,        {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask|ShiftMask, KEY, toggletag,  {.ui = 1 << TAG} }

#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }

/* ──────────────────────────────── Commands ──────────────────────────────── */
static char dmenumon[2] = "0";
static const char *dmenucmd[]                 = { "dmenu_run", "-m", dmenumon, "-fn", dmenufont, "-nb", col_bg, "-nf", col_text_norm, "-sb", col_border_sel, "-sf", col_tag_fg, NULL };
static const char *termcmd[]                  = { "st", NULL };
static const char *firefox[]                  = { "firefox", NULL };
static const char *qutebrowser[]              = { "qutebrowser", NULL };
static const char *chromium[]                 = { "chromium", "--test-type", NULL };
static const char *nvim[]                     = { "st", "-e", "nvim", NULL };
static const char *viewimgcmd[]               = { "st", "-e", "view-img", NULL };


#include "movestack.c"

/* ──────────────────────────────── Key Bindings ──────────────────────────────── */
static const Key keys[] = {
	/* modifier                     key            function             argument */
	{ MODKEY|ShiftMask,             XK_p,          spawn,               SHCMD("jmtpfs ~/Phone && st -e lf ~/Phone") },
	{ MODKEY|ControlMask,           XK_p,          spawn,               SHCMD("fusermount3 -u ~/Phone") },

	/* ── Power & HDD ── */
    { MODKEY|ShiftMask,             XK_Escape,     spawn,               SHCMD("~/.local/bin/scripts/powermenu.sh") },

	/* ── File Managers ── */
	{ MODKEY,                       XK_f,          spawn,               SHCMD("st -e lfub ~") },

	/* ── Volume ── */
	{ 0, XF86XK_AudioLowerVolume,                  spawn,               { .v = downvol } },
	{ 0, XF86XK_AudioMute,                         spawn,               { .v = mutevol } },
	{ 0, XF86XK_AudioRaiseVolume,                  spawn,               { .v = upvol } },
    { 0, XF86XK_AudioMicMute,                      spawn,               {.v = mutemic } },

	/* ── Music Player ── */
	{ MODKEY|ShiftMask,             XK_m,         spawn,                SHCMD("~/.local/bin/scripts/mpd-rmpc.sh") },

    /* -- Image Viewer -- */
    { MODKEY|ControlMask,           XK_i,spawn,  {.v = viewimgcmd } },


	/* ── Cycle Layout ── */
	{ ControlMask,                  XK_Left,  cyclelayout, {.i = -1} },
	{ ControlMask,                  XK_Right, cyclelayout, {.i = +1} },

	/* ── Cycle Tag ── */
	{ ShiftMask,                    XK_Left,  cycleview, {1} },
	{ ShiftMask,                    XK_Right, cycleview, {0} },

	/* ── Cycle Windows ── */
	{ MODKEY,                       XK_Left,  focusstack, {.i = -1} },
	{ MODKEY,                       XK_Right, focusstack, {.i = +1} },

	/* ── Move Window on Monitor ── */
	{ Mod1Mask,                      XK_Left,  movestack, {.i = -1} },
	{ Mod1Mask,                      XK_Right, movestack, {.i = +1} },

	/* ── Scratchpad ── */
	{ MODKEY,                       XK_minus, scratchpad_show, {0} },
	{ MODKEY|ShiftMask,             XK_minus, scratchpad_hide, {0} },
	{ MODKEY,                       XK_equal, scratchpad_remove, {0} },

	/* ── Screenshot ── */
	// { 0,                            XK_Print,     spawn,                 SHCMD("st -e ~/.local/bin/scripts/screenshot.sh") },
	// { ShiftMask,                    XK_Print,     spawn,                 SHCMD("st -e ~/.local/bin/scripts/screenshot.sh -s") },
	// { Mod1Mask,                     XK_Print,     spawn,                 SHCMD("st -e ~/.local/bin/scripts/recorder.sh") },

	/* ── System Tools ── */


	{ MODKEY,                       XK_a, spawn, SHCMD("st -e ~/.local/bin/scripts/operation/audioctl") },


	{ MODKEY|ControlMask,           XK_b, spawn, SHCMD("st -e btclt") },
	{ ControlMask,                  XK_b, spawn, SHCMD("st -e bton") },
	{ Mod1Mask,                     XK_b, spawn, SHCMD("st -e btoff") },
	{ MODKEY|Mod1Mask,              XK_b, spawn, SHCMD("st -e btop") },

	/* ── Vanity Gaps ── */
	{ MODKEY|ShiftMask,             XK_h, setcfact, {.f = +0.25} },
	{ MODKEY|ShiftMask,             XK_l, setcfact, {.f = -0.25} },
	{ MODKEY|ShiftMask,             XK_o, setcfact, {.f =  0.00} },
	{ MODKEY|Mod1Mask,              XK_u, incrgaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_u, incrgaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_i, incrigaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_i, incrigaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_o, incrogaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_o, incrogaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_6, incrihgaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_6, incrihgaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_7, incrivgaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_7, incrivgaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_8, incrohgaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_8, incrohgaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_9, incrovgaps, {.i = +1} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_9, incrovgaps, {.i = -1} },
	{ MODKEY|Mod1Mask,              XK_0, togglegaps, {0} },
	{ MODKEY|Mod1Mask|ShiftMask,    XK_0, defaultgaps, {0} },

	/* ── Default Applications ── */
	{ MODKEY,                       XK_s, spawndefault, {0} },

	/* ── Fullscreen ── */
	{ MODKEY|ControlMask,           XK_f, fullscreen, {0} },

	/* ── Toggle Follow ── */
	{ MODKEY|ShiftMask,             XK_f, togglefollow, {0} },

	/* ── Hidden Tags ── */
	{ MODKEY,                       XK_v, togglehidevacant, {0} },

    /* Microphone toggles */
    { ControlMask,                  XK_m, spawn, SHCMD("toggle-usb-mic.sh") },
    { Mod1Mask,                     XK_m, spawn, SHCMD("toggle-rear-mic.sh") },

	/* ── Apps ── */
	{ MODKEY,                       XK_w, spawn, {.v = chromium} },
	{ ControlMask,                  XK_w, spawn, {.v = qutebrowser} },
	{ Mod1Mask,                     XK_w, spawn, {.v = firefox} },
	{ MODKEY,                       XK_d, spawn, {.v = dmenucmd} },
	{ MODKEY,                       XK_Return, spawn, {.v = termcmd} },
	{ MODKEY|ShiftMask,             XK_Return, spawn, {.v = nvim} },
	{ ControlMask,                  XK_Return, spawn,                    SHCMD("st -e ~/.local/bin/scripts/operation/code") },
	{ MODKEY|Mod1Mask,              XK_Return, spawn,                    SHCMD("st -e ~/.local/bin/scripts/operation/tmux-sessionizer") },
	{ MODKEY|ShiftMask,             XK_n, spawn,                         SHCMD("st -e ~/.local/bin/scripts/operation/zoxide_openfiles_nvim.sh") },
	{ MODKEY|ControlMask,           XK_n, spawn,                         SHCMD("st -e ~/.local/bin/scripts/operation/fzf_listoldfiles.sh") },

//	{ MODKEY|Mod1Mask,              XK_m, spawn,                         SHCMD("st -e ~/.local/bin/scripts/defaultOptimizationSetup")}, /* Lists Mannual */
	{ MODKEY|Mod1Mask,              XK_p, spawn,                         SHCMD("st -e ~/.local/bin/scripts/operation/preview")}, /* Lists Preview */


	/* ── Window Management ── */
	{ MODKEY,                       XK_b, togglebar, {0} },
	{ MODKEY,                       XK_i, incnmaster, {.i = +1} },
	{ MODKEY,                       XK_p, incnmaster, {.i = -1} },
	{ MODKEY,                       XK_h, setmfact, {.f = -0.05} },
	{ MODKEY,                       XK_l, setmfact, {.f = +0.05} },
	{ MODKEY,                       XK_z, zoom, {0} },
	{ MODKEY,                       XK_Tab, view, {0} },
	{ MODKEY,                       XK_q, killclient, {0} },

	/* ── Layout Switching ── */
	{ MODKEY,                       XK_t, setlayout, {.v = &layouts[0]} },
	{ MODKEY|Mod1Mask,              XK_f, setlayout, {.v = &layouts[1]} },
	{ MODKEY,                       XK_m, setlayout, {.v = &layouts[2]} },
	{ MODKEY,                       XK_r, setlayout, {.v = &layouts[3]} },
	{ MODKEY|ShiftMask,             XK_r, setlayout, {.v = &layouts[4]} },
	{ MODKEY|ShiftMask,             XK_t, setlayout, {.v = &layouts[14]} },
	{ MODKEY,                       XK_space, setlayout, {0} },
	{ MODKEY|ShiftMask,             XK_space, togglefloating, {0} },

	/* ── Tags ── */
	{ MODKEY,                       XK_0, view, {.ui = ~0} },
	{ MODKEY|ShiftMask,             XK_0, tag,  {.ui = ~0} },
	TAGKEYS(XK_1, 0),
	TAGKEYS(XK_2, 1),
	TAGKEYS(XK_3, 2),
	TAGKEYS(XK_4, 3),
	TAGKEYS(XK_5, 4),
	TAGKEYS(XK_6, 5),
	TAGKEYS(XK_7, 6),
	TAGKEYS(XK_8, 7),
	TAGKEYS(XK_9, 8),

	/* ── Quit / Misc ── */
	{ MODKEY|ShiftMask,             XK_q, quit, {0} },
	{ MODKEY,                       XK_o, winview, {0} },
	{ Mod1Mask,                     XK_Tab, alttab, {0} },
	{ MODKEY|Mod1Mask,              XK_l, spawn, SHCMD("slock") },
};


/* ──────────────────────────────── Mouse Buttons ──────────────────────────────── */
static const Button buttons[] = {
	/* click            event mask   button   function        argument */
	{ ClkLtSymbol,      0,           Button1, setlayout,      {0} },
	{ ClkLtSymbol,      0,           Button3, setlayout,      {.v = &layouts[2]} },

	{ ClkFollowSymbol,  0,           Button1, togglefollow,   {0} },

	{ ClkWinTitle,      0,           Button2, zoom,           {0} },
	{ ClkStatusText,    0,           Button2, spawn,          {.v = termcmd} },
	{ ClkClientWin,     MODKEY,      Button1, movemouse,      {0} },
	{ ClkClientWin,     MODKEY,      Button2, togglefloating, {0} },
	{ ClkClientWin,     MODKEY,      Button3, resizemouse,    {0} },
	{ ClkTagBar,        0,           Button1, view,           {0} },
	{ ClkTagBar,        0,           Button3, toggleview,     {0} },
	{ ClkTagBar,        MODKEY,      Button1, tag,            {0} },
	{ ClkTagBar,        MODKEY,      Button3, toggletag,      {0} },
};
