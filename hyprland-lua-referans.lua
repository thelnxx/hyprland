-- =============================================================================
--  HYPRLANd 0.55+ — TAM LUA KONFİGÜRASYON REFERANSI
--  Kaynak: wiki.hypr.land + github.com/hyprwm/Hyprland
--  Bu dosya kopyalayıp kullanabileceğin canlı bir referanstır.
--  Her bölüm açıklamalıdır; aktif etmek için "--" yorumunu kaldır.
-- =============================================================================


-- =============================================================================
-- 0. DOSYA YAPISI & require()
-- =============================================================================
-- Konfigürasyonu birden fazla dosyaya bölmek için Lua'nın require() fonksiyonu
-- kullanılır. Yollar hyprland.lua'nın konumuna göredir.
--
-- require("keybinds")            -- ~/.config/hypr/keybinds.lua
-- require("rules/windows")       -- ~/.config/hypr/rules/windows.lua
-- require("awesomeconf.colors")  -- ~/.config/hypr/awesomeconf/colors.lua
--
-- Hata izolasyonu: Bir modülde hata olursa sadece o modül çöker,
-- tüm konfigürasyon değil.


-- =============================================================================
-- 1. ÇEVRE DEĞİŞKENLERİ — hl.env()
-- =============================================================================
-- Sözdizimi: hl.env("DEĞIŞKEN_ADI", "değer")
-- Display server başlamadan önce ayarlanır.
-- uwsm kullanıyorsan: ~/.config/uwsm/env veya ~/.config/uwsm/env-hyprland tercih et.
-- Mevcut env değerine erişmek için: os.getenv("DEĞIŞKEN")

