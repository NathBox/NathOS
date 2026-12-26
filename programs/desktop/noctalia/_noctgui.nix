# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/nath/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./_noctgui.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    bar.default = {
      background_opacity = 0.7699999827891588;
      capsule = true;
      capsule_thickness = 0.699999988079071;
      center = [ "bar" "clock" "media" ];
      concave_edge_corners = false;
      end = [ "status" "battery" "tray" "volume" ];
      font_family = "Noto Sans";
      font_weight = 600;
      margin_edge = 8;
      margin_ends = 250;
      monitor.HDMI-A-1 = {
        center = [ "clock" "bar_2" ];
        end = [ "status_2" "battery" "tray" "volume" ];
        margin_ends = 200;
        scale = 1.0000000074505806;
        start = [ "launcher" "workspaces" "media" "todo" ];
      };
      padding = 7;
      radius = 19;
      scale = 1.1500000096857548;
      start = [ "launcher" "workspaces" "todo" ];
      thickness = 40;
      widget_spacing = 8;
    };
    config_version = 20;
    control_center = {
      calendar.show_events_card = false;
      hidden_tabs = [ "weather" ];
      media.show_visualizer = false;
      shortcuts = [
        {
          type = "tausif/ncs-visualizer:toggle";
        }
        {
          type = "bluetooth";
        }
        {
          type = "wallpaper";
        }
        {
          type = "detluck/performance-plus:shortcut";
        }
        {
          type = "noctalia/timer:toggle";
        }
        {
          type = "dmopp/settings-to-nix:export";
        }
      ];
      show_avatar_border = false;
      show_shortcut_labels = false;
      sidebar = "none";
      sidebar_section = "none";
    };
    desktop_widgets = {
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        desktop-widget-0000000000000006 = {
          box_height = 0.0;
          box_width = 0.0;
          cx = 386.0;
          cy = 518.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings.background = false;
          type = "tausif/ncs-visualizer:orb";
        };
        desktop-widget-0000000000000008 = {
          box_height = 256.0;
          box_width = 720.0;
          cx = 856.0000610351562;
          cy = 844.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = -0.0;
          type = "alitura/desktop-lyrics:lyrics";
        };
        desktop-widget-0000000000000009 = {
          box_height = 192.0;
          box_width = 480.0;
          cx = 336.0;
          cy = 194.0;
          output = "HDMI-A-1";
          placement_height = 900.0;
          placement_width = 1600.0;
          rotation = 0.0;
          settings.hide_when_no_media = true;
          type = "media_player";
        };
        desktop-widget-000000000000000a = {
          box_height = 0.0;
          box_width = 0.0;
          cx = 974.4999389648438;
          cy = 285.5;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          type = "styrish/modernclock:clock";
        };
      };
      widget_order = [
        "desktop-widget-0000000000000006"
        "desktop-widget-0000000000000008"
        "desktop-widget-0000000000000009"
        "desktop-widget-000000000000000a"
      ];
    };
    lockscreen_widgets = {
      enabled = false;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@DP-2" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 800.0;
          cy = 718.0;
          output = "HDMI-A-1";
          placement_height = 900.0;
          placement_width = 1600.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
      };
      widget_order = [ "lockscreen-login-box@DP-2" "lockscreen-login-box@HDMI-A-1" ];
    };
    osd.kinds = {
      lock_keys = false;
      media = false;
      privacy = false;
    };
    plugin_settings = {
      "dmopp/nixos-updates" = {
        check_flatpak = false;
        flake_dir = "~/NathOS";
        notify = false;
        panel_placement = "floating";
        panel_position = "auto";
        terminal = "alacritty -e";
        update_command = "update";
      };
      "dmopp/settings-to-nix".target_path = "/home/nath/NathOS/programs/desktop/noctalia/_noctgui.nix";
      "miixz/reaction".sticker_path = "/home/nath/Pictures/guido2.jpg";
      "tausif/ncs-visualizer" = {
        color = "on_hover";
        fps = "120";
        glow_color = "hover";
        glow_mode = "theme";
        hide_when_idle = true;
        idle_seconds = 3;
      };
    };
    plugins.enabled = [
      "thaer99ob/default-apps"
      "noctalia/timer"
      "nilsonlinux/world-radio"
      "tausif/ncs-visualizer"
      "dmopp/nixos-updates"
      "mezoahmedii/quranwidget"
      "dmopp/settings-to-nix"
      "0b10headedcalf/obsidian-vault-switcher"
      "tordex/processes"
      "noctalia/lyrics"
      "detluck/performance-plus"
      "nightwatch75/file-search"
      "3dprogramin/mullvad"
      "nightwatch75/todo"
      "yusuferdemyamali/quickask"
    ];
    shell = {
      animation.speed = 0.9000000134110451;
      avatar_path = "/home/nath/Pictures/profilespics/buttersstretched.jpg";
      font_family = "Noto Sans";
      launcher = {
        categories = false;
        layout = "simple";
      };
      panel = {
        control_center_placement = "floating";
        open_near_click_control_center = true;
        transparency_mode = "glass";
      };
      screenshot = {
        directory = "/home/nath/Pictures/Screenshots";
        format = "jpeg";
      };
      time_format = "{ :%-I:%M}";
    };
    system.monitor.enabled = false;
    theme = {
      builtin = "Nord";
      custom_palette = "custom";
      mode = "dark";
      source = "wallpaper";
      wallpaper_scheme = "m3-tonal-spot";
    };
    wallpaper = {
      directory = "/home/nath/Pictures/Wallpapers";
      favorite = [
        {
          builtin_palette = "Nord";
          palette_source = "builtin";
          path = "/home/nath/Pictures/Wallpapers/wallhaven_w5dgr7.jpg";
          theme_mode = "dark";
        }
        {
          palette_source = "wallpaper";
          path = "/home/nath/Pictures/Wallpapers/LamentofInnocence.jpg";
          theme_mode = "dark";
          wallpaper_scheme = "m3-tonal-spot";
        }
        {
          path = "/home/nath/Pictures/Wallpapers/goldsilveraura.jpeg";
        }
        {
          path = "/home/nath/Pictures/Wallpapers/slavesword.jpg";
        }
        {
          palette_source = "wallpaper";
          path = "/home/nath/Pictures/Wallpapers/vinlandchopwood.jpg";
          theme_mode = "dark";
          wallpaper_scheme = "m3-tonal-spot";
        }
        {
          palette_source = "wallpaper";
          path = "/home/nath/Pictures/Wallpapers/berky2.jpg";
          theme_mode = "dark";
          wallpaper_scheme = "m3-tonal-spot";
        }
        {
          palette_source = "wallpaper";
          path = "/home/nath/Pictures/Wallpapers/mulgore2.jpg";
          theme_mode = "dark";
          wallpaper_scheme = "m3-tonal-spot";
        }
      ];
      fill_mode = "stretch";
      transition = [ "fade" "stripes" "zoom" ];
    };
    weather.enabled = false;
    widget = {
      bar = {
        auto_size = true;
        enabled = false;
        hide_when_idle = true;
        hide_when_no_lyrics = true;
        max_width = 361;
        type = "noctalia/lyrics:bar";
      };
      bar_2 = {
        auto_size = true;
        hide_when_idle = true;
        hide_when_no_lyrics = true;
        type = "noctalia/lyrics:bar";
      };
      battery.enabled = false;
      clock = {
        font_family = "Noto Sans";
        font_weight = 700;
        format = "{ :%-I:%M%P %a %b %d}";
        scale = 1.05;
      };
      launcher = {
        actions = {
          left = "panel-toggle dmopp/nixos-updates:panel";
          right = "panel-toggle launcher";
        };
        capsule_padding = 2;
        custom_image = "/home/nath/Pictures/nixos_logo_icon_170910.png";
        scale = 1.4000000000000001;
      };
      media = {
        hide_when_no_media = true;
        max_length = 200;
      };
      status = {
        enabled = false;
        show_label = false;
        type = "3dprogramin/mullvad:status";
      };
      status_2.type = "3dprogramin/mullvad:status";
      todo = {
        enabled = false;
        type = "nightwatch75/todo:todo";
      };
      workspaces = {
        font_family = "Noto Sans";
        font_scale = 1.09;
        font_weight = 700;
        hide_when_empty = true;
        pill_scale = 0.9500000000000001;
        scale = 0.95;
      };
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
