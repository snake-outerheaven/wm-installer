-- xmonad, Gruvbox dark: three columns, gaps and a grid menu (Super+g)
import System.Exit (exitSuccess)
import XMonad
import XMonad.Actions.GridSelect
import XMonad.Hooks.DynamicLog
import XMonad.Hooks.ManageDocks
import XMonad.Layout.MultiToggle
import XMonad.Layout.MultiToggle.Instances
import XMonad.Layout.Spacing
import XMonad.Layout.ThreeColumns
import XMonad.Util.EZConfig (additionalKeysP)
import XMonad.Util.SpawnOnce (spawnOnce)

bg, fg, gray, accent, yellow :: String
bg     = "#282828"
fg     = "#ebdbb2"
gray   = "#665c54"
accent = "#d79921"
yellow = "#fabd2f"

spaces :: [String]
spaces = ["I","II","III","IV","V","VI","VII","VIII","IX"]

-- three columns with the master in the middle; Super+f toggles full screen
layouts = avoidStruts $ mkToggle (single NBFULL) $
          spacingRaw False q True q True $
          ThreeColMid 1 (3/100) (38/100) ||| Tall 1 (3/100) (1/2) ||| Full
  where q = Border 12 12 12 12

-- panel.sh reads the _XMONAD_LOG property
status :: X ()
status = dynamicLogString pp >>= xmonadPropLog

pp :: PP
pp = def
  { ppCurrent = \w -> "%{B" ++ accent ++ " F" ++ bg ++ "}  " ++ w ++ "  %{B- F-}"
  , ppHidden  = paint yellow . pad2
  , ppHiddenNoWindows = paint gray . pad2
  , ppLayout  = \l -> paint "#8ec07c" (last (words l))
  , ppTitle   = paint "#a89984" . shorten 60 . filter (/= '%')
  , ppSep     = "    "
  , ppWsSep   = ""
  }
  where pad2 w = "  " ++ w ++ "  "
        paint c s = "%{F" ++ c ++ "}" ++ s ++ "%{F-}"

term, browser, files, music, lock :: String
term    = "alacritty"
browser = "firefox"
files   = "alacritty -e ranger"
music   = "alacritty -e cmus"
lock    = "/usr/local/bin/i3lock -c 282828"

menu :: X ()
menu = runSelectedAction cfg
  [ ("Terminal", spawn term)
  , ("Firefox",  spawn browser)
  , ("Files",    spawn files)
  , ("Music",    spawn music)
  , ("Lock",     spawn lock)
  , ("Quit",     io exitSuccess)
  ]
  where cfg = (buildDefaultGSConfig color)
          { gs_cellwidth = 170, gs_cellheight = 56
          , gs_font = "xft:Go Mono:size=12"
          , gs_bordercolor = accent }
        color _ active = return (if active then (accent, bg)
                                           else ("#3c3836", fg))

main :: IO ()
main = xmonad $ docks def
  { modMask            = mod4Mask
  , terminal           = term
  , workspaces         = spaces
  , borderWidth        = 4
  , normalBorderColor  = "#504945"
  , focusedBorderColor = accent
  , focusFollowsMouse  = False
  , layoutHook         = layouts
  , logHook            = status
  -- spawnOnce: Super+q (restart) must not start a second panel
  , startupHook        = spawnOnce
      "command -v lemonbar >/dev/null && exec sh \"$HOME/.xmonad/panel.sh\""
  }
  `additionalKeysP`
  [ ("M-<Return>", spawn term)
  , ("M-d",   spawn "dmenu_run -fn 'Go Mono:size=11' -nb '#282828' -nf '#ebdbb2' -sb '#d79921' -sf '#282828'")
  , ("M-g",   menu)
  , ("M-w",   spawn browser)
  , ("M-e",   spawn files)
  , ("M-o",   spawn music)
  , ("M-v",   spawn "copyq toggle")
  , ("M-S-q", kill)
  , ("M-f",   sendMessage (Toggle NBFULL))
  , ("M-S-x", spawn lock)
  , ("M-S-e", io exitSuccess)
  , ("M-b",   sendMessage ToggleStruts)
  , ("<Print>", spawn "scrot -e 'mkdir -p ~/Downloads && mv $f ~/Downloads/'")
  , ("<XF86AudioRaiseVolume>",  spawn "sndioctl -q output.level=+0.1")
  , ("<XF86AudioLowerVolume>",  spawn "sndioctl -q output.level=-0.1")
  , ("<XF86AudioMute>",         spawn "sndioctl -q 'output.mute=!'")
  , ("<XF86MonBrightnessUp>",   spawn "xbacklight -inc 10")
  , ("<XF86MonBrightnessDown>", spawn "xbacklight -dec 10")
  ]