hl.env("XCURSOR_SIZE",    "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Varolan bir değişkeni referans alarak:
-- hl.env("SSH_AUTH_SOCK", os.getenv("XDG_RUNTIME_DIR") .. "/ssh-agent.socket")

-- Faydalı Hyprland ortam değişkenleri (yorum satırı — gerekirse aç):
-- hl.env("HYPRLAND_TRACE", "1")       -- Ayrıntılı loglama
-- hl.env("HYPRLAND_NO_RT", "1")       -- Realtime önceliği devre dışı
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")  -- GPU sırası
-- hl.env("AQ_NO_MODIFIERS", "1")      -- iGPU/USB-C sorunları için
-- hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("GBM_BACKEND",       "nvidia-drm")
-- hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
-- hl.env("WLR_NO_HARDWARE_CURSORS",   "1")   -- Nvidia cursor sorunu


-- =============================================================================
-- 2. MONİTÖR AYARLARI — hl.monitor()
-- =============================================================================
-- Sözdizimi: hl.monitor({ output, mode, position, scale, ... })
--
-- Özel mode değerleri:
--   "preferred"   → monitörün tercih ettiği çözünürlük/yenileme
--   "highres"     → en yüksek çözünürlük
--   "highrr"      → en yüksek yenileme hızı
--   "auto"        → Hyprland karar verir
--
-- Özel position değerleri:
--   "auto"              → mevcut monitörlerin sağına yerleştir
--   "auto-right/left/up/down"
--   "auto-center-right/left/up/down"
--
-- transform değerleri: 0=normal, 1=90°, 2=180°, 3=270°, 4=flipped, 5=90°+flip...

-- Tüm monitörler için varsayılan (output = "" = fallback)
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Belirli monitör (elle tanımlama)
-- hl.monitor({
--     output    = "DP-1",
--     mode      = "2560x1440@144",   -- WxH@Hz
--     position  = "0x0",             -- X x Y piksel offseti
--     scale     = 1,
--     transform = 0,
--     vrr       = 0,                 -- 0=kapalı, 1=açık, 2=fullscreen-only
--     bitdepth  = 10,                -- 8 veya 10
--     cm        = "hdr",             -- renk yönetimi: "sdr", "hdr", "edid"
--     icc       = "/path/to/profile.icc",  -- per-output ICC profili (0.55+)
-- })

-- Yan yana iki monitör
-- hl.monitor({ output = "DP-1",  mode = "1920x1080", position = "0x0",    scale = 1 })
-- hl.monitor({ output = "HDMI-1",mode = "1920x1080", position = "1920x0", scale = 1 })

-- Bilinmeyen/hayalet monitörü devre dışı bırak (Unknown-1 sorunu)
-- hl.monitor({ output = "Unknown-1", disabled = true })

-- Monitörü kapatmak (mirror değil, sadece disable):
-- hl.monitor({ output = "eDP-1", disabled = true })


-- =============================================================================
-- 3. GENEL KONFİGÜRASYON — hl.config()
-- =============================================================================
-- Birden fazla hl.config() çağrısı yapabilirsin; her çağrı sadece
-- verilen alanları günceller, geri kalanları dokunulmaz bırakır.
--
-- Renk formatları:
--   0xAARRGGBB      → hex (ör: 0xee1a1a1a)
--   "rgb(RRGGBB)"   → hex string
--   "rgba(RRGGBBAA)"→ hex string + alpha
--   "rgba(R,G,B,A)" → decimal (boşluk yok!)

hl.config({

    -- -------------------------------------------------------------------------
    -- general: pencere kenar boşlukları, kenarlıklar, sürükleme davranışı
    -- -------------------------------------------------------------------------
    general = {
        gaps_in              = 5,      -- pencereler arası boşluk (px)
        gaps_out             = 20,     -- ekran kenarı boşluğu (px)
        gaps_workspaces      = 0,      -- workspace geçişinde ek gap
        border_size          = 2,      -- kenarlık kalınlığı (px)
        no_border_on_floating= false,  -- floating pencerelerde kenarlık kapat
        resize_on_border     = false,  -- kenarlığa tıklayarak yeniden boyutlandır
        extend_border_grab_area = 15,  -- kenarlık yakalama alanı genişliği
        hover_icon_on_border = true,   -- kenarlık üzerinde ikon göster
        allow_tearing        = false,  -- tearing izni (oyunlar için)
        layout               = "dwindle", -- varsayılan layout: dwindle / master / scrolling

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
            nogroup_border  = "rgba(ff5500ff)",
            nogroup_border_active = "rgba(ff6600ff)",
        },

        snap = {
            enabled          = false,  -- snap-to-edge/window aktif
            window_gap       = 10,     -- snap mesafesi (pencere-pencere, px)
            monitor_gap      = 10,     -- snap mesafesi (pencere-ekran, px)
            border_overlap   = false,  -- kenarlıkların üst üste gelmesi
        },
    },

    -- -------------------------------------------------------------------------
    -- decoration: görsel efektler — blur, shadow, opacity, rounding
    -- -------------------------------------------------------------------------
    decoration = {
        rounding       = 10,     -- köşe yuvarlaklığı (px, 0 = kapalı)
        rounding_power = 2.0,    -- yuvarlaklık eğimi (2.0 = dairesel)
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
        dim_inactive     = false,  -- aktif olmayan pencereleri karart
        dim_strength     = 0.5,
        dim_special      = 0.2,   -- scratchpad'i karart
        dim_around       = 0.4,   -- fullscreen etrafını karart

        -- Glow (0.55+ yeni özellik)
        glow = {
            enabled     = false,
            radius      = 10,
            color       = 0x80ff8000,
        },

        blur = {
            enabled         = true,
            size            = 3,       -- bulanıklık çapı
            passes          = 1,       -- geçiş sayısı (arttıkça kalite ↑, GPU ↑)
            ignore_opacity  = false,
            new_optimizations = true,
            xray            = false,   -- blur katmanları arasında xray
            noise           = 0.0117,
            contrast        = 0.8916,
            brightness      = 0.8172,
            vibrancy        = 0.1696,
            vibrancy_darkness = 0.0,
            special         = false,
            popups          = false,
            popups_ignorealpha = 0.2,
        },

        shadow = {
            enabled         = true,
            range           = 4,       -- gölge mesafesi (px)
            render_power    = 3,       -- keskinlik (1-4)
            sharp           = false,   -- keskin gölge
            color           = 0xee1a1a1a,
            color_inactive  = 0x0,
            offset          = {0, 0},  -- gölge kaydırma
            scale           = 1.0,
        },
    },

    -- -------------------------------------------------------------------------
    -- animations: genel açma/kapama (detay için hl.animation() kullan)
    -- -------------------------------------------------------------------------
    animations = {
        enabled            = true,
        first_launch_animation = true,
    },

    -- -------------------------------------------------------------------------
    -- input: klavye, fare, touchpad ayarları
    -- -------------------------------------------------------------------------
    input = {
        kb_layout   = "tr",      -- klavye dili (ör: "us,tr")
        kb_variant  = "",        -- varyant (ör: "intl")
        kb_model    = "",
        kb_options  = "",        -- ör: "grp:alt_shift_toggle,caps:escape"
        kb_rules    = "",
        numlock_by_default = false,
        resolve_binds_by_sym = false,
        repeat_rate  = 25,       -- tuş tekrar hızı (hz)
        repeat_delay = 600,      -- tekrar başlama gecikmesi (ms)
        sensitivity  = 0,        -- fare hassasiyeti (-1.0 ile 1.0)
        accel_profile = "",      -- "flat" / "adaptive"
        force_no_accel = false,
        left_handed   = false,
        scroll_method = "",      -- "2fg" / "edge" / "button" / "no_scroll"
        scroll_button = 0,
        scroll_button_lock = false,
        scroll_factor = 1.0,
        natural_scroll = false,
        follow_mouse   = 1,      -- 0=kapalı,1=fare odağı,2=loose,3=fullscreen
        follow_mouse_threshold = 0,
        mouse_refocus  = true,
        focus_on_close = 0,      -- 0=history, 1=önce gelen pencere
        float_switch_override_focus = 1,
        special_fallthrough = false,
        off_window_axis_events = 1,

        touchpad = {
            disable_while_typing = true,
            natural_scroll  = false,
            scroll_factor   = 1.0,
            middle_button_emulation = false,
            clickfinger_behavior = false,
            tap_to_click    = true,
            drag_lock       = false,
            tap_button_map  = "",    -- "lrm" veya "lmr"
        },

        touchdevice = {
            transform = 0,
            output    = "",
            enabled   = true,
        },

        tablet = {
            transform   = 0,
            output      = "",
            region_position = {0, 0},
            region_size = {0, 0},
            relative_input = false,
            left_handed    = false,
            active_area_position = {0, 0},
            active_area_size     = {0, 0},
        },
    },

    -- -------------------------------------------------------------------------
    -- gestures: dokunmatik hareketler
    -- -------------------------------------------------------------------------
    gestures = {
        workspace_swipe         = false,  -- 3 parmak yatay kaydırma
        workspace_swipe_fingers = 3,
        workspace_swipe_min_fingers = false,
        workspace_swipe_distance = 300,
        workspace_swipe_touch   = false,
        workspace_swipe_invert  = true,
        workspace_swipe_min_speed_to_force = 30,
        workspace_swipe_cancel_ratio = 0.5,
        workspace_swipe_create_new  = true,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_forever = false,
        workspace_swipe_use_r   = false,
    },

    -- -------------------------------------------------------------------------
    -- group: pencere grupları (tab grupları)
    -- -------------------------------------------------------------------------
    group = {
        insert_after_current  = true,
        focus_removed_window  = true,
        drag_into_group       = 1,

        col = {
            border_active        = "rgba(0fffff7a)",
            border_inactive      = "rgba(0ffffff5)",
            border_locked_active = "rgba(ff5500ff)",
            border_locked_inactive = "rgba(ff5500ff)",
        },

        groupbar = {
            enabled          = true,
            font_family      = "",
            font_size        = 8,
            gradients        = true,
            gradient_rounding= 12,
            render_titles    = true,
            scrolling        = true,
            text_color       = 0xffffffff,
            height           = 14,
            stacked          = false,
            priority         = 3,

            col = {
                active           = "rgba(66bbff88)",
                inactive         = "rgba(00000066)",
                locked_active    = "rgba(ff5500ff)",
                locked_inactive  = "rgba(ff5500ff)",
            },
        },
    },

    -- -------------------------------------------------------------------------
    -- misc: çeşitli genel ayarlar
    -- -------------------------------------------------------------------------
    misc = {
        disable_hyprland_logo   = false,  -- logo/anime arka plan kapat
        disable_splash_rendering = false,
        col                     = { splash = 0xffffffff },
        font_family             = "",
        splash_font_family      = "",
        force_default_wallpaper = -1,     -- -1=rastgele, 0=kapalı, 1 veya 2
        vfr                     = true,   -- Artık debug altında (0.55+)
        vrr                     = 0,
        mouse_move_enables_dpms = false,
        key_press_enables_dpms  = false,
        always_follow_on_dnd    = true,
        layers_hog_keyboard_focus = true,
        animate_manual_resizes  = false,
        animate_mouse_windowdragging = false,
        disable_autoreload      = false,
        enable_swallow          = false,
        swallow_regex           = "",
        swallow_exception_regex = "",
        focus_on_activate       = false,
        mouse_move_focuses_monitor = true,
        render_ahead_of_time    = false,
        render_ahead_safezone   = 1,
        allow_session_lock_restore = false,
        background_color        = 0x111111,
        close_special_on_empty  = true,
        new_window_takes_over_fullscreen = 0,
        exit_window_retains_fullscreen = false,
        initial_workspace_tracking = 1,
        middle_click_paste      = true,
        render_unfocused_fps    = 15,
        disable_xdg_env_checks  = false,
        disable_hyprland_qtutils_check = false,
        lockdead_screen_delay   = 1000,
    },

    -- -------------------------------------------------------------------------
    -- binds: tuş bağlama davranışları
    -- -------------------------------------------------------------------------
    binds = {
        pass_mouse_when_bound    = false,
        scroll_event_delay       = 300,
        workspace_back_and_forth = false,
        allow_workspace_cycles   = false,
        workspace_center_on      = 0,
        focus_preferred_method   = 0,
        ignore_group_lock        = false,
        movefocus_cycles_fullscreen = true,
        movefocus_cycles_grouped_only = true,
        disable_keybind_grabbing = false,
        window_direction_monitor_fallback = true,
    },

    -- -------------------------------------------------------------------------
    -- cursor: imleç ayarları
    -- -------------------------------------------------------------------------
    cursor = {
        no_hardware_cursors      = false,
        no_break_fs_vrr          = false,
        min_refresh_rate         = 24,
        hotspot_padding          = 1,
        default_monitor          = "",
        inactive_timeout         = 0,   -- saniye, 0=kapalı
        no_warps                 = false,
        persistent_warps         = false,
        warp_on_change_workspace = false,
        special_fallthrough      = false,
        hide_on_key_press        = false,
        hide_on_touch            = true,
        allow_dumb_copy          = false,
        use_cpu_buffer           = 0,
        zoom_factor              = 1.0,
        zoom_rigid               = false,
    },

    -- -------------------------------------------------------------------------
    -- render: render motoru ayarları
    -- -------------------------------------------------------------------------
    render = {
        explicit_sync            = 2,  -- 0=kapalı, 1=açık, 2=auto
        explicit_sync_kms        = 2,
        direct_scanout           = false,
        expand_undersized_textures = true,
        xp_mode                  = false,
        ctm_animation            = 2,
        cm_enabled               = 2,
        cm_auto_hdr              = 2,
    },

    -- -------------------------------------------------------------------------
    -- opengl: OpenGL ayarları
    -- -------------------------------------------------------------------------
    opengl = {
        nvidia_anti_flicker  = true,
        force_introspection  = 2,
    },

    -- -------------------------------------------------------------------------
    -- xwayland: XWayland pencere köprüsü
    -- -------------------------------------------------------------------------
    xwayland = {
        use_nearest_neighbor = true,
        force_zero_scaling   = false,  -- HiDPI için true yap
    },

    -- -------------------------------------------------------------------------
    -- debug: hata ayıklama seçenekleri
    -- -------------------------------------------------------------------------
    debug = {
        overlay              = false,  -- FPS/debug overlay
        damage_blink         = false,
        disable_logs         = true,
        disable_time         = true,
        enable_stdout_logs   = false,
        manual_crash         = 0,
        suppress_errors      = false,
        watchdog_timeout     = 5,
        disable_scale_checks = false,
        error_limit          = 5,
        error_position       = 0,
        colored_stdout_logs  = true,
        vfr                  = 1,      -- misc.vfr 0.55+'ta buraya taşındı
    },

    -- -------------------------------------------------------------------------
    -- ecosystem: güvenlik & izin yönetimi
    -- -------------------------------------------------------------------------
    -- ecosystem = {
    --     enforce_permissions = true,   -- hl.permission() zorunlu hale gelir
    -- },
})

