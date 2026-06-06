<div align="center">

<img src="https://hypr.land/assets/hyprland.svg" width="100" alt="Hyprland Logo" />

# Hyprland 0.55+ — Lua Konfigürasyon Referansı

**Tüm `hl.*` API'sinin açıklamalı, çalışan örnek kodlarla eksiksiz rehberi**

[![Hyprland](https://img.shields.io/badge/Hyprland-0.55%2B-blue?style=flat-square&logo=linux&logoColor=white)](https://hypr.land)
[![Wiki](https://img.shields.io/badge/Resmi%20Wiki-wiki.hypr.land-green?style=flat-square)](https://wiki.hypr.land)
[![Lua](https://img.shields.io/badge/Dil-Lua%205.4-purple?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org)
[![Lisans](https://img.shields.io/badge/Lisans-MIT-orange?style=flat-square)](#)

</div>

---

> [!IMPORTANT]
> **Hyprland 0.55 ile eski `hyprlang` (`.conf`) sözdizimi kaldırılmış,**  
> konfigürasyon tamamen **Lua**'ya taşınmıştır.  
> Eski `.conf` dosyaları birkaç sürüm daha çalışacak fakat migrate etmek önerilir.  
> 0.54 ve öncesi için: [0.54 Wiki Sayfaları](https://wiki.hypr.land/0.54)

---

## 📋 İçindekiler

| # | Bölüm |
|---|-------|
| 1 | [Dosya Yapısı & `require()`](#1-dosya-yapısı--require) |
| 2 | [Çevre Değişkenleri — `hl.env()`](#2-çevre-değişkenleri--hlenv) |
| 3 | [Monitör Ayarları — `hl.monitor()`](#3-monitör-ayarları--hlmonitor) |
| 4 | [Genel Konfigürasyon — `hl.config()`](#4-genel-konfigürasyon--hlconfig) |
| 5 | [Cihaz Ayarları — `hl.device()`](#5-cihaz-ayarları--hldevice) |
| 6 | [Gestürler — `hl.gesture()`](#6-gestürler--hlgesture) |
| 7 | [İzinler — `hl.permission()`](#7-i̇zinler--hlpermission) |
| 8 | [Animasyonlar — `hl.curve()` + `hl.animation()`](#8-animasyonlar--hlcurve--hlanimation) |
| 9 | [Pencere Kuralları — `hl.window_rule()`](#9-pencere-kuralları--hlwindow_rule) |
| 10 | [Katman Kuralları — `hl.layer_rule()`](#10-katman-kuralları--hllayer_rule) |
| 11 | [Workspace Kuralları — `hl.workspace_rule()`](#11-workspace-kuralları--hlworkspace_rule) |
| 12 | [Otomatik Başlatma — `hl.on("hyprland.start")`](#12-otomatik-başlatma--hlonhyprlandstart) |
| 13 | [Tuş Bağlama — `hl.bind()`](#13-tuş-bağlama--hlbind) |
| 14 | [Submap — `hl.define_submap()`](#14-submap--hldefine_submap) |
| 15 | [Dispatcher Listesi — `hl.dsp.*`](#15-dispatcher-listesi--hldsp) |
| 16 | [Etkinlik Dinleyicileri — `hl.on()`](#16-etkinlik-dinleyicileri--hlon) |
| 17 | [Bildirimler — `hl.notification`](#17-bildirimler--hlnotification) |
| 18 | [Runtime Sorgulama](#18-runtime-sorgulama) |
| 19 | [Özel Layout — `hl.layout.register()`](#19-özel-layout--hllayoutregister) |
| 20 | [LSP Autocomplete Kurulumu](#20-lsp-autocomplete-kurulumu) |
| 21 | [Hata Yönetimi & Acil Kısayollar](#21-hata-yönetimi--acil-kısayollar) |
| 22 | [0.54 → 0.55 Geçiş Kılavuzu](#22-054--055-geçiş-kılavuzu) |

---

## 1. Dosya Yapısı & `require()`

Konfigürasyon dosyası varsayılan olarak `~/.config/hypr/hyprland.lua` konumundadır.  
Farklı bir yol belirtmek için: `hyprland --config /yol/dosya.lua`

Konfigürasyonu birden fazla dosyaya bölmek için Lua'nın standart `require()` fonksiyonu kullanılır. Yollar `hyprland.lua`'nın bulunduğu dizine göredir.

```lua
-- Nokta veya eğik çizgi ile yol ayırma — ikisi de çalışır
require("keybinds")              -- ~/.config/hypr/keybinds.lua
require("rules/windows")         -- ~/.config/hypr/rules/windows.lua
require("awesomeconf.colors")    -- ~/.config/hypr/awesomeconf/colors.lua
```

> [!TIP]
> **Hata izolasyonu:** Bir modülde sözdizimi hatası olursa sadece o modülün yüklenmesi durur; diğer modüller ve ana konfigürasyon etkilenmez.

Örnek dizin yapısı:

```
~/.config/hypr/
├── hyprland.lua        ← Ana dosya
├── keybinds.lua
├── animations.lua
├── autostart.lua
└── rules/
    ├── windows.lua
    └── workspaces.lua
```

---

## 2. Çevre Değişkenleri — `hl.env()`

```lua
hl.env("DEĞIŞKEN_ADI", "değer")
```

Display server başlamadan önce ayarlanır. Mevcut bir ortam değişkenini referans almak için `os.getenv()` kullanılır.

```lua
-- Cursor boyutu
hl.env("XCURSOR_SIZE",    "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Varolan değişkeni referans alarak
hl.env("SSH_AUTH_SOCK", os.getenv("XDG_RUNTIME_DIR") .. "/ssh-agent.socket")

-- Wayland toolkit'leri
hl.env("QT_QPA_PLATFORM",      "wayland")
hl.env("GDK_BACKEND",          "wayland")
hl.env("SDL_VIDEODRIVER",      "wayland")
hl.env("CLUTTER_BACKEND",      "wayland")

-- Nvidia (gerekiyorsa)
hl.env("LIBVA_DRIVER_NAME",         "nvidia")
hl.env("GBM_BACKEND",               "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("WLR_NO_HARDWARE_CURSORS",   "1")
```

> [!NOTE]
> **uwsm kullanıyorsan** ortam değişkenlerini `hyprland.lua`'ya değil, aşağıdaki dosyalara koy:
> - `~/.config/uwsm/env` → GTK, Qt, Xcursor gibi genel değişkenler
> - `~/.config/uwsm/env-hyprland` → `HYPR*` ve `AQ_*` değişkenleri  
> Format: `export ANAHTAR=DEĞER` (yorum satırı olmadan)

<details>
<summary>Tüm Hyprland/Aquamarine değişkenleri (genişlet)</summary>

```lua
hl.env("HYPRLAND_TRACE",     "1")  -- Ayrıntılı loglama
hl.env("HYPRLAND_NO_RT",     "1")  -- Realtime önceliği devre dışı
hl.env("AQ_TRACE",           "1")  -- Aquamarine ayrıntılı log
hl.env("AQ_DRM_DEVICES",     "/dev/dri/card1:/dev/dri/card0")  -- GPU sırası
hl.env("AQ_NO_MODIFIERS",    "1")  -- iGPU/USB-C sorunları için
hl.env("AQ_MGPU_NO_EXPLICIT","1")  -- Multi-GPU explicit sync kapat
hl.env("AQ_FORCE_LINEAR_BLIT","0") -- Linear explicit modifier kapat
```

</details>

---

## 3. Monitör Ayarları — `hl.monitor()`

```lua
hl.monitor({
    output    = "DP-1",          -- monitör adı ("" = tüm eşleşmeyenler için fallback)
    mode      = "2560x1440@144", -- WxH@Hz veya özel değer
    position  = "0x0",           -- X x Y piksel konumu
    scale     = 1,               -- ölçek (tam sayılar tercih edilir)
    transform = 0,               -- döndürme
    vrr       = 0,               -- Variable Refresh Rate
    bitdepth  = 8,               -- renk derinliği: 8 veya 10
    icc       = "/path/to.icc",  -- per-output ICC profili (0.55+)
})
```

### `mode` Özel Değerleri

| Değer | Açıklama |
|-------|----------|
| `"preferred"` | Monitörün tercih ettiği çözünürlük ve yenileme hızı |
| `"highres"` | En yüksek desteklenen çözünürlük |
| `"highrr"` | En yüksek desteklenen yenileme hızı |
| `"auto"` | Hyprland karar verir |

### `position` Özel Değerleri

| Değer | Açıklama |
|-------|----------|
| `"auto"` | Mevcut monitörlerin sağına yerleştir |
| `"auto-right"` | Sağa |
| `"auto-left"` | Sola |
| `"auto-up"` | Üste |
| `"auto-down"` | Alta |
| `"auto-center-right"` | Sağa hizalanmış orta |

### `transform` Değerleri

| Değer | Açıklama |
|-------|----------|
| `0` | Normal |
| `1` | 90° saat yönünde |
| `2` | 180° |
| `3` | 270° saat yönünde |
| `4` | Çevrilmiş (mirror) |
| `5` | 90° + mirror |
| `6` | 180° + mirror |
| `7` | 270° + mirror |

### Örnekler

```lua
-- Yan yana iki monitör (DP-1 solda, HDMI-1 sağda)
hl.monitor({ output = "DP-1",   mode = "1920x1080", position = "0x0",    scale = 1 })
hl.monitor({ output = "HDMI-1", mode = "1920x1080", position = "1920x0", scale = 1 })

-- HiDPI laptop ekranı
hl.monitor({ output = "eDP-1",  mode = "2560x1600", position = "auto",   scale = 2 })

-- Bilinmeyen/hayalet monitörü devre dışı bırak
hl.monitor({ output = "Unknown-1", disabled = true })

-- Tüm monitörler için varsayılan fallback
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
```

> [!TIP]
> Bağlı monitörleri listelemek için: `hyprctl monitors all`

---

## 4. Genel Konfigürasyon — `hl.config()`

Birden fazla `hl.config()` çağrısı yapabilirsin — her çağrı sadece verilen alanları günceller, geri kalanlar varsayılan değerlerde kalır.

```lua
hl.config({ kategori = { secenek = deger } })
```

### Renk Formatları

```lua
0xAARRGGBB                    -- hex tam sayı      (ör: 0xee1a1a1a)
"rgb(RRGGBB)"                 -- hex string        (ör: "rgb(33ccff)")
"rgba(RRGGBBAA)"              -- hex + alfa        (ör: "rgba(33ccffee)")
"rgba(179,255,26,0.933)"      -- decimal (boşluk yok!)

-- Gradyan kenarlık:
{ colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 }
```

<details>
<summary><strong>general</strong> — Kenarlıklar, boşluklar, layout (genişlet)</summary>

```lua
hl.config({
    general = {
        gaps_in              = 5,       -- pencereler arası boşluk (px)
        gaps_out             = 20,      -- ekran kenarı boşluğu (px)
        gaps_workspaces      = 0,       -- workspace geçişinde ek boşluk
        border_size          = 2,       -- kenarlık kalınlığı (px)
        no_border_on_floating= false,   -- floating pencerelerde kenarlık kapat
        resize_on_border     = false,   -- kenarlığa tıklayarak boyutlandır
        extend_border_grab_area = 15,   -- kenarlık yakalama genişliği
        hover_icon_on_border = true,    -- kenarlık üzerinde ikon göster
        allow_tearing        = false,   -- tearing (oyunlar için)
        layout               = "dwindle", -- "dwindle" / "master" / "scrolling" / "lua:isim"

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
            nogroup_border  = "rgba(ff5500ff)",
            nogroup_border_active = "rgba(ff6600ff)",
        },

        snap = {
            enabled     = false,  -- snap-to-edge aktif
            window_gap  = 10,     -- pencere-pencere snap mesafesi (px)
            monitor_gap = 10,     -- pencere-ekran snap mesafesi (px)
            border_overlap = false,
        },
    },
})
```

</details>

<details>
<summary><strong>decoration</strong> — Görsel efektler, blur, shadow, glow (genişlet)</summary>

```lua
hl.config({
    decoration = {
        rounding        = 10,    -- köşe yuvarlaklığı (px, 0 = kapalı)
        rounding_power  = 2.0,   -- yuvarlaklık eğimi
        active_opacity  = 1.0,
        inactive_opacity= 1.0,
        fullscreen_opacity = 1.0,
        dim_inactive    = false, -- aktif olmayan pencereleri karart
        dim_strength    = 0.5,
        dim_special     = 0.2,   -- scratchpad karartma
        dim_around      = 0.4,   -- fullscreen etrafı karartma

        glow = {                 -- 0.55+ yeni özellik
            enabled = false,
            radius  = 10,
            color   = 0x80ff8000,
        },

        blur = {
            enabled           = true,
            size              = 3,    -- blur çapı
            passes            = 1,    -- geçiş sayısı (GPU yükü artar)
            ignore_opacity    = false,
            new_optimizations = true,
            xray              = false,
            noise             = 0.0117,
            contrast          = 0.8916,
            brightness        = 0.8172,
            vibrancy          = 0.1696,
            vibrancy_darkness = 0.0,
            special           = false,
            popups            = false,
            popups_ignorealpha= 0.2,
        },

        shadow = {
            enabled      = true,
            range        = 4,         -- gölge mesafesi (px)
            render_power = 3,         -- keskinlik (1-4)
            sharp        = false,     -- keskin gölge
            color        = 0xee1a1a1a,
            color_inactive = 0x0,
            offset       = {0, 0},    -- gölge kaydırma
            scale        = 1.0,
        },
    },
})
```

</details>

<details>
<summary><strong>input</strong> — Klavye, fare, touchpad (genişlet)</summary>

```lua
hl.config({
    input = {
        kb_layout   = "tr",       -- klavye dili (çoklu: "us,tr")
        kb_variant  = "",
        kb_model    = "",
        kb_options  = "grp:alt_shift_toggle,caps:escape",
        kb_rules    = "",
        numlock_by_default = false,
        repeat_rate  = 25,        -- tuş tekrar hızı (hz)
        repeat_delay = 600,       -- tekrar başlama gecikmesi (ms)
        sensitivity  = 0,         -- fare hassasiyeti (-1.0 ~ 1.0)
        accel_profile = "",       -- "flat" / "adaptive"
        force_no_accel = false,
        left_handed    = false,
        scroll_factor  = 1.0,
        natural_scroll = false,
        follow_mouse   = 1,       -- 0=kapalı, 1=fare, 2=gevşek, 3=fullscreen

        touchpad = {
            disable_while_typing  = true,
            natural_scroll        = false,
            scroll_factor         = 1.0,
            middle_button_emulation = false,
            clickfinger_behavior  = false,
            tap_to_click          = true,
            drag_lock             = false,
            tap_button_map        = "",   -- "lrm" veya "lmr"
        },
    },
})
```

</details>

<details>
<summary><strong>misc, binds, cursor, render, xwayland, debug</strong> (genişlet)</summary>

```lua
hl.config({
    misc = {
        disable_hyprland_logo    = false,
        force_default_wallpaper  = -1,   -- -1=rastgele, 0=kapalı
        enable_swallow           = false,
        swallow_regex            = "^(kitty|foot)$",
        focus_on_activate        = false,
        mouse_move_focuses_monitor = true,
        middle_click_paste       = true,
        close_special_on_empty   = true,
        background_color         = 0x111111,
    },
    binds = {
        pass_mouse_when_bound    = false,
        scroll_event_delay       = 300,
        workspace_back_and_forth = false,
        allow_workspace_cycles   = false,
        movefocus_cycles_fullscreen = true,
    },
    cursor = {
        inactive_timeout = 0,    -- saniye (0 = otomatik gizleme kapalı)
        hide_on_key_press = false,
        hide_on_touch     = true,
        zoom_factor       = 1.0,
        zoom_rigid        = false,
        warp_on_change_workspace = false,
    },
    render = {
        explicit_sync     = 2,   -- 0=kapalı, 1=açık, 2=auto
        direct_scanout    = false,
        cm_enabled        = 2,
        cm_auto_hdr       = 2,
    },
    xwayland = {
        use_nearest_neighbor = true,
        force_zero_scaling   = false,  -- HiDPI için true yap
    },
    debug = {
        overlay           = false,  -- FPS/debug overlay
        disable_logs      = true,
        vfr               = 1,      -- misc.vfr 0.55+'ta buraya taşındı
    },
})
```

</details>

<details>
<summary><strong>dwindle, master, scrolling</strong> layout seçenekleri (genişlet)</summary>

```lua
hl.config({
    dwindle = {
        preserve_split          = true,  -- bölünmeyi koru
        smart_split             = false,
        smart_resizing          = true,
        force_split             = 0,     -- 0=akıllı, 1=sol, 2=sağ
        default_split_ratio     = 1.0,
        split_bias              = 0,
        use_active_for_splits   = true,
        special_scale_factor    = 1.0,
        split_width_multiplier  = 1.0,
    },
    master = {
        mfact                   = 0.55,  -- master/slave oranı (0.0-1.0)
        new_status              = "slave", -- "master" / "slave" / "inherit"
        orientation             = "left",  -- "left/right/top/bottom/center"
        always_center_master    = false,
        allow_small_split       = false,
        new_on_top              = false,
        smart_resizing          = true,
        drop_at_cursor          = true,
    },
    scrolling = {
        fullscreen_on_one_column = true,
        column_default_width     = 0,   -- 0 = monitör genişliğinin yarısı
        center_column            = false,
    },
})
```

</details>

---

## 5. Cihaz Ayarları — `hl.device()`

Belirli bir klavye veya fareye özel ayar uygular. Cihaz adını `hyprctl devices` ile öğren.

```lua
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

hl.device({
    name        = "my-laptop-keyboard",
    kb_layout   = "us",
    kb_options  = "caps:escape",
    repeat_rate  = 30,
    repeat_delay = 300,
})
```

> `input.*` kategorisinin tüm alt seçenekleri kullanılabilir.  
> **Kullanılamaz:** `force_no_accel`, `follow_mouse`, `mouse_refocus` gibi pencere yönetimi seçenekleri.

---

## 6. Gestürler — `hl.gesture()`

0.55+ ile gelen native trackpad/dokunmatik gesture API.

```lua
-- 3 parmak yatay → workspace değiştir
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Scrolling layout için kaydırma
hl.gesture({
    fingers   = 2,
    direction = "scroll_move",
    action    = "scroll",
})

-- Pinch zoom (canlı yakınlaştırma, 0.55+)
hl.gesture({
    fingers   = 2,
    direction = "pinch",
    action    = "zoom",
})
```

---

## 7. İzinler — `hl.permission()`

`ecosystem.enforce_permissions = true` iken etkin.  
Regex ile uygulama yolu eşleştirilir.

```lua
hl.config({ ecosystem = { enforce_permissions = true } })

-- İzin türleri: "screencopy" / "plugin" / "keyboard"
-- Değerler:    "allow" / "deny"

hl.permission("/usr/(bin|local/bin)/grim",
              "screencopy", "allow")

hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland",
              "screencopy", "allow")

hl.permission("/usr/(bin|local/bin)/hyprpm",
              "plugin", "allow")
```

---

## 8. Animasyonlar — `hl.curve()` + `hl.animation()`

Önce eğri tanımlanır, sonra animasyona atanır.

### Eğri Tanımlama

```lua
-- Bezier eğrisi (2 kontrol noktası)
hl.curve("isim", {
    type   = "bezier",
    points = { {x1, y1}, {x2, y2} }
})

-- Spring (yay) eğrisi
hl.curve("isim", {
    type      = "spring",
    mass      = 1,
    stiffness = 71.2633,
    dampening = 15.8273644
})
```

Hazır bezier koleksiyonu:

```lua
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
```

### Animasyon Ağacı

Ayarlanmamış dallar ebeveyninden miras alır. `speed` düşük = hızlı animasyon.

```
global
├── border
│   └── borderangle
├── windows (style: slide | popin | gnomed)
│   ├── windowsIn
│   ├── windowsOut
│   └── windowsMove
├── layers (style: slide | popin | fade)
│   ├── layersIn
│   └── layersOut
├── fade
│   ├── fadeIn
│   ├── fadeOut
│   ├── fadeSwitch
│   ├── fadeShadow
│   ├── fadeDim
│   ├── fadeLayers
│   ├── fadeLayersIn
│   └── fadeLayersOut
├── workspaces
│   ├── workspacesIn
│   └── workspacesOut
└── zoomFactor
```

```lua
hl.animation({ leaf = "windows",   enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "fade",      enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "workspaces",enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Tüm animasyonları kapat
hl.animation({ leaf = "global", enabled = false })
```

---

## 9. Pencere Kuralları — `hl.window_rule()`

Kurallar yukarıdan aşağıya değerlendirilir — **sıra önemlidir.** Tüm `match` koşullarının eşleşmesi gerekir (AND mantığı).

```lua
hl.window_rule({
    name  = "kural-adi",     -- opsiyonel, handle için
    match = {
        -- PROPS (eşleşme koşulları)
        class       = "regex",  -- pencere sınıfı regex
        initialclass= "regex",
        title       = "regex",
        initialtitle= "regex",
        tag         = "etiket",
        xwayland    = true/false,
        float       = true/false,
        fullscreen  = true/false,
        pinned      = true/false,
        workspace   = "1",
        pid         = 1234,
    },
    -- EFFECTS (uygulanan kurallar)
    float       = true,
    fullscreen  = true,
    move        = {100, 100},                -- X, Y
    size        = {"40%", "50%"},            -- genişlik, yükseklik
    center      = true,
    rounding    = 10,
    opacity     = "1.0 override 0.85 override",
    border_color= "rgb(FF0000)",
    animation   = "popin 80%",
    no_blur     = true,
    no_rounding = true,
    no_border   = true,
    no_shadow   = true,
    no_focus    = true,
    pin         = true,
    stayfocused = true,
    suppress_event = "maximize",
})
```

`hl.window_rule()` bir **handle** döndürür:

```lua
local kural = hl.window_rule({ ... })
kural:set_enabled(false)  -- geçici olarak devre dışı bırak
kural:set_enabled(true)   -- tekrar etkinleştir
```

### Pratik Örnekler

```lua
-- Tüm maximize isteklerini bastır
hl.window_rule({
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Kitty için %85 opaklık
hl.window_rule({
    match   = { class = "kitty" },
    opacity = "1.0 override 0.85 override",
})

-- Popup diyaloglar: float + ortala
hl.window_rule({
    match  = { class = "xdg-desktop-portal-gtk" },
    float  = true,
    center = true,
    size   = {"40%", "50%"},
})

-- Tag tabanlı opacity (bind ile tetikle)
hl.bind("SUPER + CTRL + 2", hl.dsp.window.tag({ tag = "alpha_0.2" }))
hl.window_rule({ match = { tag = "alpha_0.2" }, opacity = "0.2 override" })
```

> [!TIP]
> Bir pencerenin sınıfını, başlığını ve XWayland durumunu öğrenmek için:  
> `hyprctl clients`

---

## 10. Katman Kuralları — `hl.layer_rule()`

Wayland katmanları (bar, launcher, bildirim paneli vb.) için kurallar.  
Katman adını öğrenmek için: `hyprctl layers`

```lua
hl.layer_rule({
    name  = "kural-adi",      -- opsiyonel
    match = {
        namespace = "regex",  -- katman adı
        output    = "DP-1",   -- belirli monitör
    },
    -- Efektler:
    blur         = true,
    ignorealpha  = 0.3,     -- bu alfa değerinin altındaki pikselleri blur'la
    ignorezero   = true,    -- tamamen şeffafı blur'la
    dimaround    = true,    -- etrafı karart
    animation    = "popin 80%",
    no_anim      = false,
})
```

Örnekler:

```lua
-- Waybar için blur
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignorealpha = 0.3 })

-- Rofi için giriş animasyonu
hl.layer_rule({ match = { namespace = "rofi" }, animation = "popin 80%" })
```

---

## 11. Workspace Kuralları — `hl.workspace_rule()`

### Workspace Seçiciler

| Sözdizimi | Açıklama |
|-----------|----------|
| `"1"` / `"5"` | Numara ile |
| `"name:coding"` | İsimli workspace |
| `"special:scratchpad"` | Özel workspace |
| `"w[tv1]"` | Tile + 1 pencere (smart gaps) |
| `"f[1]"` | Float + 1 pencere (smart gaps) |
| `"r[2-4]"` | Son kullanılan 2-4 arası |

```lua
-- Smart gaps / "no gaps when only one window"
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- Workspace'i monitöre sabitle + varsayılan yap
hl.workspace_rule({
    workspace    = "name:coding",
    monitor      = "DP-1",
    default      = true,
    no_rounding  = true,
    decorate     = false,
    gaps_in      = 0,
    gaps_out     = 0,
    no_border    = true,
})

-- Boş workspace açıldığında uygulama başlat
hl.workspace_rule({ workspace = "5",              on_created_empty = "firefox" })
hl.workspace_rule({ workspace = "special:scratch", on_created_empty = "foot" })

-- Çoklu monitör: workspace → monitör bağlama
hl.workspace_rule({ workspace = "1", monitor = "DP-2",  default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-2" })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-1", default = true })
```

---

## 12. Otomatik Başlatma — `hl.on("hyprland.start")`

> [!WARNING]
> **`hl.exec_once()` Hyprland 0.55'te KALDIRILMIŞTIR.**  
> Yerine `hl.on("hyprland.start", ...)` kullan.

Config her kayıtta yeniden yüklenir; `hyprland.start` eventi sayesinde uygulamalar sadece ilk başlatmada çalışır, config reload'da yeniden başlamaz.

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("swaync")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("hypridle")
    -- uwsm ile yönetilen uygulama:
    hl.exec_cmd("uwsm app -- spotify.desktop")
end)

-- Hyprland kapanırken çalışacaklar:
hl.on("hyprland.shutdown", function()
    hl.exec_cmd("pkill waybar")
end)
```

---

## 13. Tuş Bağlama — `hl.bind()`

```lua
hl.bind(keys, dispatcher, flags?)
```

| Parametre | Açıklama |
|-----------|----------|
| `keys` | `"SUPER + Q"` veya `"SUPER + SHIFT + Q"` veya sadece `"Print"` |
| `dispatcher` | `hl.dsp.*` nesnesi **ya da** Lua fonksiyonu |
| `flags` | Opsiyonel tablo: `{ locked = true, repeating = true, ... }` |

### Modifiye Tuşlar
`SUPER` `CTRL` `SHIFT` `ALT` `META`

### Özel Tuş İsimleri

```lua
"mouse:272"          -- Sol fare tuşu
"mouse:273"          -- Sağ fare tuşu
"mouse:274"          -- Orta fare tuşu
"mouse_down"         -- Scroll aşağı
"mouse_up"           -- Scroll yukarı
"switch:[ad]"        -- Kapak/switch sensörü
"code:28"            -- Keycode ile (xkbcommon-keysyms.h'dan XKB_KEY_ öneksiz)
```

### Bind Flags Tablosu

| Flag | Açıklama |
|------|----------|
| `locked = true` | Kilitli ekranda da çalışır (hyprlock vb.) |
| `repeating = true` | Tuş basılı tutulunca tekrarlar |
| `release = true` | Tuş **bırakıldığında** tetiklenir |
| `longpress = true` | Uzun basışta tetiklenir |
| `mouse = true` | Fare düğmesi binding'leri için **zorunlu** |
| `non_consuming = true` | Olayı diğer uygulamalara ilet |
| `transparent = true` | Pass-through |
| `submap_universal = true` | Her submap'te aktif |

### Temel Binding Örnekleri

```lua
local mainMod = "SUPER"

-- Uygulamalar
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))

-- Pencere yönetimi
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())   -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Odak (ok tuşları)
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Pencere taşıma
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

-- Workspace 1-10 (döngü ile)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Fare scroll → workspace
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Fare ile sürükle/boyutlandır
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Medya tuşları
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),       { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                    { locked = true, repeating = true })

-- Güvenli çıkış
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
))
```

### Bind Handle API

```lua
local myBind = hl.bind("SUPER + Z", hl.dsp.exec_cmd("app"))
myBind:set_enabled(false)  -- devre dışı bırak
myBind:set_enabled(true)   -- tekrar etkinleştir
```

---

## 14. Submap — `hl.define_submap()`

Normal moddan ayrı, geçici bir tuş bağlama katmanı. `hl.dispatch(hl.dsp.submap("reset"))` ile geri dönülür.

```lua
-- Submap'e geç
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.submap("resize"))

-- Submap içeriğini tanımla
hl.define_submap("resize", function()
    hl.bind("right", function()
        hl.dispatch(hl.dsp.window.resize({ x = 10, y = 0, relative = true }))
        hl.dispatch(hl.dsp.submap("reset"))  -- her adımda çık
    end)
    hl.bind("left", function()
        hl.dispatch(hl.dsp.window.resize({ x = -10, y = 0, relative = true }))
        hl.dispatch(hl.dsp.submap("reset"))
    end)
    hl.bind("Escape", hl.dsp.submap("reset"))
end)
```

İç içe submap:

```lua
hl.bind(mainMod .. " + A", hl.dsp.submap("ana"))
hl.define_submap("ana", function()
    hl.bind("1", hl.dsp.submap("alt_mod"))
    hl.define_submap("alt_mod", function()
        hl.bind("f", hl.dsp.exec_cmd("firefox"))
        hl.bind("Escape", hl.dsp.submap("reset"))
    end)
    hl.bind("Escape", hl.dsp.submap("reset"))
end)
```

Her submap'te geçerli evrensel bind:

```lua
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("kitty"), { submap_universal = true })
```

---

## 15. Dispatcher Listesi — `hl.dsp.*`

Dispatcher'lar tablo döndürür; **anında çalışmazlar.** `hl.bind()` içine veya `hl.dispatch()` ile anında çalıştırılabilirler.

```lua
-- Anında çalıştır (bind dışında, script içinde):
hl.dispatch(hl.dsp.focus({ workspace = 3 }))
```

<details>
<summary><strong>Exec & Sistem</strong></summary>

```lua
hl.dsp.exec_cmd("komut")
hl.dsp.exec_cmd("komut", { rules })  -- pencere kurallarıyla çalıştır
hl.dsp.exit()                         -- Hyprland'ı kapat (uwsm için önerilmez)
```

</details>

<details>
<summary><strong>Pencere</strong></summary>

```lua
hl.dsp.window.close()
hl.dsp.window.close({ window = "class:kitty" })
hl.dsp.window.kill({ window })           -- zorla kapat
hl.dsp.window.float({ action = "toggle" / "set" / "unset" })
hl.dsp.window.fullscreen()
hl.dsp.window.fullscreen({ mode = "maximize" })
hl.dsp.window.pseudo()                   -- dwindle pseudo-tile
hl.dsp.window.pin()
hl.dsp.window.center()
hl.dsp.window.center({ reserved = true })
hl.dsp.window.move({ direction = "left/right/up/down" })
hl.dsp.window.move({ workspace = 3 })
hl.dsp.window.move({ workspace = "special:magic" })
hl.dsp.window.move({ monitor = "DP-1" })
hl.dsp.window.resize({ x = 100, y = 0, relative = true })
hl.dsp.window.drag()                     -- fare ile sürükle (mouse=true gerekir)
hl.dsp.window.resize()                   -- fare ile boyutlandır
hl.dsp.window.tag({ tag = "etiket" })    -- toggle
hl.dsp.window.tag({ tag = "+etiket" })   -- ekle
hl.dsp.window.tag({ tag = "-etiket" })   -- kaldır
hl.dsp.window.opacity({ alpha = 0.8 })
hl.dsp.window.opacity({ alpha = 0.8, alpha_inactive = 0.5 })
hl.dsp.window.cycle_next()
hl.dsp.window.cycle_next({ prev = true })
hl.dsp.window.cycle_next({ floating = true })
hl.dsp.window.swap({ direction = "left" })
hl.dsp.window.bring_to_top()
hl.dsp.window.zoom()
hl.dsp.window.toggle_group()
hl.dsp.window.move_into_group({ direction = "left" })
hl.dsp.window.move_out_of_group()
hl.dsp.window.change_group_active({ direction = "left" })
hl.dsp.window.consume()
hl.dsp.window.expel()
hl.dsp.window.consume_or_expel({ direction = "right" })
```

</details>

<details>
<summary><strong>Odak & Workspace</strong></summary>

```lua
-- Odak
hl.dsp.focus({ direction = "left/right/up/down" })
hl.dsp.focus({ workspace = 3 })
hl.dsp.focus({ workspace = "e+1" })          -- relatif: sonraki
hl.dsp.focus({ workspace = "e-1" })          -- relatif: önceki
hl.dsp.focus({ workspace = "name:coding" })
hl.dsp.focus({ workspace = "special:magic" })
hl.dsp.focus({ monitor = "right" })
hl.dsp.focus({ monitor = "DP-1" })

-- Workspace
hl.dsp.workspace.toggle_special("magic")
hl.dsp.workspace.rename({ workspace = 1, new_name = "kod" })
hl.dsp.workspace.open({ workspace = "name:coding" })
```

</details>

<details>
<summary><strong>Monitör & Layout & Cursor</strong></summary>

```lua
-- Monitör
hl.dsp.monitor.toggle()
hl.dsp.monitor.set_scale({ scale = 1.5, monitor = "DP-1" })
hl.dsp.monitor.set_transform({ transform = 1, monitor = "DP-1" })

-- Layout
hl.dsp.layout("togglesplit")           -- dwindle: bölünmeyi değiştir
hl.dsp.layout("swapwithmaster master") -- master: masterla değiştir
hl.dsp.layout("cyclenext")             -- master: sıradaki
hl.dsp.layout("orientationleft")       -- master: yön
hl.dsp.layout("rollnext")             -- scrolling: sonraki kolon
hl.dsp.layout("scroll_move right 50") -- scrolling: kaydır

-- Submap
hl.dsp.submap("reset")
hl.dsp.submap("isimli-mod")

-- Cursor
hl.dsp.cursor.warp_to({ x = 0, y = 0 })
```

</details>

---

## 16. Etkinlik Dinleyicileri — `hl.on()`

```lua
hl.on("event.adi", function(param1, param2) ... end)
```

Birden fazla listener kaydedilebilir. Callback'ler **max 100ms** içinde bitmelidir.  
Maksimum iç içe derinlik: **5** (sonsuz döngü koruması).

### Sistem Olayları

| Event | Parametre | Açıklama |
|-------|-----------|----------|
| `"hyprland.start"` | — | Başlatma tamamlandı |
| `"hyprland.shutdown"` | — | Kapatılıyor |
| `"hyprland.config_reloaded"` | — | Config yeniden yüklendi |

### Pencere Olayları

| Event | Parametre | Açıklama |
|-------|-----------|----------|
| `"window.active"` | `w: Window` | Aktif pencere değişti |
| `"window.open"` | `w: Window` | Yeni pencere açıldı |
| `"window.close"` | `w: Window` | Pencere kapandı |
| `"window.moved"` | `w: Window` | Pencere taşındı |
| `"window.moved_to_workspace"` | `w, ws` | Workspace'e taşındı |
| `"window.fullscreen"` | `w: Window` | Tam ekran değişti |
| `"window.minimize"` | `w: Window` | Küçültüldü |

### Workspace & Monitör Olayları

| Event | Parametre | Açıklama |
|-------|-----------|----------|
| `"workspace.active"` | `ws: Workspace` | Aktif workspace değişti |
| `"workspace.created"` | `ws: Workspace` | Yeni workspace oluştu |
| `"workspace.destroyed"` | `ws: Workspace` | Workspace silindi |
| `"workspace.move_to_monitor"` | `ws, m` | Monitör değiştirdi |
| `"workspace.renamed"` | `ws: Workspace` | Yeniden adlandırıldı |
| `"monitor.added"` | `m: Monitor` | Yeni monitör bağlandı |
| `"monitor.removed"` | `m: Monitor` | Monitör çıkarıldı |

### Örnekler

```lua
-- Aktif pencere değişince konsola yazdır
hl.on("window.active", function(w)
    print("Odak: " .. w.class .. " — " .. w.title)
end)

-- Workspace 3'e geçilince bildirim göster
hl.on("workspace.active", function(ws)
    if ws.id == 3 then
        hl.notification.create({ text = "Workspace 3!", duration = 2000, icon = "ok" })
    end
end)

-- Monitör bağlanınca ölçek ayarla
hl.on("monitor.added", function(m)
    hl.dispatch(hl.dsp.monitor.set_scale({ scale = 1.5, monitor = m.name }))
end)
```

---

## 17. Bildirimler — `hl.notification`

Hyprland'ın dahili hafif bildirim sistemi — sistem bildirimleri değil, monitör köşesinde metin popup'ları.

```lua
-- Bildirim oluştur
hl.notification.create({
    text      = "Bildirim metni",
    duration  = 3000,          -- ms (zorunlu)
    icon      = "ok",          -- "ok" / "error" / "warning" / "hint"
    color     = 0xff88ff88,    -- opsiyonel (0 = ikon rengi)
    font_size = 12,            -- opsiyonel
})

-- Tüm aktif bildirimleri al
local notifs = hl.notification.get()
for _, n in ipairs(notifs) do
    print(n.text)
end
```

---

## 18. Runtime Sorgulama

Konfigürasyon çalışırken Hyprland'ın anlık durumunu sorgula.

```lua
-- Aktif pencere / monitör / workspace
local w  = hl.get_active_window()     -- HL.Window | nil
local m  = hl.get_active_monitor()    -- HL.Monitor
local ws = hl.get_active_workspace()  -- HL.Workspace

-- Konfigürasyon değeri oku
local layout = hl.get_config("general.layout")
local gaps   = hl.get_config("general.gaps_in")

-- Asenkron komut çalıştır (bind dışında)
hl.exec_cmd("notify-send 'merhaba'")

-- Dispatcher'ı anında çalıştır
hl.dispatch(hl.dsp.focus({ workspace = 3 }))
```

### Nesne Özellikleri

```lua
-- HL.Window
w.title          -- pencere başlığı
w.class          -- pencere sınıfı
w.address        -- bellek adresi
w.pid            -- işlem ID
w.workspace      -- HL.Workspace nesnesi
w.monitor        -- HL.Monitor nesnesi
w.float          -- boolean
w.fullscreen     -- boolean
w.position       -- {x, y}
w.size           -- {w, h}

-- HL.Monitor
m.name           -- "DP-1" vb.
m.id             -- sayısal ID
m.position       -- {x, y}
m.size           -- {w, h}
m.scale          -- ölçek faktörü
m.active_workspace  -- HL.Workspace

-- HL.Workspace
ws.id            -- sayısal ID
ws.name          -- workspace adı
ws.monitor       -- HL.Monitor
ws.window_count  -- pencere sayısı
```

### Koşullu Dispatch Örneği

```lua
-- Uygulama koşullu float toggle
hl.bind(mainMod .. " + X", function()
    local w = hl.get_active_window()
    if w ~= nil and w.class == "htop" then
        hl.dispatch(hl.dsp.window.float({ action = "set" }))
    else
        hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    end
end)

-- Gaps toggle (açma/kapama)
hl.bind(mainMod .. " + G", function()
    local gaps = hl.get_config("general.gaps_in")
    if gaps == 0 then
        hl.config({ general = { gaps_in = 5, gaps_out = 20 } })
    else
        hl.config({ general = { gaps_in = 0, gaps_out = 0 } })
    end
end)
```

---

## 19. Özel Layout — `hl.layout.register()`

Kendi pencere düzeni algoritmanı Lua'da yaz ve Hyprland'a kaydet.

```lua
hl.layout.register("isim", {
    recalculate = function(ctx) ... end,
    layout_msg  = function(msg) ... end,  -- opsiyonel: dispatcher mesajları
})
```

Kullanım: `hl.config({ general = { layout = "lua:isim" } })`

### `ctx` API'si

| Fonksiyon / Alan | Açıklama |
|-----------------|----------|
| `ctx.area` | Çalışma alanı `{x, y, w, h}` |
| `ctx.targets` | Yerleştirilecek hedefler listesi |
| `ctx:column(i, n)` | i. kolonu n'e eşit böl |
| `ctx:row(i, n)` | i. satırı n'e eşit böl |
| `ctx:grid_cell(row, col, rows, cols)` | Izgara hücresi |
| `ctx:split(ratio)` | Alanı orana göre ikiye böl |
| `target:place(area)` | Pencereyi alana yerleştir |
| `target.window` | HL.Window nesnesi |

### Sütun Layout Örneği

```lua
hl.layout.register("columns", {
    recalculate = function(ctx)
        local n = #ctx.targets
        if n == 0 then return end
        for i, target in ipairs(ctx.targets) do
            target:place(ctx:column(i, n))
        end
    end,
})

-- Etkinleştir:
hl.config({ general = { layout = "lua:columns" } })
```

---

## 20. LSP Autocomplete Kurulumu

Hyprland, Lua Language Server için stub (tip tanımı) dosyası oluşturabilen bir araçla gelir.

```bash
# Stub oluştur (kaynak koddan):
cd ~/hyprland-src
python3 meta/generateLuaStubs.py > ~/.config/hypr/hyprland-stubs.lua
```

**Neovim (`lua-language-server`)** için `.luarc.json`:

```json
{
  "workspace.library": ["~/.config/hypr"],
  "runtime.version": "Lua 5.4",
  "diagnostics.globals": ["hl"]
}
```

**VSCode** için: Sumneko Lua Extension + yukarıdaki ayarlar.

---

## 21. Hata Yönetimi & Acil Kısayollar

### Hata Türleri

| Tür | Davranış |
|-----|----------|
| **Lua sözdizimi hatası** | O dosyanın çalışması durur, ekranda popup açılır |
| **Hyprland tip hatası** | Çalışmaya devam eder, popup açılır |
| **Asenkron hata** (bind içinde) | Bildirim olarak gösterilir |

### Acil Kısayollar

Config yüklenirken kritik hata oluşursa Hyprland otomatik olarak aşağıdaki acil kısayolları aktif eder:

| Kısayol | İşlev |
|---------|-------|
| `SUPER + Q` | Terminal (kitty) aç |
| `SUPER + R` | Launcher (hyprlauncher) |
| `SUPER + M` | Hyprland'ı kapat |

> [!TIP]
> `hyprctl reload` → config'i elle yeniden yükler  
> `hyprctl reload full-reset` → config bağlamını tamamen yeniden oluşturur (Lua↔hyprlang geçişi için)

---

## 22. 0.54 → 0.55 Geçiş Kılavuzu

| Eski (hyprlang / 0.54 Lua) | Yeni (0.55+) |
|---------------------------|--------------|
| `hl.bind(mod, "Q", fn)` | `hl.bind("SUPER + Q", dispatcher)` |
| `hl.exec(cmd)` | `hl.dsp.exec_cmd(cmd)` veya `hl.exec_cmd(cmd)` |
| `hl.exec_once(cmd)` | `hl.on("hyprland.start", function() hl.exec_cmd(cmd) end)` |
| `hl.dispatch("killactive")` | `hl.dsp.window.close()` |
| `hl.dispatch("togglefloating")` | `hl.dsp.window.float({ action = "toggle" })` |
| `hl.dispatch("movefocus", "l")` | `hl.dsp.focus({ direction = "left" })` |
| `hl.dispatch("movewindow", "l")` | `hl.dsp.window.move({ direction = "left" })` |
| `hl.dispatch("workspace", "1")` | `hl.dsp.focus({ workspace = 1 })` |
| `hl.dispatch("movetoworkspace", "1")` | `hl.dsp.window.move({ workspace = 1 })` |
| `hl.dispatch("exit")` | `hl.dsp.exit()` |
| Tuş adları büyük harf: `"LEFT"` | Küçük harf: `"left"` |
| Mod birleştirme: `mod .. " SHIFT"` | `mod .. " + SHIFT + "` |
| `dwindle.pseudotile` seçeneği | **Kaldırıldı** (0.55+) |
| `decoration.shadow.ignore_window` | **Kaldırıldı**, varsayılan olarak etkin |
| `misc.vfr` | `debug.vfr` altına taşındı |

---

## Kaynaklar

- 📖 [Resmi Wiki](https://wiki.hypr.land) — `wiki.hypr.land`
- 💻 [GitHub Deposu](https://github.com/hyprwm/Hyprland) — `github.com/hyprwm/Hyprland`
- 📄 [Örnek hyprland.lua](https://github.com/hyprwm/Hyprland/blob/main/example/hyprland.lua)
- 🔧 [DeepWiki — Lua API](https://deepwiki.com/hyprwm/Hyprland/3.2-lua-configuration-api)
- 🐧 [ArchWiki — Hyprland](https://wiki.archlinux.org/title/Hyprland)

---

<div align="center">

**Hyprland 0.55+ · Lua Config Referansı**  
Wiki ve resmi GitHub reposundan derlendi · Haziran 2026

</div>