-- Dwindle layout ayarları (ayrı çağrı da yapabilirsin)
hl.config({
    dwindle = {
        pseudotile              = false,  -- NOT: 0.55'te KALDIRILDI
        preserve_split          = true,
        smart_split             = false,
        smart_resizing          = true,
        permanent_direction_override = false,
        special_scale_factor    = 1.0,
        split_width_multiplier  = 1.0,
        use_active_for_splits   = true,
        default_split_ratio     = 1.0,
        split_bias              = 0,
        precise_mouse_move      = false,
        force_split             = 0,    -- 0=akıllı, 1=sol, 2=sağ
    },
})

-- Master layout ayarları
hl.config({
    master = {
        allow_small_split       = false,
        special_scale_factor    = 1.0,
        mfact                   = 0.55,   -- master/slave oranı (0.0-1.0)
        new_status              = "slave", -- "master" / "slave" / "inherit"
        new_on_top              = false,
        new_on_active           = "none", -- "none" / "before" / "after"
        always_center_master    = false,
        smart_resizing          = true,
        drop_at_cursor          = true,
        orientation             = "left", -- "left/right/top/bottom/center"
        inherit_fullscreen      = true,
        slave_count_for_center_master = 2,
    },
})

-- Scrolling layout ayarları (0.55+ yeni)
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
        column_default_width     = 0,    -- 0=monitör genişliğinin yarısı
        center_column            = false,
    },
})


-- =============================================================================
-- 4. MONİTÖRE ÖZGÜ KONFİGÜRASYON — hl.device()
-- =============================================================================
-- Klavye/fare/touchpad cihazları için bireysel ayar.
-- Cihaz adını `hyprctl devices` ile öğrenebilirsin.
-- input.* kategorisinin tüm alt seçenekleri kullanılabilir
-- (HARIÇ: force_no_accel ve pencere yönetimi seçenekleri)

-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })
-- hl.device({
--     name           = "my-laptop-keyboard",
--     kb_layout      = "us",
--     kb_options     = "caps:escape",
--     repeat_rate    = 30,
--     repeat_delay   = 300,
-- })


-- =============================================================================
-- 5. GESTÜRLEr — hl.gesture()
-- =============================================================================
-- 0.55+ ile gelen native gesture API (trackpad/dokunmatik)

-- 3 parmak yatay kaydırma → workspace değiştir
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- scroll_move hareketi (scrolling layout için):
-- hl.gesture({
--     fingers   = 2,
--     direction = "scroll_move",
--     action    = "scroll",
-- })

-- pinch zoom (canlı zoom, 0.55+):
-- hl.gesture({
--     fingers   = 2,
--     direction = "pinch",
--     action    = "zoom",
-- })


-- =============================================================================
-- 6. İZİNLER — hl.permission()
-- =============================================================================
-- ecosystem.enforce_permissions = true ise etkin.
-- Regex ile uygulama yolu eşleştirmesi yapılır.
-- İzin türleri: "screencopy" / "plugin" / "keyboard"
-- Değerler:    "allow" / "deny"

-- hl.permission("/usr/(bin|local/bin)/grim",         "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland",
--               "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm",       "plugin",     "allow")


-- =============================================================================
-- 7. ANİMASYONLAR — hl.curve() + hl.animation()
-- =============================================================================
-- Önce eğri tanımla, sonra animasyona ata.
-- Animasyonlar ağaç yapısındadır; ayarlanmamış dallar ebeveyninden miras alır.

-- ---- Bezier eğrileri ----
-- hl.curve("isim", { type = "bezier", points = { {x1,y1}, {x2,y2} } })
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- ---- Spring (yay) eğrileri ----
-- hl.curve("isim", { type = "spring", mass = 1, stiffness = 71.26, dampening = 15.83 })
-- hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

-- ---- Animasyon ağacı ----
-- { leaf, enabled, speed, bezier/spring, style? }
-- speed: animasyon süresi (düşük = hızlı; yaklaşık ds birimi)
-- style: pencere ve layer animasyonlarında kullanılır

hl.animation({ leaf = "global",         enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",         enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle",    enabled = true,  speed = 1,    bezier = "linear",      style = "loop" })

-- Pencere animasyonları (style: slide, popin, gnomed)
hl.animation({ leaf = "windows",        enabled = true,  speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",      enabled = true,  speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",     enabled = true,  speed = 1.49, bezier = "linear",        style = "popin 87%" })
hl.animation({ leaf = "windowsMove",    enabled = true,  speed = 5,    bezier = "easeOutQuint" })

-- Katman animasyonları (style: slide, popin, fade)
hl.animation({ leaf = "layers",         enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",       enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",      enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })

-- Fade animasyonları
hl.animation({ leaf = "fade",           enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeIn",         enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",        enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fadeSwitch",     enabled = true,  speed = 0.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeShadow",     enabled = true,  speed = 0.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeDim",        enabled = true,  speed = 1.2,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeLayers",     enabled = true,  speed = 1,    bezier = "quick" })
hl.animation({ leaf = "fadeLayersIn",   enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",  enabled = true,  speed = 1.39, bezier = "almostLinear" })

-- Workspace animasyonları
hl.animation({ leaf = "workspaces",     enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",   enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut",  enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Zoom faktörü (pinch gesture ve cursor zoom için)
hl.animation({ leaf = "zoomFactor",     enabled = true,  speed = 7,    bezier = "quick" })

-- Tüm animasyonları kapatmak:
-- hl.animation({ leaf = "global", enabled = false })


-- =============================================================================
-- 8. PENCERE KURALLARI — hl.window_rule()
-- =============================================================================
-- Props (match tablosu): class, initialclass, title, initialtitle,
--   tag, xwayland, float, fullscreen, pinned, focus, workspace, pid, address
-- Effects: float, fullscreen, move, size, rounding, opacity, border_color,
--   animation, no_blur, no_rounding, no_border, no_shadow, no_focus,
--   suppress_event, pin, stayfocused, ...
--
-- Kurallar yukarıdan aşağıya değerlendirilir — sıra önemli!
-- Tüm prop'ların eşleşmesi gerekir (AND mantığı).
-- hl.window_rule() bir handle döndürür; :set_enabled(false) ile devre dışı bırakabilirsin.

-- Örnek: kitty'yi belirli konuma taşı
-- hl.window_rule({
--     name      = "move-kitty",
--     match     = { class = "kitty" },
--     move      = {100, 100},       -- X, Y koordinatı
--     animation = "popin",
-- })

-- Örnek: firefox için blur'ı kapat
-- hl.window_rule({
--     match   = { class = "firefox" },
--     no_blur = true,
-- })

-- Örnek: fullscreen pencereye kırmızı kenarlık
-- hl.window_rule({
--     match        = { fullscreen = true },
--     border_color = "rgb(FF0000) rgb(880808)",
-- })

-- Örnek: kitty için opaklık (active override inactive override fullscreen override)
-- hl.window_rule({
--     match   = { class = "kitty" },
--     opacity = "1.0 override 0.85 override 1.0 override",
-- })

-- Örnek: floating + center (popup diyaloglar için)
-- hl.window_rule({
--     match      = { class = "xdg-desktop-portal-gtk" },
--     float      = true,
--     center     = true,
--     size       = {"40%", "50%"},
-- })

-- Maximize isteklerini bastır (tüm uygulamalar)
local suppressMaximizeRule = hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)  -- devre dışı bırakmak için

-- XWayland sürükleme sorununu düzelt
hl.window_rule({
    name       = "fix-xwayland-drags",
    match      = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus   = true,
})

-- hyprland-run penceresi yerleşimi
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",   -- monitör boyutuna göreli ifade
    float = true,
})

-- Örnek: tag tabanlı opacity
-- hl.bind("SUPER + CTRL + 2", hl.dsp.window.tag({ tag = "alpha_0.2" }))
-- hl.window_rule({ match = { tag = "alpha_0.2" }, opacity = "0.2 override" })


-- =============================================================================
-- 9. KATMAN KURALLARI — hl.layer_rule()
-- =============================================================================
-- Wayland katmanları (bar, launcher, bildirim vb.) için kurallar.
-- match.namespace ile katman adını seç (hyprctl layers ile öğren).
-- Effects: blur, ignorealpha, ignorezero, dimaround, animation, no_anim

-- Waybar için blur
-- hl.layer_rule({
--     match      = { namespace = "waybar" },
--     blur       = true,
--     ignorealpha = 0.3,
-- })

-- Rofi için giriş animasyonu
-- hl.layer_rule({
--     match     = { namespace = "rofi" },
--     animation = "popin 80%",
-- })

-- Bildirimleri karartma
-- hl.layer_rule({
--     match     = { namespace = "notifications" },
--     dimaround = true,
-- })


-- =============================================================================
-- 10. WORKSPACE KURALLARI — hl.workspace_rule()
-- =============================================================================
-- Workspace seçiciler:
--   "1" / "2" / ...        → numara ile
--   "name:coding"          → isimli workspace
--   "special:scratchpad"   → özel workspace
--   "w[tv1]"               → tüm tile+1 pencereli (smart gaps için)
--   "f[1]"                 → float+1 pencereli
--   "r[2-4]"               → son kullanılan 2-4 aralığı

-- Smart gaps / "no gaps when only one window"
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- Workspace'i monitöre sabitle
-- hl.workspace_rule({
--     workspace = "name:coding",
--     monitor   = "DP-1",
--     default   = true,       -- bu monitörün varsayılan workspace'i
--     no_rounding = true,
--     decorate    = false,
--     gaps_in     = 0,
--     gaps_out    = 0,
--     no_border   = true,
-- })

-- Boş workspace açıldığında uygulama başlat
-- hl.workspace_rule({
--     workspace       = "5",
--     on_created_empty = "firefox",
-- })

-- Scratchpad başlangıç uygulaması
-- hl.workspace_rule({
--     workspace       = "special:scratchpad",
--     on_created_empty = "foot",
-- })

-- Animasyon override
-- hl.workspace_rule({ workspace = "15", animation = "slidevert", default_name = "slider" })

-- Workspace → monitör eşleşmesi (çoklu monitör)
-- hl.workspace_rule({ workspace = "1", monitor = "DP-2", default = true })
-- hl.workspace_rule({ workspace = "2", monitor = "DP-2" })
-- hl.workspace_rule({ workspace = "3", monitor = "HDMI-1", default = true })


-- =============================================================================
-- 11. AUTOSTART — hl.on("hyprland.start", ...)
-- =============================================================================
-- hl.exec_once() 0.55'te KALDIRILDI.
-- Bunun yerine "hyprland.start" event'ını dinle.
-- Config her kayıtta yeniden yüklenir; event sayesinde uygulama
-- sadece ilk başlatmada çalışır, reload'da yeniden başlamaz.

hl.on("hyprland.start", function()
    hl.exec_cmd("swaync")         -- bildirim daemon
    -- hl.exec_cmd("waybar")
    -- hl.exec_cmd("hyprpaper")
    -- hl.exec_cmd("nm-applet --indicator")
    -- hl.exec_cmd("blueman-applet")
    -- hl.exec_cmd("hypridle")
    -- hl.exec_cmd("uwsm app -- spotify.desktop")  -- uwsm ile yönetilen uygulama
end)

-- Hyprland kapanırken çalışacak şeyler:
-- hl.on("hyprland.shutdown", function()
--     hl.exec_cmd("pkill waybar")
-- end)


-- =============================================================================
-- 12. TUŞ BAĞLAMA — hl.bind()
-- =============================================================================
-- Sözdizimi: hl.bind(keys, dispatcher, flags?)
--   keys:       "SUPER + Q" veya "SUPER + SHIFT + Q" veya sadece "Print"
--   dispatcher: hl.dsp.* nesnesi ya da function
--   flags:      { locked, repeating, release, longpress, mouse, submap_universal, ... }
--
-- Modifiye tuşlar: SUPER, CTRL, SHIFT, ALT, META
-- Özel tuşlar:  "mouse:272" (LMB), "mouse:273" (RMB), "mouse_down", "mouse_up"
--               "switch:[switch-name]"
--               "code:28" (keycode ile)
--               xkbcommon-keysyms.h'den XKB_KEY_ öneki olmadan

local mainMod = "SUPER"
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "rofi"

-- Temel uygulama kısayolları
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu .. " -show drun"))

-- Pencere yönetimi
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())             -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))       -- dwindle
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximize" }))

-- Oturumu sonlandır
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
))

-- Odak yönlendirme (ok tuşları)
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Pencereyi taşı (ok tuşları)
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Workspace geçişi + pencere taşıma (döngü ile — 1-10)
for i = 1, 10 do
    local key = i % 10  -- 10 → tuş "0" olur
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Özel workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Fare ile scroll → workspace geçişi
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Fare ile sürükle/yeniden boyutlandır
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Medya tuşları (kilitli ekranda da çalışsın: locked = true)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),          { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),          { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),        { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                       { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                       { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),        { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"),  { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"),  { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),    { locked = true })

-- Bind döndürülen handle ile dinamik yönetim:
-- local myBind = hl.bind("SUPER + Z", hl.dsp.exec_cmd("app"))
-- myBind:set_enabled(false)  -- geçici olarak devre dışı bırak
-- myBind:set_enabled(true)   -- tekrar etkinleştir

-- ---- Bind flags tablosu ----
-- locked           = true   → kilitli ekranda da çalışır
-- repeating        = true   → tuş basılı tutulunca tekrarlar
-- release          = true   → tuş bırakıldığında tetiklenir (basılınca değil)
-- longpress        = true   → uzun basışta tetiklenir
-- mouse            = true   → fare düğmesi binding'leri için zorunlu
-- non_consuming    = true   → tuş olayını diğer uygulamalara ilet
-- transparent      = true   → dispatcher transparent (pass-through)
-- submap_universal = true   → her submap'te aktif (evrensel)
-- has_description  = true   → açıklama içerir (hyprctl binds çıktısı için)


-- =============================================================================
-- 13. SUBMAP (ALT KISAYOl MODU) — hl.define_submap()
-- =============================================================================
-- Normal moddan ayrı tuş bağlama katmanı oluşturur.
-- hl.dispatch(hl.dsp.submap("reset")) ile geri dön.

-- hl.bind(mainMod .. " + SHIFT + R", hl.dsp.submap("resize"))
-- hl.define_submap("resize", function()
--     hl.bind("right", function()
--         hl.dispatch(hl.dsp.window.resize({ x = 10, y = 0, relative = true }))
--         hl.dispatch(hl.dsp.submap("reset"))
--     end)
--     hl.bind("left", function()
--         hl.dispatch(hl.dsp.window.resize({ x = -10, y = 0, relative = true }))
--         hl.dispatch(hl.dsp.submap("reset"))
--     end)
--     hl.bind("Escape", hl.dsp.submap("reset"))
-- end)

-- İç içe submap örneği:
-- hl.define_submap("ana", function()
--     hl.bind("1", hl.dsp.submap("alt"))
--     hl.define_submap("alt", function()
--         hl.bind("a", hl.dsp.exec_cmd("app"))
--         hl.bind("Escape", hl.dsp.submap("reset"))
--     end)
-- end)


-- =============================================================================
-- 14. DİSPATCHER LİSTESİ — hl.dsp.*
-- =============================================================================
-- Dispatcher'lar tablo döndürür; hl.bind() veya hl.dispatch() içinde kullanılır.
-- hl.dispatch() → anında çalıştırır (bind dışında, script içinde)

-- ---- EXEC ----
-- hl.dsp.exec_cmd("komut")              → komut çalıştır
-- hl.dsp.exec_cmd("komut", { rules })   → kurallarla çalıştır (float, tile vb.)
-- hl.dsp.exit()                         → Hyprland'ı kapat (uwsm için önerilmez)

-- ---- PENCERE ----
-- hl.dsp.window.close()                 → aktif pencereyi kapat
-- hl.dsp.window.close({ window })       → belirtilen pencereyi kapat
-- hl.dsp.window.kill({ window })        → pencereyi zorla kapat
-- hl.dsp.window.float({ action = "toggle" / "set" / "unset" })
-- hl.dsp.window.fullscreen()            → tam ekran toggle
-- hl.dsp.window.fullscreen({ mode = "maximize" })  → maksimize
-- hl.dsp.window.pseudo()                → pseudo-tile (dwindle)
-- hl.dsp.window.pin()                   → workspace dışında sabitle
-- hl.dsp.window.center()                → ortaya al
-- hl.dsp.window.center({ reserved = true })
-- hl.dsp.window.move({ direction = "left/right/up/down" })
-- hl.dsp.window.move({ workspace = 3 })
-- hl.dsp.window.move({ workspace = "special:magic" })
-- hl.dsp.window.move({ monitor = "DP-1" })
-- hl.dsp.window.resize({ x = 100, y = 0, relative = true })
-- hl.dsp.window.resize({ x = 800, y = 600, relative = false })
-- hl.dsp.window.drag()                  → fare ile sürükle (mouse = true gerekir)
-- hl.dsp.window.resize()                → fare ile yeniden boyutlandır
-- hl.dsp.window.tag({ tag = "myTag" })  → tag toggle
-- hl.dsp.window.tag({ tag = "+myTag" }) → tag ekle
-- hl.dsp.window.tag({ tag = "-myTag" }) → tag kaldır
-- hl.dsp.window.opacity({ alpha = 0.8 })
-- hl.dsp.window.opacity({ alpha = 0.8, alpha_inactive = 0.5 })
-- hl.dsp.window.cycle_next()            → bir sonraki pencereye geç
-- hl.dsp.window.cycle_next({ prev = true })  → geri
-- hl.dsp.window.cycle_next({ floating = true })
-- hl.dsp.window.swap({ direction = "left" })
-- hl.dsp.window.swap({ window = "class:kitty" })
-- hl.dsp.window.focus({ window = "class:firefox" })
-- hl.dsp.window.bring_to_top()
-- hl.dsp.window.zoom()                  → pencereyi büyüt
-- hl.dsp.window.toggle_group()          → grup oluştur/dağıt
-- hl.dsp.window.move_into_group({ direction = "left" })
-- hl.dsp.window.move_out_of_group()
-- hl.dsp.window.change_group_active({ direction = "left" })  -- "b"=back
-- hl.dsp.window.consume()               → yanındaki pencereyi gruba al
-- hl.dsp.window.expel()                 → gruptan çıkar
-- hl.dsp.window.consume_or_expel({ direction = "right" })

-- ---- ODAK ----
-- hl.dsp.focus({ direction = "left/right/up/down" })
-- hl.dsp.focus({ workspace = 3 })
-- hl.dsp.focus({ workspace = "e+1" })    → relatif: sonraki
-- hl.dsp.focus({ workspace = "e-1" })    → relatif: önceki
-- hl.dsp.focus({ workspace = "name:coding" })
-- hl.dsp.focus({ workspace = "special:magic" })
-- hl.dsp.focus({ monitor = "right" })
-- hl.dsp.focus({ monitor = "DP-1" })

-- ---- WORKSPACE ----
-- hl.dsp.workspace.toggle_special("magic")   → scratchpad aç/kapat
-- hl.dsp.workspace.rename({ workspace, new_name })
-- hl.dsp.workspace.open({ workspace = "name:coding" })

-- ---- MONİTÖR ----
-- hl.dsp.monitor.toggle()               → monitörü aç/kapat
-- hl.dsp.monitor.set_scale({ scale = 1.5, monitor = "DP-1" })
-- hl.dsp.monitor.set_transform({ transform = 1, monitor = "DP-1" })

-- ---- LAYOUT ----
-- hl.dsp.layout("togglesplit")           → dwindle: bölünmeyi değiştir
-- hl.dsp.layout("swapwithmaster master") → master: masterla değiştir
-- hl.dsp.layout("cyclenext")             → master: sıradaki
-- hl.dsp.layout("orientationleft")       → master: yön değiştir
-- hl.dsp.layout("rollnext")             → scrolling: sonraki kolona git
-- hl.dsp.layout("scroll_move right 50") → scrolling: kaydır

-- ---- SUBMAP ----
-- hl.dsp.submap("reset")     → varsayılan moda dön
-- hl.dsp.submap("ismim")     → isimli submap'e geç

-- ---- CURSOR ----
-- hl.dsp.cursor.warp_to({ x = 0, y = 0 })


-- =============================================================================
-- 15. ETKİNLİK DİNLEYİCİLERİ — hl.on()
-- =============================================================================
-- Hyprland'ın dahili eventlarını dinleyerek reaktif Lua kodu yaz.
-- Birden fazla listener kaydedilebilir (birbirini ezmez).
-- Callback'ler max 100ms içinde bitmelidir (watchdog sınırı).
-- Max iç içe derinlik: 5 (sonsuz döngü koruması)

-- hl.on("event.adi", function(parametre1, parametre2, ...) ... end)

-- Sistem olayları:
-- "hyprland.start"          → başlatma tamamlandı           (parametre yok)
-- "hyprland.shutdown"        → kapatılıyor                   (parametre yok)
-- "hyprland.config_reloaded" → config yeniden yüklendi       (parametre yok)

-- Pencere olayları:
-- "window.active"            → aktif pencere değişti         (w: Window)
-- "window.open"              → yeni pencere açıldı           (w: Window)
-- "window.close"             → pencere kapandı               (w: Window)
-- "window.moved"             → pencere taşındı               (w: Window)
-- "window.moved_to_workspace"→ workspace'e taşındı          (w, ws: Window, Workspace)
-- "window.fullscreen"        → tam ekran değişti             (w: Window)
-- "window.minimize"          → küçültüldü                    (w: Window)

-- Workspace olayları:
-- "workspace.active"         → aktif workspace değişti       (ws: Workspace)
-- "workspace.created"        → yeni workspace oluştu         (ws: Workspace)
-- "workspace.destroyed"      → workspace silindi             (ws: Workspace)
-- "workspace.move_to_monitor"→ workspace monitör değiştirdi (ws, m: Workspace, Monitor)
-- "workspace.renamed"        → workspace yeniden adlandırıldı(ws: Workspace)
-- "workspace.urgent"         → urgent flag geldi             (ws: Workspace)

-- Monitör olayları:
-- "monitor.added"            → yeni monitör bağlandı         (m: Monitor)
-- "monitor.removed"          → monitör çıkarıldı             (m: Monitor)

-- Fare/klavye olayları:
-- "mouse_button"             → fare düğmesine basıldı        (btn: number)
-- "key"                      → tuşa basıldı                  (key: string)

-- Örnek — aktif pencere değişince bildirim göster:
-- hl.on("window.active", function(w)
--     hl.notification.create({
--         text     = "Odak: " .. w.title,
--         duration = 2000,
--         icon     = "ok",
--     })
-- end)

-- Örnek — workspace geçişinde koşullu işlem:
-- hl.on("workspace.active", function(ws)
--     if ws.id == 3 then
--         hl.exec_cmd("notify-send 'Workspace 3 açıldı'")
--     end
-- end)

-- Örnek — monitor bağlandığında konumlandır:
-- hl.on("monitor.added", function(m)
--     hl.dispatch(hl.dsp.monitor.set_scale({ scale = 1.5, monitor = m.name }))
-- end)


-- =============================================================================
-- 16. BİLDİRİMLER — hl.notification
-- =============================================================================
-- Hyprland'ın dahili hafif bildirim sistemi (sistem bildirimleri değil).
-- Monitörün köşesinde küçük metin popup'ları gösterir.
--
-- İkon değerleri: "ok", "error", "warning", "hint"

-- Bildirim oluştur:
-- hl.notification.create({
--     text      = "Merhaba!",
--     duration  = 3000,      -- ms (zorunlu)
--     icon      = "ok",      -- opsiyonel
--     color     = 0xff88ff88,-- opsiyonel, 0 = ikon rengi
--     font_size = 12,        -- opsiyonel
-- })

-- Tüm aktif bildirimleri al:
-- local notifs = hl.notification.get()
-- for _, n in ipairs(notifs) do
--     print(n.text)
-- end


-- =============================================================================
-- 17. ÇALIŞMA ZAMANINDA SORGULAMA
-- =============================================================================
-- hl.get_active_window()    → aktif pencereyi döndürür (HL.Window | nil)
-- hl.get_active_monitor()   → aktif monitörü döndürür (HL.Monitor)
-- hl.get_active_workspace() → aktif workspace'i döndürür (HL.Workspace)
-- hl.get_config("genel.opt")→ konfigürasyon değerini oku (ör: "general.layout")
-- hl.exec_cmd("komut")      → asenkron komut çalıştır (bind dışında)
-- hl.dispatch(dispatcher)   → dispatcher'ı anında çalıştır (bind dışında)

-- HL.Window nesnesi özellikleri (LSP ile tam liste):
--   w.title, w.class, w.address, w.pid, w.workspace (HL.Workspace),
--   w.monitor (HL.Monitor), w.float, w.fullscreen, w.position, w.size

-- HL.Monitor nesnesi:
--   m.name, m.id, m.position, m.size, m.scale, m.active_workspace

-- HL.Workspace nesnesi:
--   ws.id, ws.name, ws.monitor (HL.Monitor), ws.window_count

-- Örnek — koşullu dispatcher (aktif pencereye göre):
-- hl.bind(mainMod .. " + X", function()
--     local w = hl.get_active_window()
--     if w ~= nil and w.class == "htop" then
--         hl.dispatch(hl.dsp.window.float({ action = "set" }))
--     else
--         hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
--     end
-- end)

-- Örnek — config değerini oku ve toggle et:
-- hl.bind(mainMod .. " + G", function()
--     local gaps = hl.get_config("general.gaps_in")
--     if gaps == 0 then
--         hl.config({ general = { gaps_in = 5, gaps_out = 20 } })
--     else
--         hl.config({ general = { gaps_in = 0, gaps_out = 0 } })
--     end
-- end)


-- =============================================================================
-- 18. ÖZEL LAYOUT — hl.layout.register()
-- =============================================================================
-- Kendi layout algoritmamı Lua'da yaz, Hyprland'a kaydet.
-- Kullanım: hl.config({ general = { layout = "lua:columns" } })

-- hl.layout.register("columns", {
--     recalculate = function(ctx)
--         local n = #ctx.targets
--         if n == 0 then return end
--         for i, target in ipairs(ctx.targets) do
--             -- ctx:column(i, n) → i. kolonu n'e bölerek yerleştirir
--             target:place(ctx:column(i, n))
--         end
--     end,
--     -- layout_msg = function(msg) ... end,  -- layout dispatcher mesajları
-- })

-- ctx API:
--   ctx.area              → çalışma alanı (x, y, w, h)
--   ctx.targets           → yerleştirilecek hedef listesi
--   ctx:column(i, n)      → i. kolonu n eşit parçaya böl
--   ctx:row(i, n)         → i. satırı n eşit parçaya böl
--   ctx:grid_cell(row, col, rows, cols) → ızgara hücresi
--   ctx:split(ratio)      → alanı ikiye böl
--   target:place(area)    → pencereyi alana yerleştir
--   target.window         → HL.Window nesnesi (her zaman mevcut olmayabilir)


-- =============================================================================
-- 19. LSP AUTOCOMPLETE KURULUMU
-- =============================================================================
-- Hyprland Lua stubs (tip tanımları) oluşturulabilir:
--   cd ~/hyprland-kaynak
--   python3 meta/generateLuaStubs.py > ~/.config/hypr/hyprland-stubs.lua
--
-- Neovim (lua-language-server) için .luarc.json:
-- {
--   "workspace.library": ["~/.config/hypr"],
--   "runtime.version": "Lua 5.4"
-- }
--
-- VSCode için: Sumneko Lua extension + yukarıdaki ayarlar


-- =============================================================================
-- 20. HATA YÖNETİMİ & ACIL KISAYOLLAR
-- =============================================================================
-- Konfigürasyonda kritik hata varsa Hyprland acil modda çalışır:
--   SUPER + Q → terminal (kitty)
--   SUPER + R → launcher
--   SUPER + M → çıkış
-- Bu kısayollar config yüklenmeden önce etkin olur.
--
-- Hata türleri:
--   Lua sözdizim hatası → o dosyanın çalışması durur, popup açılır
--   Hyprland tür hatası → çalışmaya devam eder, popup açılır
--   Asenkron hata (bind içinde) → bildirim olarak gösterilir

-- =============================================================================
-- NOT: hl.config({ autogenerated = true }) satırı otomatik oluşturulan
-- konfigürasyonlarda bulunur. Sarı uyarıyı kaldırmak için bu satırı sil.
-- =============================================================================
