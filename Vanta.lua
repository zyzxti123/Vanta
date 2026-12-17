--!strict

local Services = {
    Input = game:GetService("UserInputService"),
    Run = game:GetService("RunService"),
    Tween = game:GetService("TweenService"),
    Players = game:GetService("Players"),
    Http = game:GetService("HttpService"),
}

type Options = { [string]: any }
type Body = () -> ()

export type State<T> = {
    Get: (self: State<T>) -> T,
    Set: (self: State<T>, value: T) -> boolean,
    Subscribe: (self: State<T>, callback: (T) -> ()) -> Body,
}

export type Result = { Clicked: boolean, Changed: boolean, Hovered: boolean, Value: any, Instance: GuiObject }

type Node = {
    Object: any,
    Path: string,
    Frame: number,
    Props: Options,
    Events: Options,
    Data: Options,
    Tweens: Options,
}

local Vanta = {}
local Icons: { [string]: { number } } = {}

--#region Lucide
do
    --[[# MIT License

Copyright (c) 2023 Latte Softworks <https://latte.to>

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

# Lucide License (ISC)

Lucide Icons (this package's icon sources) are licensed under ISC License. You can view it online directly at <https://lucide.dev/license>.

## ISC License

Copyright (c) for portions of Lucide are held by Cole Bemis 2013-2022 as part of Feather (MIT). All other copyright (c) for Lucide are held by Lucide Contributors 2022.

Permission to use, copy, modify, and/or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
]]
    -- Each atlas stores name:x:y entries for 48 px tiles.

    local function RegisterAtlas(asset: number, entries: string): ()
        for name, x, y in entries:gmatch("([^%s:]+):(%d+):(%d+)") do
            Icons[name] = { asset, assert(tonumber(x)), assert(tonumber(y)) }
        end
    end

    RegisterAtlas(16898612629, [[
        a-arrow-down:771:0 a-arrow-up:0:771 a-large-small:771:257 accessibility:257:771 activity-square:771:514
        activity:514:771 air-vent:820:0 airplay:771:49 alarm-check:49:771 alarm-clock-check:0:820
        alarm-clock-minus:820:257 alarm-clock-off:771:306 alarm-clock-plus:306:771 alarm-clock:257:820
        alarm-minus:820:514 alarm-plus:771:563 alarm-smoke:563:771 album:514:820 alert-circle:869:0
        alert-octagon:820:49 alert-triangle:771:98 align-center-horizontal:98:771 align-center-vertical:49:820
        align-center:0:869 align-end-horizontal:869:257 align-end-vertical:820:306
        align-horizontal-distribute-center:771:355 align-horizontal-distribute-end:355:771
        align-horizontal-distribute-start:306:820 align-horizontal-justify-center:257:869
        align-horizontal-justify-end:869:514 align-horizontal-justify-start:820:563
        align-horizontal-space-around:771:612 align-horizontal-space-between:612:771 align-justify:563:820
        align-left:514:869 align-right:918:0 align-start-horizontal:869:49 align-start-vertical:820:98
        align-vertical-distribute-center:771:147 align-vertical-distribute-end:147:771
        align-vertical-distribute-start:98:820 align-vertical-justify-center:49:869 align-vertical-justify-end:0:918
        align-vertical-justify-start:918:257 align-vertical-space-around:869:306 align-vertical-space-between:820:355
        ambulance:771:404 ampersand:404:771 ampersands:355:820 anchor:306:869 angry:257:918 annoyed:918:514
        antenna:869:563 anvil:820:612 aperture:771:661 app-window-mac:661:771 app-window:612:820 apple:563:869
        archive-restore:514:918 archive-x:967:0 archive:918:49 area-chart:869:98 armchair:820:147
        arrow-big-down-dash:771:196 arrow-big-down:196:771 arrow-big-left-dash:147:820 arrow-big-left:98:869
        arrow-big-right-dash:49:918 arrow-big-right:0:967 arrow-big-up-dash:967:257 arrow-big-up:918:306
        arrow-down-0-1:869:355 arrow-down-1-0:820:404 arrow-down-a-z:771:453 arrow-down-circle:453:771
        arrow-down-from-line:404:820 arrow-down-left-from-circle:355:869 arrow-down-left-square:306:918
        arrow-down-left:257:967 arrow-down-narrow-wide:967:514 arrow-down-right-from-circle:918:563
        arrow-down-right-square:869:612 arrow-down-right:820:661 arrow-down-square:771:710 arrow-down-to-dot:710:771
        arrow-down-to-line:661:820 arrow-down-up:612:869 arrow-down-wide-narrow:563:918 arrow-down-z-a:514:967
        arrow-down:967:49 arrow-left-circle:918:98 arrow-left-from-line:869:147 arrow-left-right:820:196
        arrow-left-square:196:820 arrow-left-to-line:147:869 arrow-left:98:918 arrow-right-circle:49:967
        arrow-right-from-line:967:306 arrow-right-left:918:355 arrow-right-square:869:404 arrow-right-to-line:820:453
        arrow-right:453:820 arrow-up-0-1:404:869 arrow-up-1-0:355:918 arrow-up-a-z:306:967 arrow-up-circle:967:563
        arrow-up-down:918:612 arrow-up-from-dot:869:661 arrow-up-from-line:820:710 arrow-up-left-from-circle:771:759
        arrow-up-left-square:710:820 arrow-up-left:661:869 arrow-up-narrow-wide:612:918
        arrow-up-right-from-circle:563:967 arrow-up-right-square:967:98 arrow-up-right:918:147 arrow-up-square:869:196
        arrow-up-to-line:196:869 arrow-up-wide-narrow:147:918 arrow-up-z-a:98:967 arrow-up:967:355
        arrows-up-from-line:918:404 asterisk:869:453 at-sign:453:869 atom:404:918 audio-lines:355:967
        audio-waveform:967:612 award:918:661 axe:869:710 axis-3d:820:759 baby:771:808 backpack:710:869
        badge-alert:661:918 badge-cent:612:967 badge-check:967:147 badge-dollar-sign:918:196 badge-euro:196:918
        badge-help:147:967 badge-indian-rupee:967:404 badge-info:918:453 badge-japanese-yen:453:918
        badge-minus:404:967 badge-percent:967:661 badge-plus:918:710 badge-pound-sterling:869:759
        badge-russian-ruble:820:808 badge-swiss-franc:771:857 badge-x:710:918 badge:661:967 baggage-claim:967:196
        ban:196:967 banana:967:453 banknote:453:967 bar-chart-2:967:710 bar-chart-3:918:759 bar-chart-4:869:808
        bar-chart-big:820:857 bar-chart-horizontal-big:771:906 bar-chart-horizontal:710:967 bar-chart:967:759
        barcode:918:808 baseline:869:857 bath:820:906 battery-charging:771:955 battery-full:967:808
        battery-low:918:857 battery-medium:869:906 battery-warning:820:955 battery:967:857 beaker:918:906
        bean-off:869:955 bean:967:906 bed-double:918:955 bed-single:967:955
    ]])

    RegisterAtlas(16898612819, [[
        bed:771:0 beef:0:771 beer-off:771:257 beer:257:771 bell-dot:771:514 bell-electric:514:771 bell-minus:820:0
        bell-off:771:49 bell-plus:49:771 bell-ring:0:820 bell:820:257 between-horizontal-end:771:306
        between-horizontal-start:306:771 between-vertical-end:257:820 between-vertical-start:820:514 bike:771:563
        binary:563:771 biohazard:514:820 bird:869:0 bitcoin:820:49 blend:771:98 blinds:98:771 blocks:49:820
        bluetooth-connected:0:869 bluetooth-off:869:257 bluetooth-searching:820:306 bluetooth:771:355 bold:355:771
        bolt:306:820 bomb:257:869 bone:869:514 book-a:820:563 book-audio:771:612 book-check:612:771 book-copy:563:820
        book-dashed:514:869 book-down:918:0 book-headphones:869:49 book-heart:820:98 book-image:771:147
        book-key:147:771 book-lock:98:820 book-marked:49:869 book-minus:0:918 book-open-check:918:257
        book-open-text:869:306 book-open:820:355 book-plus:771:404 book-text:404:771 book-type:355:820
        book-up-2:306:869 book-up:257:918 book-user:918:514 book-x:869:563 book:820:612 bookmark-check:771:661
        bookmark-minus:661:771 bookmark-plus:612:820 bookmark-x:563:869 bookmark:514:918 boom-box:967:0
        bot-message-square:918:49 bot:869:98 box-select:820:147 box:771:196 boxes:196:771 braces:147:820
        brackets:98:869 brain-circuit:49:918 brain-cog:0:967 brain:967:257 brick-wall:918:306
        briefcase-business:869:355 briefcase-medical:820:404 briefcase:771:453 bring-to-front:453:771 brush:404:820
        bug-off:355:869 bug-play:306:918 bug:257:967 building-2:967:514 building:918:563 bus-front:869:612 bus:820:661
        cable-car:771:710 cable:710:771 cake-slice:661:820 cake:612:869 calculator:563:918 calendar-check-2:514:967
        calendar-check:967:49 calendar-clock:918:98 calendar-days:869:147 calendar-fold:820:196 calendar-heart:196:820
        calendar-minus-2:147:869 calendar-minus:98:918 calendar-off:49:967 calendar-plus-2:967:306
        calendar-plus:918:355 calendar-range:869:404 calendar-search:820:453 calendar-x-2:453:820 calendar-x:404:869
        calendar:355:918 camera-off:306:967 camera:967:563 candlestick-chart:918:612 candy-cane:869:661
        candy-off:820:710 candy:771:759 cannabis:710:820 captions-off:661:869 captions:612:918 car-front:563:967
        car-taxi-front:967:98 car:918:147 caravan:869:196 carrot:196:869 case-lower:147:918 case-sensitive:98:967
        case-upper:967:355 cassette-tape:918:404 cast:869:453 castle:453:869 cat:404:918 cctv:355:967
        check-check:967:612 check-circle-2:918:661 check-circle:869:710 check-square-2:820:759 check-square:771:808
        check:710:869 chef-hat:661:918 cherry:612:967 chevron-down-circle:967:147 chevron-down-square:918:196
        chevron-down:196:918 chevron-first:147:967 chevron-last:967:404 chevron-left-circle:918:453
        chevron-left-square:453:918 chevron-left:404:967 chevron-right-circle:967:661 chevron-right-square:918:710
        chevron-right:869:759 chevron-up-circle:820:808 chevron-up-square:771:857 chevron-up:710:918
        chevrons-down-up:661:967 chevrons-down:967:196 chevrons-left-right:196:967 chevrons-left:967:453
        chevrons-right-left:453:967 chevrons-right:967:710 chevrons-up-down:918:759 chevrons-up:869:808 chrome:820:857
        church:771:906 cigarette-off:710:967 cigarette:967:759 circle-alert:918:808 circle-arrow-down:869:857
        circle-arrow-left:820:906 circle-arrow-out-down-left:771:955 circle-arrow-out-down-right:967:808
        circle-arrow-out-up-left:918:857 circle-arrow-out-up-right:869:906 circle-arrow-right:820:955
        circle-arrow-up:967:857 circle-check-big:918:906 circle-check:869:955 circle-chevron-down:967:906
        circle-chevron-left:918:955 circle-chevron-right:967:955
    ]])

    RegisterAtlas(16898613044, [[
        circle-chevron-up:771:0 circle-dashed:0:771 circle-divide:771:257 circle-dollar-sign:257:771
        circle-dot-dashed:771:514 circle-dot:514:771 circle-ellipsis:820:0 circle-equal:771:49
        circle-fading-plus:49:771 circle-gauge:0:820 circle-help:820:257 circle-minus:771:306 circle-off:306:771
        circle-parking-off:257:820 circle-parking:820:514 circle-pause:771:563 circle-percent:563:771
        circle-play:514:820 circle-plus:869:0 circle-power:820:49 circle-slash-2:771:98 circle-slash:98:771
        circle-stop:49:820 circle-user-round:0:869 circle-user:869:257 circle-x:820:306 circle:771:355
        circuit-board:355:771 citrus:306:820 clapperboard:257:869 clipboard-check:869:514 clipboard-copy:820:563
        clipboard-edit:771:612 clipboard-list:612:771 clipboard-minus:563:820 clipboard-paste:514:869
        clipboard-pen-line:918:0 clipboard-pen:869:49 clipboard-plus:820:98 clipboard-signature:771:147
        clipboard-type:147:771 clipboard-x:98:820 clipboard:49:869 clock-1:0:918 clock-10:918:257 clock-11:869:306
        clock-12:820:355 clock-2:771:404 clock-3:404:771 clock-4:355:820 clock-5:306:869 clock-6:257:918
        clock-7:918:514 clock-8:869:563 clock-9:820:612 clock:771:661 cloud-cog:661:771 cloud-download:612:820
        cloud-drizzle:563:869 cloud-fog:514:918 cloud-hail:967:0 cloud-lightning:918:49 cloud-moon-rain:869:98
        cloud-moon:820:147 cloud-off:771:196 cloud-rain-wind:196:771 cloud-rain:147:820 cloud-snow:98:869
        cloud-sun-rain:49:918 cloud-sun:0:967 cloud-upload:967:257 cloud:918:306 cloudy:869:355 clover:820:404
        club:771:453 code-2:453:771 code-xml:404:820 code:355:869 codepen:306:918 codesandbox:257:967 coffee:967:514
        cog:918:563 coins:869:612 columns-2:820:661 columns-3:771:710 columns-4:710:771 columns:661:820
        combine:612:869 command:563:918 compass:514:967 component:967:49 computer:918:98 concierge-bell:869:147
        cone:820:196 construction:196:820 contact-2:147:869 contact-round:98:918 contact:49:967 container:967:306
        contrast:918:355 cookie:869:404 cooking-pot:820:453 copy-check:453:820 copy-minus:404:869 copy-plus:355:918
        copy-slash:306:967 copy-x:967:563 copy:918:612 copyleft:869:661 copyright:820:710 corner-down-left:771:759
        corner-down-right:710:820 corner-left-down:661:869 corner-left-up:612:918 corner-right-down:563:967
        corner-right-up:967:98 corner-up-left:918:147 corner-up-right:869:196 cpu:196:869 creative-commons:147:918
        credit-card:98:967 croissant:967:355 crop:918:404 cross:869:453 crosshair:453:869 crown:404:918 cuboid:355:967
        cup-soda:967:612 currency:918:661 cylinder:869:710 database-backup:820:759 database-zap:771:808
        database:710:869 delete:661:918 dessert:612:967 diameter:967:147 diamond-percent:918:196 diamond:196:918
        dice-1:147:967 dice-2:967:404 dice-3:918:453 dice-4:453:918 dice-5:404:967 dice-6:967:661 dices:918:710
        diff:869:759 disc-2:820:808 disc-3:771:857 disc-album:710:918 disc:661:967 divide-circle:967:196
        divide-square:196:967 divide:967:453 dna-off:453:967 dna:967:710 dock:918:759 dog:869:808 dollar-sign:820:857
        donut:771:906 door-closed:710:967 door-open:967:759 dot:918:808 download-cloud:869:857 download:820:906
        drafting-compass:771:955 drama:967:808 dribbble:918:857 drill:869:906 droplet:820:955 droplets:967:857
        drum:918:906 drumstick:869:955 dumbbell:967:906 ear-off:918:955 ear:967:955
    ]])

    RegisterAtlas(16898613353, [[
        earth-lock:771:0 earth:0:771 eclipse:771:257 egg-fried:257:771 egg-off:771:514 egg:514:771
        ellipsis-vertical:820:0 ellipsis:771:49 equal-not:49:771 equal:0:820 eraser:820:257 euro:771:306
        expand:306:771 external-link:257:820 eye-off:820:514 eye:771:563 facebook:563:771 factory:514:820 fan:869:0
        fast-forward:820:49 feather:771:98 fence:98:771 ferris-wheel:49:820 figma:0:869 file-archive:869:257
        file-audio-2:820:306 file-audio:771:355 file-axis-3d:355:771 file-badge-2:306:820 file-badge:257:869
        file-bar-chart-2:869:514 file-bar-chart:820:563 file-box:771:612 file-check-2:612:771 file-check:563:820
        file-clock:514:869 file-code-2:918:0 file-code:869:49 file-cog:820:98 file-diff:771:147 file-digit:147:771
        file-down:98:820 file-edit:49:869 file-heart:0:918 file-image:918:257 file-input:869:306 file-json-2:820:355
        file-json:771:404 file-key-2:404:771 file-key:355:820 file-line-chart:306:869 file-lock-2:257:918
        file-lock:918:514 file-minus-2:869:563 file-minus:820:612 file-music:771:661 file-output:661:771
        file-pen-line:612:820 file-pen:563:869 file-pie-chart:514:918 file-plus-2:967:0 file-plus:918:49
        file-question:869:98 file-scan:820:147 file-search-2:771:196 file-search:196:771 file-signature:147:820
        file-sliders:98:869 file-spreadsheet:49:918 file-stack:0:967 file-symlink:967:257 file-terminal:918:306
        file-text:869:355 file-type-2:820:404 file-type:771:453 file-up:453:771 file-video-2:404:820
        file-video:355:869 file-volume-2:306:918 file-volume:257:967 file-warning:967:514 file-x-2:918:563
        file-x:869:612 file:820:661 files:771:710 film:710:771 filter-x:661:820 filter:612:869 fingerprint:563:918
        fire-extinguisher:514:967 fish-off:967:49 fish-symbol:918:98 fish:869:147 flag-off:820:196
        flag-triangle-left:196:820 flag-triangle-right:147:869 flag:98:918 flame-kindling:49:967 flame:967:306
        flashlight-off:918:355 flashlight:869:404 flask-conical-off:820:453 flask-conical:453:820 flask-round:404:869
        flip-horizontal-2:355:918 flip-horizontal:306:967 flip-vertical-2:967:563 flip-vertical:918:612
        flower-2:869:661 flower:820:710 focus:771:759 fold-horizontal:710:820 fold-vertical:661:869
        folder-archive:612:918 folder-check:563:967 folder-clock:967:98 folder-closed:918:147 folder-cog:869:196
        folder-dot:196:869 folder-down:147:918 folder-edit:98:967 folder-git-2:967:355 folder-git:918:404
        folder-heart:869:453 folder-input:453:869 folder-kanban:404:918 folder-key:355:967 folder-lock:967:612
        folder-minus:918:661 folder-open-dot:869:710 folder-open:820:759 folder-output:771:808 folder-pen:710:869
        folder-plus:661:918 folder-root:612:967 folder-search-2:967:147 folder-search:918:196 folder-symlink:196:918
        folder-sync:147:967 folder-tree:967:404 folder-up:918:453 folder-x:453:918 folder:404:967 folders:967:661
        footprints:918:710 forklift:869:759 form-input:820:808 forward:771:857 frame:710:918 framer:661:967
        frown:967:196 fuel:196:967 fullscreen:967:453 function-square:453:967 gallery-horizontal-end:967:710
        gallery-horizontal:918:759 gallery-thumbnails:869:808 gallery-vertical-end:820:857 gallery-vertical:771:906
        gamepad-2:710:967 gamepad:967:759 gantt-chart-square:918:808 gantt-chart:869:857 gauge-circle:820:906
        gauge:771:955 gavel:967:808 gem:918:857 ghost:869:906 gift:820:955 git-branch-plus:967:857 git-branch:918:906
        git-commit-horizontal:869:955 git-commit-vertical:967:906 git-compare-arrows:918:955 git-compare:967:955
    ]])

    RegisterAtlas(16898613509, [[
        git-fork:771:0 git-graph:0:771 git-merge:771:257 git-pull-request-arrow:257:771
        git-pull-request-closed:771:514 git-pull-request-create-arrow:514:771 git-pull-request-create:820:0
        git-pull-request-draft:771:49 git-pull-request:49:771 github:0:820 gitlab:820:257 glass-water:771:306
        glasses:306:771 globe-2:257:820 globe-lock:820:514 globe:771:563 goal:563:771 grab:514:820
        graduation-cap:869:0 grape:820:49 grid-2x2:771:98 grid-3x3:98:771 grip-horizontal:49:820 grip-vertical:0:869
        grip:869:257 group:820:306 guitar:771:355 ham:355:771 hammer:306:820 hand-coins:257:869 hand-heart:869:514
        hand-helping:820:563 hand-metal:771:612 hand-platter:612:771 hand:563:820 handshake:514:869
        hard-drive-download:918:0 hard-drive-upload:869:49 hard-drive:820:98 hard-hat:771:147 hash:147:771 haze:98:820
        hdmi-port:49:869 heading-1:0:918 heading-2:918:257 heading-3:869:306 heading-4:820:355 heading-5:771:404
        heading-6:404:771 heading:355:820 headphones:306:869 headset:257:918 heart-crack:918:514
        heart-handshake:869:563 heart-off:820:612 heart-pulse:771:661 heart:661:771 heater:612:820 help-circle:563:869
        helping-hand:514:918 hexagon:967:0 highlighter:918:49 history:869:98 home:820:147 hop-off:771:196 hop:196:771
        hospital:147:820 hotel:98:869 hourglass:49:918 ice-cream-2:0:967 ice-cream-bowl:967:257 ice-cream-cone:918:306
        ice-cream:869:355 image-down:820:404 image-minus:771:453 image-off:453:771 image-plus:404:820 image-up:355:869
        image:306:918 images:257:967 import:967:514 inbox:918:563 indent-decrease:869:612 indent-increase:820:661
        indent:771:710 indian-rupee:710:771 infinity:661:820 info:612:869 inspection-panel:563:918 instagram:514:967
        italic:967:49 iteration-ccw:918:98 iteration-cw:869:147 japanese-yen:820:196 joystick:196:820
        kanban-square-dashed:147:869 kanban-square:98:918 kanban:49:967 key-round:967:306 key-square:918:355
        key:869:404 keyboard-music:820:453 keyboard:453:820 lamp-ceiling:404:869 lamp-desk:355:918 lamp-floor:306:967
        lamp-wall-down:967:563 lamp-wall-up:918:612 lamp:869:661 land-plot:820:710 landmark:771:759 languages:710:820
        laptop-2:661:869 laptop-minimal:612:918 laptop:563:967 lasso-select:967:98 lasso:918:147 laugh:869:196
        layers-2:196:869 layers-3:147:918 layers:98:967 layout-dashboard:967:355 layout-grid:918:404
        layout-list:869:453 layout-panel-left:453:869 layout-panel-top:404:918 layout-template:355:967 layout:967:612
        leaf:918:661 leafy-green:869:710 library-big:820:759 library-square:771:808 library:710:869 life-buoy:661:918
        ligature:612:967 lightbulb-off:967:147 lightbulb:918:196 line-chart:196:918 link-2-off:147:967 link-2:967:404
        link:918:453 linkedin:453:918 list-checks:404:967 list-collapse:967:661 list-end:918:710 list-filter:869:759
        list-minus:820:808 list-music:771:857 list-ordered:710:918 list-plus:661:967 list-restart:967:196
        list-start:196:967 list-todo:967:453 list-tree:453:967 list-video:967:710 list-x:918:759 list:869:808
        loader-2:820:857 loader-circle:771:906 loader:710:967 locate-fixed:967:759 locate-off:918:808 locate:869:857
        lock-keyhole-open:820:906 lock-keyhole:771:955 lock-open:967:808 lock:918:857 log-in:869:906 log-out:820:955
        lollipop:967:857 luggage:918:906 m-square:869:955 magnet:967:906 mail-check:918:955 mail-minus:967:955
    ]])

    RegisterAtlas(16898613613, [[
        mail-open:771:0 mail-plus:0:771 mail-question:771:257 mail-search:257:771 mail-warning:771:514 mail-x:514:771
        mail:820:0 mailbox:771:49 mails:49:771 map-pin-off:0:820 map-pin:820:257 map-pinned:771:306 map:306:771
        martini:257:820 maximize-2:820:514 maximize:771:563 medal:563:771 megaphone-off:514:820 megaphone:869:0
        meh:820:49 memory-stick:771:98 menu-square:98:771 menu:49:820 merge:0:869 message-circle-code:869:257
        message-circle-dashed:820:306 message-circle-heart:771:355 message-circle-more:355:771
        message-circle-off:306:820 message-circle-plus:257:869 message-circle-question:869:514
        message-circle-reply:820:563 message-circle-warning:771:612 message-circle-x:612:771 message-circle:563:820
        message-square-code:514:869 message-square-dashed:918:0 message-square-diff:869:49 message-square-dot:820:98
        message-square-heart:771:147 message-square-more:147:771 message-square-off:98:820 message-square-plus:49:869
        message-square-quote:0:918 message-square-reply:918:257 message-square-share:869:306
        message-square-text:820:355 message-square-warning:771:404 message-square-x:404:771 message-square:355:820
        messages-square:306:869 mic-2:257:918 mic-off:918:514 mic-vocal:869:563 mic:820:612 microscope:771:661
        microwave:661:771 milestone:612:820 milk-off:563:869 milk:514:918 minimize-2:967:0 minimize:918:49
        minus-circle:869:98 minus-square:820:147 minus:771:196 monitor-check:196:771 monitor-dot:147:820
        monitor-down:98:869 monitor-off:49:918 monitor-pause:0:967 monitor-play:967:257 monitor-smartphone:918:306
        monitor-speaker:869:355 monitor-stop:820:404 monitor-up:771:453 monitor-x:453:771 monitor:404:820
        moon-star:355:869 moon:306:918 more-horizontal:257:967 more-vertical:967:514 mountain-snow:918:563
        mountain:869:612 mouse-pointer-2:820:661 mouse-pointer-click:771:710 mouse-pointer-square-dashed:710:771
        mouse-pointer-square:661:820 mouse-pointer:612:869 mouse:563:918 move-3d:514:967 move-diagonal-2:967:49
        move-diagonal:918:98 move-down-left:869:147 move-down-right:820:196 move-down:196:820 move-horizontal:147:869
        move-left:98:918 move-right:49:967 move-up-left:967:306 move-up-right:918:355 move-up:869:404
        move-vertical:820:453 move:453:820 music-2:404:869 music-3:355:918 music-4:306:967 music:967:563
        navigation-2-off:918:612 navigation-2:869:661 navigation-off:820:710 navigation:771:759 network:710:820
        newspaper:661:869 nfc:612:918 notebook-pen:563:967 notebook-tabs:967:98 notebook-text:918:147 notebook:869:196
        notepad-text-dashed:196:869 notepad-text:147:918 nut-off:98:967 nut:967:355 octagon-alert:918:404
        octagon-pause:869:453 octagon-x:453:869 octagon:404:918 option:355:967 orbit:967:612 outdent:918:661
        package-2:869:710 package-check:820:759 package-minus:771:808 package-open:710:869 package-plus:661:918
        package-search:612:967 package-x:967:147 package:918:196 paint-bucket:196:918 paint-roller:147:967
        paintbrush-2:967:404 paintbrush:918:453 palette:453:918 palmtree:404:967 panel-bottom-close:967:661
        panel-bottom-dashed:918:710 panel-bottom-inactive:869:759 panel-bottom-open:820:808 panel-bottom:771:857
        panel-left-close:710:918 panel-left-dashed:661:967 panel-left-inactive:967:196 panel-left-open:196:967
        panel-left:967:453 panel-right-close:453:967 panel-right-dashed:967:710 panel-right-inactive:918:759
        panel-right-open:869:808 panel-right:820:857 panel-top-close:771:906 panel-top-dashed:710:967
        panel-top-inactive:967:759 panel-top-open:918:808 panel-top:869:857 panels-left-bottom:820:906
        panels-right-bottom:771:955 panels-top-left:967:808 paperclip:918:857 parentheses:869:906
        parking-circle-off:820:955 parking-circle:967:857 parking-meter:918:906 parking-square-off:869:955
        parking-square:967:906 party-popper:918:955 pause-circle:967:955
    ]])

    RegisterAtlas(16898613699, [[
        pause-octagon:771:0 pause:0:771 paw-print:771:257 pc-case:257:771 pen-line:771:514 pen-square:514:771
        pen-tool:820:0 pen:771:49 pencil-line:49:771 pencil-ruler:0:820 pencil:820:257 pentagon:771:306
        percent-circle:306:771 percent-diamond:257:820 percent-square:820:514 percent:771:563 person-standing:563:771
        phone-call:514:820 phone-forwarded:869:0 phone-incoming:820:49 phone-missed:771:98 phone-off:98:771
        phone-outgoing:49:820 phone:0:869 pi-square:869:257 pi:820:306 piano:771:355 pickaxe:355:771
        picture-in-picture-2:306:820 picture-in-picture:257:869 pie-chart:869:514 piggy-bank:820:563
        pilcrow-square:771:612 pilcrow:612:771 pill:563:820 pin-off:514:869 pin:918:0 pipette:869:49 pizza:820:98
        plane-landing:771:147 plane-takeoff:147:771 plane:98:820 play-circle:49:869 play-square:0:918 play:918:257
        plug-2:869:306 plug-zap-2:820:355 plug-zap:771:404 plug:404:771 plus-circle:355:820 plus-square:306:869
        plus:257:918 pocket-knife:918:514 pocket:869:563 podcast:820:612 pointer-off:771:661 pointer:661:771
        popcorn:612:820 popsicle:563:869 pound-sterling:514:918 power-circle:967:0 power-off:918:49
        power-square:869:98 power:820:147 presentation:771:196 printer:196:771 projector:147:820 proportions:98:869
        puzzle:49:918 pyramid:0:967 qr-code:967:257 quote:918:306 rabbit:869:355 radar:820:404 radiation:771:453
        radical:453:771 radio-receiver:404:820 radio-tower:355:869 radio:306:918 radius:257:967 rail-symbol:967:514
        rainbow:918:563 rat:869:612 ratio:820:661 receipt-cent:771:710 receipt-euro:710:771
        receipt-indian-rupee:661:820 receipt-japanese-yen:612:869 receipt-pound-sterling:563:918
        receipt-russian-ruble:514:967 receipt-swiss-franc:967:49 receipt-text:918:98 receipt:869:147
        rectangle-ellipsis:820:196 rectangle-horizontal:196:820 rectangle-vertical:147:869 recycle:98:918
        redo-2:49:967 redo-dot:967:306 redo:918:355 refresh-ccw-dot:869:404 refresh-ccw:820:453 refresh-cw-off:453:820
        refresh-cw:404:869 refrigerator:355:918 regex:306:967 remove-formatting:967:563 repeat-1:918:612
        repeat-2:869:661 repeat:820:710 replace-all:771:759 replace:710:820 reply-all:661:869 reply:612:918
        rewind:563:967 ribbon:967:98 rocket:918:147 rocking-chair:869:196 roller-coaster:196:869 rotate-3d:147:918
        rotate-ccw-square:98:967 rotate-ccw:967:355 rotate-cw-square:918:404 rotate-cw:869:453 route-off:453:869
        route:404:918 router:355:967 rows-2:967:612 rows-3:918:661 rows-4:869:710 rows:820:759 rss:771:808
        ruler:710:869 russian-ruble:661:918 sailboat:612:967 salad:967:147 sandwich:918:196 satellite-dish:196:918
        satellite:147:967 save-all:967:404 save:918:453 scale-3d:453:918 scale:404:967 scaling:967:661
        scan-barcode:918:710 scan-eye:869:759 scan-face:820:808 scan-line:771:857 scan-search:710:918
        scan-text:661:967 scan:967:196 scatter-chart:196:967 school-2:967:453 school:453:967
        scissors-line-dashed:967:710 scissors-square-dashed-bottom:918:759 scissors-square:869:808 scissors:820:857
        screen-share-off:771:906 screen-share:710:967 scroll-text:967:759 scroll:918:808 search-check:869:857
        search-code:820:906 search-slash:771:955 search-x:967:808 search:918:857 send-horizontal:869:906
        send-to-back:820:955 send:967:857 separator-horizontal:918:906 separator-vertical:869:955 server-cog:967:906
        server-crash:918:955 server-off:967:955
    ]])

    RegisterAtlas(16898613777, [[
        server:771:0 settings-2:0:771 settings:771:257 shapes:257:771 share-2:771:514 share:514:771 sheet:820:0
        shell:771:49 shield-alert:49:771 shield-ban:0:820 shield-check:820:257 shield-ellipsis:771:306
        shield-half:306:771 shield-minus:257:820 shield-off:820:514 shield-plus:771:563 shield-question:563:771
        shield-x:514:820 shield:869:0 ship-wheel:820:49 ship:771:98 shirt:98:771 shopping-bag:49:820
        shopping-basket:0:869 shopping-cart:869:257 shovel:820:306 shower-head:771:355 shrink:355:771 shrub:306:820
        shuffle:257:869 sigma-square:869:514 sigma:820:563 signal-high:771:612 signal-low:612:771
        signal-medium:563:820 signal-zero:514:869 signal:918:0 signpost-big:869:49 signpost:820:98 siren:771:147
        skip-back:147:771 skip-forward:98:820 skull:49:869 slack:0:918 slash:918:257 slice:869:306
        sliders-horizontal:820:355 sliders-vertical:771:404 sliders:404:771 smartphone-charging:355:820
        smartphone-nfc:306:869 smartphone:257:918 smile-plus:918:514 smile:869:563 snail:820:612 snowflake:771:661
        sofa:661:771 soup:612:820 space:563:869 spade:514:918 sparkle:967:0 sparkles:918:49 speaker:869:98
        speech:820:147 spell-check-2:771:196 spell-check:196:771 spline:147:820 split-square-horizontal:98:869
        split-square-vertical:49:918 split:0:967 spray-can:967:257 sprout:918:306 square-activity:869:355
        square-arrow-down-left:820:404 square-arrow-down-right:771:453 square-arrow-down:453:771
        square-arrow-left:404:820 square-arrow-out-down-left:355:869 square-arrow-out-down-right:306:918
        square-arrow-out-up-left:257:967 square-arrow-out-up-right:967:514 square-arrow-right:918:563
        square-arrow-up-left:869:612 square-arrow-up-right:820:661 square-arrow-up:771:710 square-asterisk:710:771
        square-bottom-dashed-scissors:661:820 square-check-big:612:869 square-check:563:918
        square-chevron-down:514:967 square-chevron-left:967:49 square-chevron-right:918:98 square-chevron-up:869:147
        square-code:820:196 square-dashed-bottom-code:196:820 square-dashed-bottom:147:869 square-dashed-kanban:98:918
        square-dashed-mouse-pointer:49:967 square-divide:967:306 square-dot:918:355 square-equal:869:404
        square-function:820:453 square-gantt-chart:453:820 square-kanban:404:869 square-library:355:918
        square-m:306:967 square-menu:967:563 square-minus:918:612 square-mouse-pointer:869:661
        square-parking-off:820:710 square-parking:771:759 square-pen:710:820 square-percent:661:869 square-pi:612:918
        square-pilcrow:563:967 square-play:967:98 square-plus:918:147 square-power:869:196 square-radical:196:869
        square-scissors:147:918 square-sigma:98:967 square-slash:967:355 square-split-horizontal:918:404
        square-split-vertical:869:453 square-stack:453:869 square-terminal:404:918 square-user-round:355:967
        square-user:967:612 square-x:918:661 square:869:710 squircle:820:759 squirrel:771:808 stamp:710:869
        star-half:661:918 star-off:612:967 star:967:147 step-back:918:196 step-forward:196:918 stethoscope:147:967
        sticker:967:404 sticky-note:918:453 stop-circle:453:918 store:404:967 stretch-horizontal:967:661
        stretch-vertical:918:710 strikethrough:869:759 subscript:820:808 subtitles:771:857 sun-dim:710:918
        sun-medium:661:967 sun-moon:967:196 sun-snow:196:967 sun:967:453 sunrise:453:967 sunset:967:710
        superscript:918:759 swatch-book:869:808 swiss-franc:820:857 switch-camera:771:906 sword:710:967 swords:967:759
        syringe:918:808 table-2:869:857 table-cells-merge:820:906 table-cells-split:771:955
        table-columns-split:967:808 table-properties:918:857 table-rows-split:869:906 table:820:955
        tablet-smartphone:967:857 tablet:918:906 tablets:869:955 tag:967:906 tags:918:955 tally-1:967:955
    ]])

    RegisterAtlas(16898613869, [[
        tally-2:771:0 tally-3:0:771 tally-4:771:257 tally-5:257:771 tangent:771:514 target:514:771 telescope:820:0
        tent-tree:771:49 tent:49:771 terminal-square:0:820 terminal:820:257 test-tube-2:771:306
        test-tube-diagonal:306:771 test-tube:257:820 test-tubes:820:514 text-cursor-input:771:563 text-cursor:563:771
        text-quote:514:820 text-search:869:0 text-select:820:49 text:771:98 theater:98:771
        thermometer-snowflake:49:820 thermometer-sun:0:869 thermometer:869:257 thumbs-down:820:306 thumbs-up:771:355
        ticket-check:355:771 ticket-minus:306:820 ticket-percent:257:869 ticket-plus:869:514 ticket-slash:820:563
        ticket-x:771:612 ticket:612:771 timer-off:563:820 timer-reset:514:869 timer:918:0 toggle-left:869:49
        toggle-right:820:98 tornado:771:147 torus:147:771 touchpad-off:98:820 touchpad:49:869 tower-control:0:918
        toy-brick:918:257 tractor:869:306 traffic-cone:820:355 train-front-tunnel:771:404 train-front:404:771
        train-track:355:820 tram-front:306:869 trash-2:257:918 trash:918:514 tree-deciduous:869:563 tree-palm:820:612
        tree-pine:771:661 trees:661:771 trello:612:820 trending-down:563:869 trending-up:514:918 triangle-alert:967:0
        triangle-right:918:49 triangle:869:98 trophy:820:147 truck:771:196 turtle:196:771 tv-2:147:820 tv:98:869
        twitch:49:918 twitter:0:967 type:967:257 umbrella-off:918:306 umbrella:869:355 underline:820:404
        undo-2:771:453 undo-dot:453:771 undo:404:820 unfold-horizontal:355:869 unfold-vertical:306:918 ungroup:257:967
        university:967:514 unlink-2:918:563 unlink:869:612 unlock-keyhole:820:661 unlock:771:710 unplug:710:771
        upload-cloud:661:820 upload:612:869 usb:563:918 user-2:514:967 user-check-2:967:49 user-check:918:98
        user-circle-2:869:147 user-circle:820:196 user-cog-2:196:820 user-cog:147:869 user-minus-2:98:918
        user-minus:49:967 user-plus-2:967:306 user-plus:918:355 user-round-check:869:404 user-round-cog:820:453
        user-round-minus:453:820 user-round-plus:404:869 user-round-search:355:918 user-round-x:306:967
        user-round:967:563 user-search:918:612 user-square-2:869:661 user-square:820:710 user-x-2:771:759
        user-x:710:820 user:661:869 users-2:612:918 users-round:563:967 users:967:98 utensils-crossed:918:147
        utensils:869:196 utility-pole:196:869 variable:147:918 vault:98:967 vegan:967:355 venetian-mask:918:404
        vibrate-off:869:453 vibrate:453:869 video-off:404:918 video:355:967 videotape:967:612 view:918:661
        voicemail:869:710 volume-1:820:759 volume-2:771:808 volume-x:710:869 volume:661:918 vote:612:967
        wallet-2:967:147 wallet-cards:918:196 wallet-minimal:196:918 wallet:147:967 wallpaper:967:404 wand-2:918:453
        wand-sparkles:453:918 wand:404:967 warehouse:967:661 washing-machine:918:710 watch:869:759 waves:820:808
        waypoints:771:857 webcam:710:918 webhook-off:661:967 webhook:967:196 weight:196:967 wheat-off:967:453
        wheat:453:967 whole-word:967:710 wifi-off:918:759 wifi:869:808 wind:820:857 wine-off:771:906 wine:710:967
        workflow:967:759 worm:918:808 wrap-text:869:857 wrench:820:906 x-circle:771:955 x-octagon:967:808
        x-square:918:857 x:869:906 youtube:820:955 zap-off:967:857 zap:918:906 zoom-in:869:955 zoom-out:967:906
    ]])
end
--#endregion

local Theme: Options = {}
local Execution: Options = {}
local Interface: Options = {}

local Utilities = {}
local Render = {}
local VisualTweens = {}
local Popup = {}
local Files = {}
local Config = {}
Vanta.Config = Config

type Notification = {
    Id: number,
    Options: Options,
    Start: number,
    Position: string,
    Danger: boolean?,
    Exit: number?,
    Phase: number?,
    Goal: number?,
    Time: number?,
}

local Notifications: { Notification } = {}
local Nodes: { [string]: Node } = {}
local States: Options = {}
local StateIds: { [any]: string } = setmetatable({}, { __mode = "k" }) :: any

local Offset = UDim2.fromOffset
local Rect = UDim2.new
local Full = UDim2.fromScale(1, 1)
local White = Color3.new(1, 1, 1)
local VantaLogo = "rbxassetid://92250694025116"
local Black = Color3.new()
local Input = Services.Input
local Key = Enum.KeyCode

--#region Theme
do
    local Faces: { [Enum.Font]: Font } = {}

    function Utilities.FontFace(font: Font | Enum.Font): Font
        if typeof(font) == "Font" then
            return font
        end

        if not Faces[font] then
            Faces[font] = Font.fromEnum(font)
        end
        return Faces[font]
    end

    local MediumFaces: { [Font]: Font } = {}

    function Utilities.MediumFace(font: Font | Enum.Font): Font
        local face = Utilities.FontFace(font)
        if not MediumFaces[face] then
            MediumFaces[face] = Font.new(face.Family, Enum.FontWeight.Medium, face.Style)
        end
        return MediumFaces[face]
    end

    local Hex = Color3.fromHex
    Vanta.DefaultTheme = table.freeze({
        Window = Hex("0D0D0F"),
        Sidebar = Hex("101012"),
        Section = Hex("141416"),
        Input = Hex("1B1B1E"),
        Border = Hex("29292D"),
        Text = Hex("F2F2F4"),
        Secondary = Hex("929298"),
        Accent = Hex("EEEEF0"),
        Success = Hex("65C98A"),
        Warning = Hex("E7B85C"),
        Error = Hex("E16B70"),
        DangerAccent = Hex("F07880"),
        Information = Hex("A9BBD5"),
        Font = Enum.Font.Roboto,
        Bold = Font.new("rbxasset://fonts/families/Roboto.json", Enum.FontWeight.Medium),
        TextSize = 16,
        IconSize = 19,
        Radius = 6,
        BorderSize = 1,
        Padding = 14,
        Gap = 10,
        Height = 31,
        Transparency = 0,
        Shadow = 0.84,
        Glow = 0.18,
        WindowTransparency = 0,
        Blur = 0,
        ListRowHeight = 20,
        Animate = true,
        Hover = 0.1,
        Press = 0.08,
        Toggle = 0.21,
        Tab = 0.26,
        Collapse = 0.28,
        Sweep = 2.8,
        Click = 0.18,
        Popup = 0.16,
        Toast = 0.22,
        NotificationPosition = "BottomRight",
        Opening = 0.34,
        Closing = 0.28,
    })
    Theme = table.clone(Vanta.DefaultTheme) :: Options

    function Vanta.SetTheme(values: Options): ()
        for key, value in values do
            Theme[key] = value
        end
    end

    function Utilities.DangerTheme(base: Options): Options
        if base.Danger then
            return base
        end

        local style = table.clone(base)
        local red: Color3 = base.DangerAccent
        style.Danger = true
        style.Accent = red
        style.Text = red:Lerp(White, 0.41)
        style.Secondary = red:Lerp(base.Secondary, 0.46)
        style.Window = base.Window:Lerp(red, 0.045)
        style.Sidebar = base.Sidebar:Lerp(red, 0.055)
        style.Section = base.Section:Lerp(red, 0.065)
        style.Input = base.Input:Lerp(red, 0.12)
        style.Border = base.Border:Lerp(red, 0.39)
        return style
    end

    function Vanta.Style(values: Options, body: Body): ()
        local previous = Theme
        Theme = table.clone(if values.Danger then Utilities.DangerTheme(previous) else previous)
        Vanta.SetTheme(values)
        body()
        Theme = previous
    end
end
--#endregion

--#region File Utilities
do
    local Environment: Options = getfenv()
    Files.Api = Environment
    Files.Persistent = false

    function Utilities.Try(callback: Body): (boolean, string?)
        local ok, err = pcall(function(): boolean
            callback()
            return true
        end)
        return ok, if ok then nil else tostring(err)
    end
    Files.Root = "Z-Ware/" .. tostring(game.GameId)
    Files.Profiles = "/Configs/Vanta"
    Files.Memory = {} :: { [string]: string? }

    function Files.Valid(name: string): boolean
        return type(name) == "string" and #name <= 64 and name:match("^[%w_%-][%w_ %-]*$") ~= nil
            and name:sub(-1) ~= " "
    end

    function Files.Ensure(folder: string): ()
        local path = ""
        for part in folder:gmatch("[^/]+") do
            path = if path == "" then part else path .. "/" .. part
            if not Environment.isfolder(path) then
                Environment.makefolder(path)
            end
        end
    end

    function Files.Read(name: string): string?
        local path = Files.Root .. Files.Profiles .. "/" .. name
        if not Files.Persistent then
            return Files.Memory[path]
        end

        return if Environment.isfile(path) then Environment.readfile(path) else nil
    end

    function Files.Write(name: string, content: string?): ()
        local folder = Files.Root .. Files.Profiles
        local path = folder .. "/" .. name
        if not Files.Persistent then
            Files.Memory[path] = content
            return
        end

        Files.Ensure(folder)
        if content then
            Environment.writefile(path, content)
        elseif Environment.isfile(path) then
            Environment.delfile(path)
        end
    end
end
--#endregion

--#region Custom Assets
do
    type Asset = { Uri: string?, Fallback: string | number }
    local Assets: { [string]: Asset } = {}

    function Vanta.RegisterAsset(name: string, options: Options): (boolean, string?)
        assert(Files.Valid(name), "Invalid asset name")
        local api = Files.Api
        local resolve = api.getcustomasset or api.getsynasset
        local asset: Asset = { Fallback = options.Fallback or "image" }
        Assets[name] = asset
        if type(resolve) ~= "function" then
            return false, "Local assets unavailable"
        end

        local ok, err = Utilities.Try(function(): ()
            local folder = Files.Root .. "/Cache/Vanta"
            local path = options.Path or folder .. "/" .. name .. ".png"
            if not options.Path and (options.Refresh or not api.isfile(path)) then
                local url = options.Url
                assert(type(url) == "string" and url:match("^https://"), "Expected an HTTPS PNG URL")
                local data = (game :: any):HttpGet(url)
                assert(#data <= 8388608 and data:sub(1, 8) == "\137PNG\r\n\26\n", "Invalid PNG or larger than 8 MB")
                Files.Ensure(folder)
                api.writefile(path, data)
            end
            local uri = resolve(path)
            assert(type(uri) == "string" and uri ~= "", "Asset registration failed")
            asset.Uri = uri
        end)
        return ok, if ok then nil else tostring(err)
    end

    function Utilities.Asset(name: string): string | number
        local asset = Assets[name:sub(2)]
        return if asset then asset.Uri or asset.Fallback else "image"
    end
end
--#endregion

--#region Icon Lookup
do
    local IconNames: { string } = {}
    for name in Icons do
        table.insert(IconNames, name)
    end

    table.sort(IconNames)
    table.freeze(IconNames)

    local LastQuery = ""
    local Matches = IconNames
    type Tile = { Uri: string, Origin: Vector2 }
    local Tiles: { [string]: Tile } = {}
    local TileSize = Vector2.new(48, 48)

    function Vanta.IconNames(_query: string?): { string }
        local query = string.lower(_query or "")
        if query == "" then
            return IconNames
        end

        if query ~= LastQuery then
            LastQuery = query
            local filtered: { string } = {}
            for _, name in IconNames do
                if string.find(name, query, 1, true) then
                    table.insert(filtered, name)
                end
            end
            Matches = table.freeze(filtered)
        end
        return Matches
    end

    function Vanta.IconAsset(name: string | number): (string, Vector2, Vector2)
        local id = tostring(name)
        if id:sub(1, 1) == "@" then
            id = tostring(Utilities.Asset(id))
        end
        local cached = Tiles[id]
        if cached then
            return cached.Uri, cached.Origin, TileSize
        end

        local tile = Icons[id:gsub("^lucide%-", ""):lower()]
        if tile then
            local uri = "rbxassetid://" .. tile[1]
            local origin = Vector2.new(tile[2], tile[3])
            Tiles[id] = { Uri = uri, Origin = origin }
            return uri, origin, TileSize
        end

        return if tonumber(id) then "rbxassetid://" .. id else id, Vector2.zero, Vector2.zero
    end
end
--#endregion

--#region State
do
    function Vanta.State<T>(id: string, initial: T): State<T>
        if States[id] then
            return States[id]
        end

        local current = initial
        local listeners: { [(T) -> ()]: boolean } = {}
        local state: State<T> = {
            Get = function(self: State<T>): T
                return current
            end,
            Set = function(self: State<T>, value: T): boolean
                if current == value then
                    return false
                end

                current = value
                for callback in listeners do
                    callback(value)
                end
                return true
            end,
            Subscribe = function(self: State<T>, callback: (T) -> ()): Body
                listeners[callback] = true
                return function(): ()
                    listeners[callback] = nil
                end
            end,
        }
        States[id] = state
        StateIds[state] = id
        return state
    end

    function Vanta.Forget(id: string): ()
        States[id] = nil
    end

    function Utilities.Change(node: Node, state: any, value: any): ()
        if state:Set(value) then
            node.Data.Changed = true
        end
    end

    function Utilities.Result(node: Node, _value: any?): Result
        local data = node.Data
        local result = {
            Clicked = data.Clicked == true,
            Changed = data.Changed == true,
            Hovered = data.Hover == true,
            Value = _value,
            Instance = node.Object,
        }
        data.Clicked, data.Changed = false, false
        return result
    end
end
--#endregion

--#region Reconciliation
do
    function Render.Set(node: Node, key: string, value: any, _duration: number?): ()
        local previous = node.Props[key]
        if previous == value and (Theme.Animate or not node.Tweens[key]) then
            return
        end

        node.Props[key] = value
        local tween = node.Tweens[key]
        if tween then
            tween:Cancel()
            node.Tweens[key] = nil
        end
        if previous ~= nil and Theme.Animate and _duration and _duration > 0 then
            local transition = Services.Tween:Create(node.Object, TweenInfo.new(_duration, Enum.EasingStyle.Quad), { [key] = value })
            node.Tweens[key] = transition
            transition:Play()
        else
            node.Object[key] = value
        end
    end

    local function DrawClick(node: Node): ()
        local elapsed = os.clock() - node.Data.ActivatedAt
        if not Theme.Animate or elapsed >= Theme.Click then
            node.Data.ActivatedAt = nil
            return
        end

        local t = elapsed / Theme.Click
        local flash = Render.Node(node, "PressLight", "Frame", {
            Size = Full,
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 1 - Theme.Glow * 0.32 * (1 - t) ^ 2,
            ZIndex = 5,
            Interactable = false,
        })
        Render.Node(flash, "Corner", "UICorner", { CornerRadius = UDim.new(0, Theme.Radius) })
    end

    function Render.Node(parent: Node, name: string, class: string, props: Options): Node
        local path = parent.Path .. "/" .. name
        local node = Nodes[path]
        if node then
            if node.Frame == Execution.Frame then
                error(`Duplicate Vanta ID {path}`)
            end
            if node.Object.ClassName ~= class then
                error(`Changed class at {path}`)
            end
            node.Frame = Execution.Frame
        else
            local object = Instance.new(class) :: any
            object.Name = name
            if object:IsA("GuiObject") then
                object.BorderSizePixel = 0
                object.BackgroundTransparency = 1
                if object:IsA("TextButton") then
                    object.Text = ""
                    object.AutoButtonColor = false
                end
            end
            node = {
                Object = object,
                Path = path,
                Frame = Execution.Frame,
                Props = {},
                Events = {},
                Tweens = {},
                Data = {},
            }
            Nodes[path] = node
        end
        for key, value in props do
            Render.Set(node, key, value)
        end
        if not node.Data.Mounted then
            node.Object.Parent = parent.Object
            node.Data.Mounted = true
        end
        node.Data.Backdrop = parent.Props and parent.Props.BackgroundColor3 or parent.Data and parent.Data.Backdrop
        node.Data.Danger = Theme.Danger
        if node.Data.ActivatedAt then
            DrawClick(node)
        end
        return node
    end

    function Render.On(node: Node, event: string, callback: (...any) -> ()): ()
        if not node.Events[event] then
            local signal = if event == "Edited"
                then node.Object:GetPropertyChangedSignal("Text")
                else node.Object[event]
            signal:Connect(function(...: any): ()
                if node.Object.Parent and not node.Data.Disabled then
                    if event == "Activated" and node.Object:IsA("TextButton") and node.Object.Name ~= "Blocker" then
                        if node.Data.PressMotion then
                            node.Data.PressMotion.Complete = true
                        else
                            node.Data.ActivatedAt = os.clock()
                        end
                    end
                    node.Events[event](...)
                end
            end)
        end
        node.Events[event] = callback
    end

    function Render.Clean(): ()
        for path, node in Nodes do
            if node.Frame ~= Execution.Frame then
                if Execution.Drag and Execution.Drag.Node == node then
                    Execution.Drag = nil
                end
                if Execution.Binding == node then
                    Execution.Binding = nil
                end
                for _, tween in node.Tweens do
                    tween:Cancel()
                end
                if path:match("^/Popup%d+/") then
                    States[path] = nil
                end
                node.Object:Destroy()
                Nodes[path] = nil
            end
        end
    end

    function Render.Box(parent: Node, name: string, position: UDim2, size: UDim2, _class: string?): Node
        return Render.Node(parent, name, _class or "Frame", { Position = position, Size = size })
    end

    function Render.Paint(node: Node, color: Color3, radius: number, _border: Color3?, _duration: number?): ()
        Render.Set(node, "BackgroundColor3", color, _duration)
        if not node.Data.CustomTransparency then
            Render.Set(node, "BackgroundTransparency", Theme.Transparency)
        end
        if radius > 0 then
            Render.Node(node, "Corner", "UICorner", { CornerRadius = UDim.new(0, radius) })
        end
        if _border then
            local edge = Render.Node(
                node,
                "Edge",
                "UIStroke",
                { Thickness = Theme.BorderSize, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }
            )
            Render.Set(edge, "Color", _border, _duration)
        end
    end

    function Render.Gradient(node: Node, first: Color3, last: Color3, _angle: number?): Node
        if node.Data.First ~= first or node.Data.Last ~= last then
            node.Data.First, node.Data.Last = first, last
            node.Data.Gradient = ColorSequence.new(first, last)
        end
        return Render.Node(node, "Gradient", "UIGradient", { Color = node.Data.Gradient, Rotation = _angle or 90 })
    end

    local function Luminance(color: Color3): number
        return color.R ^ 2.2 * 0.213 + color.G ^ 2.2 * 0.715 + color.B ^ 2.2 * 0.072
    end

    function Render.Ink(parent: Node, color: Color3): Color3
        local data = parent.Data
        if not data then
            return color
        end

        local background = parent.Props.BackgroundColor3 or data.Backdrop or Theme.Window
        if data.Ink == color and data.InkBase == background then
            return data.Readable
        end

        local a, b = Luminance(color), Luminance(background)
        local contrast = (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05)
        data.Ink, data.InkBase = color, background
        local strength = if color == Theme.Secondary then 0.6 else 0.8
        data.Readable = if contrast >= 3 then color else color:Lerp(if b < 0.18 then White else Black, strength)
        return data.Readable
    end

    function Render.Text(parent: Node, name: string, text: string, pos: UDim2, size: UDim2, _style: Options?): Node
        local style: Options = _style or {}
        local font = style.Font or (if style.Bold then Theme.Bold else Theme.Font)
        local face = Utilities.FontFace(font)
        local label = Render.Node(parent, name, "TextLabel", {
            Position = if style.AutoPosition then nil else pos,
            Size = if style.Measure then nil else size,
            Text = text,
            TextColor3 = Render.Ink(parent, style.Color or Theme.Text),
            FontFace = face,
            TextSize = style.Size or Theme.TextSize,
            TextXAlignment = style.Align or Enum.TextXAlignment.Left,
            TextTruncate = style.Truncate or (if style.Wrap then Enum.TextTruncate.None else Enum.TextTruncate.AtEnd),
            RichText = style.Rich == true,
            TextWrapped = style.Wrap == true,
        })
        if style.Measure then
            -- TextBounds only includes lines that fit. Measure with spare height when the metrics change.
            local data = label.Data
            local width = size.X.Offset
            local textSize = style.Size or Theme.TextSize
            local changed = data.Width ~= width or data.Text ~= text or data.Face ~= face or data.Size ~= textSize
            if changed or not label.Object.TextFits then
                data.Width, data.Text, data.Face, data.Size = width, text, face, textSize
                Render.Set(label, "Size", Offset(width, 2048))
                local height = math.max(size.Y.Offset, math.ceil(label.Object.TextBounds.Y) + 2)
                Render.Set(label, "Size", Offset(width, height))
            end
        elseif label.Data.Width then
            label.Data.Width = nil
        end
        return label
    end

    function Render.Image(parent: Node, name: string, icon: any, pos: UDim2, size: UDim2, _color: Color3?): Node
        local asset, origin, extent = Vanta.IconAsset(icon)
        return Render.Node(parent, name, "ImageLabel", {
            Image = asset,
            ImageRectOffset = origin,
            ImageRectSize = extent,
            Position = pos,
            Size = size,
            ScaleType = Enum.ScaleType.Fit,
            ImageColor3 = if not _color or _color == Theme.Text then Render.Ink(parent, Theme.Text) else _color,
        })
    end

    function Render.Caption(node: Node, options: Options, left: number, right: number, _color: Color3?): ()
        local color = if options.Disabled then Theme.Secondary else _color or Theme.Text
        local size = Theme.IconSize
        if options.Icon then
            Render.Image(node, "Icon", options.Icon, Rect(0, left, 0.5, -size / 2), Offset(size, size), Render.Ink(node, color))
            left += size + 8
        end
        Render.Text(
            node,
            "Caption",
            options.Text or "",
            Offset(left, 0),
            Rect(1, -left - right, 1, 0),
            { Color = color, Bold = options.Bold, Align = options.Align, Size = options.Size }
        )
    end

    function Render.Track(node: Node, options: Options): ()
        node.Data.Disabled = options.Disabled
        Render.Set(node, "Interactable", not options.Disabled)
        Render.On(node, "MouseEnter", function(): ()
            node.Data.Hover = true
            node.Data.Since = os.clock()
        end)
        Render.On(node, "MouseLeave", function(): ()
            node.Data.Hover = false
            node.Data.Pressed = false
        end)
        if node.Data.Hover and options.Tooltip and os.clock() - node.Data.Since > 0.38 then
            Interface.Tooltip = { Node = node, Text = options.Tooltip }
        end
    end
end
--#endregion

--#region VisualTweens
do
    --[[Adapted from https://github.com/text21/VisualTweens
MIT License

Copyright (c) 2024 Akira

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
    ]]
    function VisualTweens.Transition(data: Options, goal: number, duration: number, initial: number): number
        local now = Execution.FrameTime
        if not Theme.Animate or duration <= 0 then
            data.Phase, data.Goal = goal, goal
            data.Time = now
            return goal
        end

        -- Reverse the same curve from the current phase, including on rapid repeated clicks.
        local phase = data.Phase or initial
        local step = if data.Goal == goal then (now - data.Time) / duration else 0
        phase = math.clamp(phase + (if goal == 1 then step else -step), 0, 1)
        data.Phase, data.Goal, data.Time = phase, goal, now
        return phase * phase * (3 - 2 * phase)
    end

    function VisualTweens.Sweep(gradient: Node, distance: Vector2, duration: number): ()
        local period = if Theme.Animate then duration else 0
        if gradient.Data.Period == period then
            return
        end

        gradient.Data.Period = period
        if gradient.Tweens.Sweep then
            gradient.Tweens.Sweep:Cancel()
            gradient.Tweens.Sweep = nil
        end
        if period <= 0 then
            gradient.Object.Offset = Vector2.zero
            return
        end

        gradient.Object.Offset = -distance
        local info = TweenInfo.new(period, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
        local tween = Services.Tween:Create(gradient.Object, info, { Offset = distance })
        gradient.Tweens.Sweep = tween
        tween:Play()
    end

    function VisualTweens.Press(node: Node): number
        local motion = node.Data.PressMotion
        if not motion then
            motion = { Phase = 0 }
            node.Data.PressMotion = motion
            Render.On(node, "MouseButton1Down", function(): ()
                node.Data.Pressed = true
            end)
            Render.On(node, "MouseButton1Up", function(): ()
                node.Data.Pressed = false
            end)
        end

        if node.Data.Disabled or not Theme.Animate then
            motion.Phase, motion.Complete = 0, false
            node.Data.Pressed = false
            motion.Time = Execution.FrameTime
            return 0
        end

        -- Even a tap between frames should finish the short compression before releasing.
        local down = node.Data.Pressed or motion.Complete
        local duration = if down then Theme.Press else Theme.Click
        local now = Execution.FrameTime
        local step = if duration > 0 then (now - (motion.Time or now)) / duration else 1
        motion.Time = now
        motion.Phase = math.clamp(motion.Phase + (if down then step else -step), 0, 1)
        if motion.Phase == 1 then
            motion.Complete = false
        end

        local phase = motion.Phase
        return phase * phase * (3 - 2 * phase)
    end

    function VisualTweens.Highlight(node: Node, active: boolean, radius: number): ()
        local glow = Render.Node(node, "Highlight", "Frame", {
            BackgroundColor3 = Theme.Accent,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 0,
        })
        Render.Node(glow, "Corner", "UICorner", { CornerRadius = UDim.new(0, radius) })
        local pressed = node.Data.Pressed
        local size = if pressed then -4 elseif node.Data.Hover then 2 else 0
        local duration = if pressed then Theme.Press else Theme.Hover
        Render.Set(glow, "Size", Rect(1, size, 1, size), duration)
        local alpha = if pressed then Theme.Glow * 0.26 elseif node.Data.Hover then Theme.Glow * 0.2 else 0
        Render.Set(glow, "BackgroundTransparency", 1 - alpha, duration)
        if active then
            local pulse = Render.Node(glow, "Pulse", "UIStroke", { Color = Theme.Accent, Thickness = 2 })
            local running = Theme.Animate and node.Data.Hover == true
            if pulse.Data.Running ~= running or pulse.Data.Strength ~= Theme.Glow then
                pulse.Data.Running = running
                pulse.Data.Strength = Theme.Glow
                if pulse.Tweens.Pulse then
                    pulse.Tweens.Pulse:Cancel()
                    pulse.Tweens.Pulse = nil
                end
                pulse.Object.Transparency = 1 - Theme.Glow * 0.2
                if running then
                    local info = TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true)
                    local tween = Services.Tween:Create(pulse.Object, info, { Transparency = 1 - Theme.Glow * 0.55 })
                    pulse.Tweens.Pulse = tween
                    tween:Play()
                end
            end
        end
    end

    local EdgeLight = ColorSequence.new({
        ColorSequenceKeypoint.new(0, White),
        ColorSequenceKeypoint.new(0.23, Color3.new(0.35, 0.35, 0.37)),
        ColorSequenceKeypoint.new(0.58, Color3.new(0.23, 0.23, 0.25)),
        ColorSequenceKeypoint.new(0.81, Color3.new(0.57, 0.57, 0.59)),
        ColorSequenceKeypoint.new(1, White),
    })
    local Glass = ColorSequence.new({
        ColorSequenceKeypoint.new(0, White),
        ColorSequenceKeypoint.new(0.28, Color3.new(0.60, 0.61, 0.63)),
        ColorSequenceKeypoint.new(0.72, Color3.new(0.44, 0.45, 0.47)),
        ColorSequenceKeypoint.new(1, Color3.new(0.82, 0.83, 0.86)),
    })

    function Render.Edge(node: Node, angle: number): ()
        local edge = Nodes[node.Path .. "/Edge"]
        Render.Node(edge, "Light", "UIGradient", { Color = EdgeLight, Rotation = angle })
    end

    function Render.Action(node: Node, options: Options, callback: Body, _selected: boolean?, _surface: Node?): ()
        Render.Track(node, options)
        Render.On(node, "Activated", function(): ()
            node.Data.Clicked = true
            callback()
        end)
        if _surface then
            _surface.Data.Pressed = node.Data.Pressed
            _surface.Data.Hover = node.Data.Hover
        else
            Render.On(node, "MouseButton1Down", function(): ()
                node.Data.Pressed = true
            end)
            Render.On(node, "MouseButton1Up", function(): ()
                node.Data.Pressed = false
            end)
        end

        local surface = _surface or node
        local base = options.Color or Theme.Input
        local color = if _selected then base:Lerp(Theme.Accent, if options.Side then 0.09 else 0.19) else base
        local amount = if node.Data.Pressed then 0.01 elseif node.Data.Hover then 0.025 else 0
        local duration = if node.Data.Pressed then Theme.Press elseif _selected then Theme.Tab else Theme.Hover
        local border = if _selected
            then Theme.Border:Lerp(Theme.Accent, if options.Side then 0.11 else 0.44)
            elseif options.Flat then nil
            else Theme.Border
        if options.Side then
            surface.Data.CustomTransparency = true
            local fade = if _selected then 0 elseif node.Data.Pressed then 0.12 elseif node.Data.Hover then 0.3 else 0.84
            Render.Set(surface, "BackgroundTransparency", Theme.Transparency + (1 - Theme.Transparency) * fade, duration)
        end
        Render.Paint(surface, color:Lerp(White, amount), Theme.Radius, border, duration)
        if _selected and not options.Side then
            Render.Node(surface, "Gradient", "UIGradient", { Color = Glass, Rotation = 90 })
        elseif options.Side then
            Render.Gradient(surface, White, if _selected then Color3.new(0.86, 0.86, 0.88) else White, 18)
        else
            Render.Gradient(surface, White, Color3.new(0.78, 0.78, 0.8), 90)
        end
        VisualTweens.Highlight(surface, _selected == true and not options.Side, Theme.Radius)
    end

    function Render.Drag(node: Node, start: (Vector2) -> (Vector2) -> ()): ()
        Render.On(node, "InputBegan", function(input: InputObject): ()
            local kind = input.UserInputType
            if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
                return
            end

            local point = Vector2.new(input.Position.X, input.Position.Y)
            local move = start(point)
            Execution.Drag = { Node = node, Input = input, Move = move }
            move(point)
        end)
    end
end
--#endregion

--#region Layout
do
    function Render.Layout(node: Node, options: Options): ()
        local gap = options.Gap or Theme.Gap
        local pad = options.Padding or 0
        local inset = UDim.new(0, pad)
        local vertical = UDim.new(0, options.PaddingY or pad)
        Render.Node(
            node,
            "Padding",
            "UIPadding",
            { PaddingLeft = inset, PaddingRight = inset, PaddingBottom = vertical, PaddingTop = vertical }
        )
        Render.Node(node, "Layout", "UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, gap),
            FillDirection = if options.Columns or options.Direction == "Horizontal"
                then Enum.FillDirection.Horizontal
                else Enum.FillDirection.Vertical,
            HorizontalAlignment = options.Horizontal or Enum.HorizontalAlignment.Left,
            VerticalAlignment = options.Vertical or Enum.VerticalAlignment.Top,
        })
        node.Data.Order = 0
        node.Data.Columns = options.Columns
        node.Data.ItemWidth = if options.Direction == "Horizontal" then options.ItemWidth or 160 else nil
        node.Data.Weights = options.Weights
        node.Data.Gap = gap
    end

    function Render.Scroll(node: Node, _horizontal: boolean?): ()
        Render.Set(node, "CanvasSize", Offset(0, 0))
        Render.Set(node, "ScrollBarThickness", 3)
        Render.Set(node, "ScrollBarImageColor3", Theme.Secondary)
        Render.Set(node, "AutomaticCanvasSize", if _horizontal then Enum.AutomaticSize.X else Enum.AutomaticSize.Y)
        Render.Set(node, "ScrollingDirection", if _horizontal then Enum.ScrollingDirection.X else Enum.ScrollingDirection.Y)
    end

    function Render.Scope(node: Node, body: Body): ()
        local previous = Interface.Parent
        Interface.Parent = node
        body()
        Interface.Parent = previous
    end

    function Render.Index(node: Node, options: Options): ()
        local window = Interface.Window
        if not window or options.Disabled or Interface.Floating or Interface.SkipIndex then
            return
        end

        if not options.Text and not options.Placeholder then
            return
        end

        table.insert(window.Results, {
            Text = options.Text or options.Placeholder,
            Node = node,
            Tab = Interface.Tab,
            Sub = Interface.Sub,
            Expand = Interface.Expand,
            Page = Interface.Page,
        })
    end

    function Render.Item(id: string, kind: string, options: Options, height: number, _class: string?): Node
        local parent: Node = Interface.Parent
        assert(parent and id ~= "" and not id:find("/", 1, true), "Expected a scope and a unique ID without /")
        local data = parent.Data
        data.Order += 1
        local count = data.Columns or 1
        local share = 1 / count
        if data.Weights then
            local total = 0
            for _, weight in data.Weights do
                total += weight
            end
            share = data.Weights[data.Order] / total
        end
        local width = options.Width or data.ItemWidth or UDim.new(share, -data.Gap * (count - 1) * share)
        if type(width) == "number" then
            width = UDim.new(0, width)
        end
        local size = options.Height or height
        local node = Render.Node(parent, kind .. ":" .. id, _class or "Frame", {
            Size = UDim2.new(width, if typeof(size) == "UDim" then size else UDim.new(0, size)),
            LayoutOrder = options.Order or data.Order,
            AutomaticSize = if size == 0 then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
            Interactable = not options.Disabled,
        })
        node.Data.Disabled = options.Disabled
        node.Data.Owner = Interface.Window
        node.Data.Kind = kind
        Render.Index(node, options)
        if options.Tooltip or _class == "TextButton" then
            Render.Track(node, options)
        end
        return node
    end

    function Vanta.Stack(id: string, options: Options, body: Body): ()
        local node = Render.Item(id, "Stack", options, 0)
        Render.Layout(node, options)
        Render.Scope(node, body)
    end

    function Vanta.Row(id: string, columns: number, body: Body, _options: Options?): ()
        local options = table.clone(_options or {})
        options.Columns = math.max(1, columns)
        Vanta.Stack(id, options, body)
    end

    function Vanta.Scroll(id: string, options: Options, body: Body): ()
        local node = Render.Item(id, "Scroll", options, 140, "ScrollingFrame")
        Render.Scroll(node, options.Direction == "Horizontal")
        Render.Layout(node, options)
        Render.Scope(node, body)
    end

    function Vanta.Label(id: string, options: Options): Result
        local auto = options.Wrap and not options.Height
        local node = Render.Item(id, "Label", options, if auto then 0 else 20)
        local size = if auto then Rect(1, 0, 0, options.Size or Theme.TextSize) else Full
        local label = Render.Text(node, "Text", options.Text or id, Offset(0, 0), size, options)
        Render.Set(label, "AutomaticSize", if auto then Enum.AutomaticSize.Y else Enum.AutomaticSize.None)
        return Utilities.Result(node)
    end

    function Vanta.Description(id: string, text: string, _options: Options?): ()
        local node = Render.Item(id, "Description", { Text = text }, 0)
        local color = if _options and _options.Danger then Theme.DangerAccent else Theme.Secondary
        local label = Render.Text(node, "Text", text, Offset(0, 0), Rect(1, 0, 0, 16), { Color = color, Size = 13, Wrap = true })
        Render.Set(label, "AutomaticSize", Enum.AutomaticSize.Y)
    end

    function Render.Panel(id: string, options: Options, body: Body, tree: boolean): ()
        local scrolling = options.Scroll
        local collapsible = tree or options.Collapsible ~= false
        local horizontal = scrolling == "Horizontal"
        local layout = options
        if scrolling and options.Height then
            layout = table.clone(options)
            layout.Height = nil
        end
        local node = Render.Item(id, if tree then "Tree" else "Section", layout, 0)
        if not tree then
            Render.Paint(node, Theme.Section, Theme.Radius + 4, Theme.Border:Lerp(White, 0.1))
            Render.Edge(node, 22)
            Render.Gradient(node, Color3.new(0.88, 0.88, 0.9), Color3.new(0.63, 0.63, 0.68), 65)
        end
        Render.Layout(node, { Gap = 0 })
        local expanded = options.State or Vanta.State(node.Path, options.Open ~= false)
        local header = Render.Box(node, "Header", Offset(0, 0), Rect(1, 0, 0, if tree then 28 else 38), "TextButton")
        Render.Caption(
            header,
            {
                Text = options.Text or id,
                Icon = options.Icon,
                Bold = true,
                Size = Theme.TextSize + 1,
                Disabled = options.Disabled,
            },
            if tree then 3 else 15,
            if collapsible then 26 else 6
        )
        if not tree then
            Render.Paint(header, Theme.Section:Lerp(White, 0.008), Theme.Radius + 4)
            Render.Gradient(header, White, Color3.new(0.82, 0.82, 0.84))
            Render.Paint(Render.Box(header, "Line", Rect(0, 0, 1, -1), Rect(1, 0, 0, 1)), Theme.Border, 0)
        end
        local open = not collapsible or expanded:Get()
        Render.Set(header, "Interactable", collapsible and not options.Disabled)
        local reveal = 1
        local container = node
        if collapsible then
            local goal = if open then 1 else 0
            reveal = VisualTweens.Transition(node.Data, goal, Theme.Collapse, goal)
            local arrow = Render.Image(header, "Arrow", "chevron-right", Rect(1, -23, 0.5, -7), Offset(14, 14))
            Render.Set(arrow, "Rotation", 90 * reveal)
            Render.On(header, "Activated", function(): ()
                expanded:Set(not expanded:Get())
            end)
            container = Render.Node(node, "Reveal", "Frame", {
                LayoutOrder = 1,
                ClipsDescendants = true,
                Interactable = open,
                Visible = open or reveal > 0,
            })
        end
        local bodyHeight = if scrolling then options.ScrollHeight or options.Height or 150 else 0
        local class = if scrolling then "ScrollingFrame" else "Frame"
        -- Preserve state paths when an existing section gains the default reveal wrapper.
        local scope = if tree or options.Collapsible then container else node
        local content = Render.Node(scope, if scrolling then "ScrollBody" else "Content", class, {
            Size = Rect(1, 0, 0, bodyHeight),
            AutomaticSize = if scrolling then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            Visible = true,
        })
        if content.Object.Parent ~= container.Object then
            content.Object.Parent = container.Object
        end
        if scrolling then
            Render.Scroll(content, horizontal)
        end
        Render.Layout(content, {
            Direction = if horizontal then "Horizontal" else "Vertical",
            ItemWidth = options.ItemWidth,
            Padding = options.Padding or (if tree then 6 else Theme.Padding),
            PaddingY = options.PaddingY,
            Gap = options.Gap,
        })
        local previous = Interface.Expand
        if collapsible then
            Interface.Expand = { State = expanded, Parent = previous }
        end
        Render.Scope(content, function(): ()
            if options.Description then
                Vanta.Description("@description", options.Description)
            end
            body()
        end)
        Interface.Expand = previous
        if collapsible then
            local height = content.Object.AbsoluteSize.Y
            Render.Set(container, "Size", Rect(1, 0, 0, math.round(height * reveal)))
        end
    end

    function Vanta.Section(id: string, options: Options, body: Body): ()
        Render.Panel(id, options, body, false)
    end

    function Vanta.Tree(id: string, options: Options, body: Body): ()
        Render.Panel(id, options, body, true)
    end

    function Vanta.Accordion(id: string, entries: { Options }, _options: Options?): ()
        Vanta.Stack(id, { Gap = 5, Danger = _options and _options.Danger }, function(): ()
            local active = Vanta.State(Interface.Parent.Path, "")
            for _, entry in entries do
                local key = entry.Id or entry.Text
                local options = table.clone(entry)
                options.Collapsible = true
                options.State = {
                    Get = function(): boolean
                        return active:Get() == key
                    end,
                    Set = function(_: any, open: boolean): ()
                        active:Set(if open then key else "")
                    end,
                }
                Vanta.Section(key, options, entry.Body)
            end
        end)
    end
end
--#endregion

--#region Display
do
    function Vanta.Separator(id: string, _options: Options?): ()
        local color = if _options and _options.Danger then Theme.DangerAccent else Theme.Secondary
        Render.Paint(Render.Item(id, "Line", {}, 1), color, 0)
    end

    function Vanta.Spacer(id: string, height: number): ()
        Render.Item(id, "Spacer", {}, height)
    end

    function Vanta.Image(id: string, options: Options): ()
        local node = Render.Item(id, "Image", options, Theme.IconSize)
        Render.Image(node, "Asset", options.Icon, Offset(0, 0), Full, options.Color)
    end

    function Vanta.Spinner(id: string, _options: Options?): ()
        local node = Render.Item(id, "Spinner", {}, 24)
        local color = if _options and _options.Danger then Theme.DangerAccent else Theme.Accent
        local image = Render.Image(node, "Wheel", "loader-2", Rect(0.5, -10, 0, 2), Offset(20, 20), color)
        Render.Set(image, "Rotation", if Theme.Animate then os.clock() * 240 % 360 else 0)
    end

    function Vanta.Status(id: string, options: Options): ()
        local node = Render.Item(id, "Status", options, 22)
        local color = options.Color or (if Theme.Danger then Theme.Accent else Theme.Success)
        Render.Paint(Render.Box(node, "Dot", Offset(1, 7), Offset(8, 8)), color, 5)
        Render.Caption(node, options, 17, 0)
    end

    function Vanta.Badge(id: string, options: Options): ()
        local node = Render.Item(id, "Badge", options, 24)
        local color = options.Color or Theme.Accent
        Render.Paint(node, Theme.Input:Lerp(color, 0.07), Theme.Radius, Theme.Border:Lerp(color, 0.22))
        Render.Caption(node, options, 9, 7, color)
    end

    function Vanta.Code(id: string, text: string, _options: Options?): ()
        Vanta.Stack(id, { Padding = 9, Danger = _options and _options.Danger }, function(): ()
            Render.Paint(Interface.Parent, Theme.Window, Theme.Radius, Theme.Border)
            local label = Vanta.Label("Source", { Text = text, Font = Enum.Font.Code, Wrap = true, Height = 0 })
            local object = label.Instance:FindFirstChild("Text") :: TextLabel
            if object.AutomaticSize ~= Enum.AutomaticSize.Y then
                object.AutomaticSize = Enum.AutomaticSize.Y
            end
        end)
    end

    function Vanta.Table(id: string, rows: { { string } }, _options: Options?): ()
        Vanta.Stack(id, { Gap = 3, Danger = _options and _options.Danger }, function(): ()
            for index, row in rows do
                Vanta.Row(tostring(index), #row, function(): ()
                    for column, value in row do
                        Vanta.Label(tostring(column), {
                            Text = value,
                            Bold = index == 1,
                            Color = if index == 1 then Theme.Text else Theme.Secondary,
                        })
                    end
                end)
                if index == 1 then
                    Vanta.Separator("Rule")
                end
            end
        end)
    end

    function Vanta.Button(id: string, options: Options): Result
        local node = Render.Item(id, "Button", options, Theme.Height, "TextButton")
        local style = table.clone(options)
        if options.Primary then
            style.Bold = true
        end
        local press = VisualTweens.Press(node)
        -- Animate only the backing plate so text never reflows during a press.
        local surface = Render.Box(node, "Surface", Offset(2 * press, 2 * press), Rect(1, -4 * press, 1, -2 * press))
        Render.Set(surface, "ZIndex", 0)
        Render.Action(node, style, function(): () end, options.Selected or options.Primary, surface)
        local color = options.TextColor or Theme.Text
        if options.Icon and not options.Text then
            local size = Theme.IconSize
            Render.Image(node, "Symbol", options.Icon, Rect(0.5, -size / 2, 0.5, -size / 2), Offset(size, size), color)
        else
            style.Align = Enum.TextXAlignment.Center
            local caption = Render.Text(
                node,
                "Centered",
                style.Text or "",
                if options.Icon then Rect(0.5, (Theme.IconSize + 8) / 2, 0, 0) else Offset(0, 0),
                Rect(1, if options.Icon then -Theme.IconSize - 16 else 0, 1, 0),
                { Bold = style.Bold, Align = style.Align, Color = if options.Disabled then Theme.Secondary else color }
            )
            Render.Set(caption, "AnchorPoint", if options.Icon then Vector2.new(0.5, 0) else Vector2.zero)
            if options.Icon then
                local size = Theme.IconSize
                local width = caption.Object.TextBounds.X

                Render.Image(node, "Icon", options.Icon, Rect(0.5, -(width + size + 8) / 2, 0.5, -size / 2), Offset(size, size), color)
            end
        end
        return Utilities.Result(node)
    end

    local WaveLayers = {
        { Width = 22, Strength = 0.12 },
        { Width = 11, Strength = 0.25 },
        { Width = 5, Strength = 0.46 },
        { Width = 1, Strength = 1 },
    }

    function Vanta.Banner(id: string, options: Options): ()
        local node = Render.Item(id, "Banner", options, if options.Body then 116 else 100)
        local base = options.Color or Theme.Input
        local background = base:Lerp(Black, 0.42)
        local light = Theme.Accent
        Render.Paint(node, base, Theme.Radius + 4, Theme.Border:Lerp(light, 0.22))
        Render.Gradient(node, Color3.new(0.52, 0.52, 0.52), Color3.new(0.64, 0.64, 0.64), 20)
        Render.Set(node, "ClipsDescendants", true)
        if options.BackgroundImage then
            local image = Render.Image(node, "Artwork", options.BackgroundImage, Offset(0, 0), Full, White)
            Render.Set(image, "ScaleType", Enum.ScaleType.Crop)
            Render.Set(image, "ImageTransparency", options.ImageTransparency or 0.35)
            Render.Node(image, "Corner", "UICorner", { CornerRadius = UDim.new(0, Theme.Radius + 4) })
        end
        if options.Effects ~= false then
            local points = Path2DControlPoint.new
            local waves = Render.Box(node, "Waves", Offset(0, 0), Full, "CanvasGroup")
            Render.Set(waves, "GroupTransparency", 0.06)
            Render.Node(waves, "Light", "UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.43, 0),
                    NumberSequenceKeypoint.new(0.69, 0.72),
                    NumberSequenceKeypoint.new(0.81, 0.1),
                    NumberSequenceKeypoint.new(1, 0.45),
                }),
            })
            local animated = options.Animated ~= false and Theme.Animate and Theme.Sweep > 0
            local visible = not Interface.Page or Interface.Page.Object.Visible
            local phase = if animated then (Execution.FrameTime - Execution.Started) * math.pi / Theme.Sweep else 0
            local curve
            if waves.Data.Phase == nil or (visible and waves.Data.Phase ~= phase) then
                waves.Data.Phase = phase
                local crest = 0.70 + math.sin(phase) * 0.075
                local lift = 0.54 + math.sin(phase * 2) * 0.09
                curve = {
                    points(Rect(0.23, 0, 1.03, 0), Offset(0, 0), Rect(0.23, 0, 0, 0)),
                    points(Rect(crest, 0, lift, 0), Rect(-0.11, 0, 0, 0), Rect(0.1, 0, 0, 0)),
                    points(Rect(1.02, 0, 1.12, 0), Rect(-0.14, 0, -0.05, 0), Offset(0, 0)),
                }
            end
            -- Path2D has no opacity property. Composite the halo over the actual artwork.
            for index, layer in WaveLayers do
                local host = waves
                if layer.Width > 1 then
                    host = Render.Box(waves, "Bloom" .. index, Offset(0, 0), Full, "CanvasGroup")
                    Render.Set(host, "GroupTransparency", 1 - math.clamp(Theme.Glow * layer.Strength, 0, 1))
                end
                local wave = Render.Node(host, "Wave" .. index, "Path2D", {
                    Thickness = layer.Width,
                    Visible = true,
                    Color3 = light,
                    ZIndex = if layer.Width == 1 then 2 else 1,
                })
                if curve then
                    wave.Object:SetControlPoints(curve)
                end
            end
            local shine = Render.Box(node, "Shine", Rect(0, 0, 0.58, 0), Rect(1, 0, 0.42, 0))
            Render.Paint(shine, light, 0)
            local gradient = Render.Node(shine, "Fade", "UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.8, 0.96),
                    NumberSequenceKeypoint.new(1, 0.72),
                }),
            })
            if gradient.Data.Animated ~= animated then
                gradient.Data.Animated = animated
                if gradient.Tweens.Light then
                    gradient.Tweens.Light:Cancel()
                    gradient.Tweens.Light = nil
                end
                gradient.Object.Offset = Vector2.zero
                if animated then
                    local tween = Services.Tween:Create(
                        gradient.Object,
                        TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
                        { Offset = Vector2.new(0, 0.18) }
                    )
                    gradient.Tweens.Light = tween
                    tween:Play()
                end
            end
        end
        if options.Emblem then
            local tile = Render.Box(node, "Emblem", Rect(1, -142, 0, 16), Offset(78, 78))
            Render.Set(tile, "Rotation", 19)
            Render.Set(tile, "ZIndex", 3)
            Render.Paint(tile, Theme.Accent, 8, light)
            Render.Node(tile, "Halo", "UIStroke", { Thickness = 5, Color = light, Transparency = 0.92 })
            Render.Node(tile, "Metal", "UIGradient", {
                Rotation = 47,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, White),
                    ColorSequenceKeypoint.new(0.34, Color3.fromHex("979797")),
                    ColorSequenceKeypoint.new(0.72, Color3.fromHex("393939")),
                    ColorSequenceKeypoint.new(1, Color3.fromHex("909090")),
                }),
            })
            local cutout = Render.Box(tile, "Center", Offset(27, 27), Offset(24, 24))
            Render.Paint(cutout, background:Lerp(Black, 0.35), 1, light)
        elseif options.Icon then
            local logo = Render.Image(node, "Art", options.Icon, Rect(1, -100, 0.5, -34), Offset(68, 68))
            Render.Set(logo, "Rotation", 18)
            Render.Set(logo, "ZIndex", 3)
        end
        Render.Text(node, "Title", options.Text or id, Offset(19, 13), Rect(1, -108, 0, 30), {
            Size = 29,
            Rich = true,
            Color = Theme.Text,
        })
        Render.Text(
            node,
            "Subtitle",
            options.Description or "",
            Offset(20, 49),
            Rect(1, -109, 0, 22),
            { Size = 17, Color = Theme.Secondary:Lerp(Theme.Text, 0.37) }
        )
        if options.Body then
            local actions = Render.Box(node, "Actions", Offset(20, 73), Rect(1, -140, 0, 32))
            Render.Layout(actions, { Columns = options.Columns or 2 })
            Render.Scope(actions, options.Body)
        end
    end
end
--#endregion

--#region Configuration
do
    function Utilities.Round(value: number, options: Options): number
        local start = options.Min or 0
        local step = options.Step or 1
        assert(step > 0, "Step must be positive")
        return math.clamp(
            start + math.round((value - start) / step) * step,
            options.Min or -math.huge,
            options.Max or math.huge
        )
    end

    local Keys: { [string]: Enum.KeyCode } = {}
    for _, key in Enum.KeyCode:GetEnumItems() do
        Keys[key.Name] = key
    end
    type Binding = { State: any, Options: Options, Kind: string }
    local Bindings: { [string]: Binding } = {}
    local Pending: Options = {}
    Config.Names = {} :: { string }
    Config.Autoload = ""

    local function Decode(binding: Binding, raw: any): any
        local current = binding.State:Get()
        local options = binding.Options
        local kind = typeof(current)
        if kind == "Color3" then
            assert(type(raw) == "string" and raw:match("^%x%x%x%x%x%x$"), "Invalid color")
            return Color3.fromHex(raw)
        elseif kind == "EnumItem" then
            assert(type(raw) == "string", "Invalid key")
            return assert(Keys[raw], "Invalid key")
        end

        assert(typeof(raw) == kind, "Unexpected value type")
        if kind == "number" then
            assert(math.abs(raw) < math.huge, "Invalid number")
            if binding.Kind == "Alpha" then
                return math.clamp(raw, 0, 1)
            elseif binding.Kind == "Slider" or options.Numeric then
                return Utilities.Round(raw, options)
            end
        elseif binding.Kind == "Range" then
            assert(#raw == 2 and type(raw[1]) == "number" and type(raw[2]) == "number", "Invalid range")
            assert(raw[1] <= raw[2], "Invalid range order")
            return { Utilities.Round(raw[1], options), Utilities.Round(raw[2], options) }
        elseif options.Items then
            if options.Multi then
                local result = {}
                for _, item in raw do
                    assert(table.find(options.Items, item), "Unknown option")
                    table.insert(result, item)
                end
                return result
            end
            assert(raw == "" or table.find(options.Items, raw), "Unknown option")
        end
        return raw
    end

    function Utilities.Bind(key: string, state: any, options: Options, kind: string): ()
        local binding = Bindings[key]
        if not binding or binding.State ~= state then
            binding = { State = state, Options = options, Kind = kind }
            Bindings[key] = assert(binding)
        else
            binding.Options = options
        end

        if Pending[key] ~= nil then
            local ok, value = pcall(Decode, binding, Pending[key])
            Pending[key] = nil
            if ok then
                state:Set(value)
            else
                warn(`Vanta skipped {key}: {value}`)
            end
        end
    end

    function Config.Export(): string
        local values = table.clone(Pending)
        for key, binding in Bindings do
            local value = binding.State:Get()
            if typeof(value) == "Color3" then
                value = value:ToHex()
            elseif typeof(value) == "EnumItem" then
                value = value.Name
            end
            values[key] = value
        end
        return Services.Http:JSONEncode({ Version = 1, Values = values })
    end

    function Config.Import(json: string): (boolean, string?)
        local ok, err = Utilities.Try(function(): ()
            assert(#json <= 1048576, "Profile exceeds 1 MB")
            local data = Services.Http:JSONDecode(json)
            assert(data.Version == 1 and type(data.Values) == "table", "Invalid Vanta profile")
            local changes = {}
            local pending = {}
            for key, raw in data.Values do
                assert(type(key) == "string", "Invalid flag")
                local binding = Bindings[key]
                if binding then
                    changes[binding.State] = Decode(binding, raw)
                else
                    pending[key] = raw
                end
            end

            Pending = pending
            for state, value in changes do
                state:Set(value)
            end
        end)
        return ok, if ok then nil else tostring(err)
    end

    function Config.Refresh(): (boolean, string?)
        local ok, err = Utilities.Try(function(): ()
            local folder = Files.Root .. Files.Profiles
            local paths = {}
            if Files.Persistent then
                Files.Ensure(folder)
                paths = Files.Api.listfiles(folder)
            else
                for path in Files.Memory do
                    if path:sub(1, #folder + 1) == folder .. "/" then
                        table.insert(paths, path)
                    end
                end
            end
            local names = {}
            for _, path in paths do
                local name = path:gsub("\\", "/"):match("([^/]+)%.json$")
                if name and Files.Valid(name) then
                    table.insert(names, name)
                end
            end
            table.sort(names)
            Config.Names = names
            local auto = Files.Read("autoload.txt") or ""
            Config.Autoload = if table.find(names, auto) then auto else ""
        end)
        return ok, if ok then nil else tostring(err)
    end

    local function Update(name: string, action: string): (boolean, string?)
        if not Files.Valid(name) then
            return false, "Use a name with 1–64 letters, digits, spaces, underscores or hyphens"
        end

        local ok, err = Utilities.Try(function(): ()
            local file = name .. ".json"
            local existing = Files.Read(file)
            if action == "Create" then
                assert(not existing, "Profile already exists")
            else
                assert(existing, "Profile not found")
            end

            if action == "Load" then
                local loaded, reason = Config.Import(assert(existing))
                assert(loaded, reason or "Invalid profile")
            elseif action == "Delete" then
                Files.Write(file, nil)
                if Config.Autoload == name then
                    Files.Write("autoload.txt", nil)
                end
            elseif action == "Autoload" then
                Files.Write("autoload.txt", name)
            else
                Files.Write(file, Config.Export())
            end
        end)
        if not ok then
            return false, tostring(err)
        end
        return Config.Refresh()
    end

    function Config.Save(name: string, _overwrite: boolean?): (boolean, string?)
        return Update(name, if _overwrite then "Overwrite" else "Create")
    end

    function Config.Load(name: string): (boolean, string?)
        return Update(name, "Load")
    end

    function Config.Delete(name: string): (boolean, string?)
        return Update(name, "Delete")
    end

    function Config.SetAutoload(_name: string?): (boolean, string?)
        if _name then
            return Update(_name, "Autoload")
        end

        local ok, err = Utilities.Try(function(): ()
            Files.Write("autoload.txt", nil)
        end)
        if not ok then
            return false, tostring(err)
        end
        Config.Autoload = ""
        return true, nil
    end

    function Utilities.ClearConfig(): ()
        table.clear(Bindings)
        table.clear(Pending)
        Config.Names = {}
        Config.Autoload = ""
    end

    function Utilities.StartConfig(options: Options): ()
        Utilities.ClearConfig()
        local gameName = options.GameName or tostring(game.GameId)
        assert(Files.Valid(gameName), "Invalid GameName")
        Files.Root = "Z-Ware/" .. gameName
        local api = Files.Api
        Files.Persistent = not options.MemoryOnly
        for _, name in { "isfile", "readfile", "writefile", "delfile", "listfiles", "makefolder", "isfolder" } do
            if type(api[name]) ~= "function" then
                Files.Persistent = false
                break
            end
        end
        Config.Persistent = Files.Persistent
        if options.Autoload then
            local ok, message = Config.Refresh()
            if ok and Config.Autoload ~= "" then
                ok, message = Config.Load(Config.Autoload)
            end
            if not ok then
                warn(`Vanta autoload: {message}`)
            end
        end
    end
end
--#endregion

--#region Controls
do
    function Utilities.State(node: Node, options: Options, fallback: any): any
        local state = options.State or Vanta.State(node.Path, if options.Default == nil then fallback else options.Default)
        if options.Save ~= false and not Interface.Floating and node.Data.Kind ~= "Progress" then
            local key = options.Flag or StateIds[state] or node.Path
            Utilities.Bind(key, state, options, node.Data.Kind)
            if options.Alpha then
                Utilities.Bind(key .. ":Alpha", options.Alpha, options, "Alpha")
            end
        end
        return state
    end

    local function ControlAccent(color: Color3): Color3
        -- Lift value without diluting saturated hues.
        local peak = math.max(color.R, color.G, color.B)
        if peak >= 0.58 then
            return color
        end
        local hue, saturation = color:ToHSV()
        return Color3.fromHSV(hue, saturation, 0.58)
    end

    function Render.Switch(id: string, options: Options, kind: string): Result
        local node = Render.Item(id, kind, options, 25, "TextButton")
        local state = Utilities.State(node, options, false)
        local radio = kind == "Radio"
        local toggle = kind == "Toggle"
        local value = state:Get()
        local selected = if radio then value == options.Value else value == true
        Render.Track(node, options)
        Render.On(node, "Activated", function(): ()
            node.Data.Clicked = true
            Utilities.Change(node, state, if radio then options.Value else not state:Get())
        end)
        Render.Caption(node, options, if toggle then 0 else 28, if toggle then 42 else 0)
        local base = if node.Data.Hover then Theme.Border else Theme.Input
        local box = Render.Box(
            node,
            "Box",
            if toggle then Rect(1, -35, 0.5, -9) else Rect(0, 1, 0.5, -9),
            Offset(if toggle then 35 else 18, 18)
        )
        local accent = ControlAccent(Theme.Accent)
        Render.Gradient(box, White, Color3.new(0.76, 0.76, 0.76))
        if toggle then
            local press = VisualTweens.Press(node)
            local goal = if selected then 1 else 0
            local travel = VisualTweens.Transition(box.Data, goal, Theme.Toggle, goal)
            local stretch = 3 * press + 8 * travel * (1 - travel)
            local hover = VisualTweens.Transition(node.Data, if node.Data.Hover then 1 else 0, Theme.Hover, 0)
            local _, saturation = accent:ToHSV()
            local tint = 0.39 + saturation * 0.36 + 0.04 * hover
            local track = Theme.Input:Lerp(Theme.Border, hover):Lerp(accent, travel * tint)
            Render.Paint(box, track, 10, Theme.Border:Lerp(accent, travel * (0.42 + saturation * 0.55)))

            local knob = Render.Node(box, "Knob", "Frame", {
                Position = Offset(2 + (17 - stretch) * travel, 2),
                Size = Offset(14 + stretch, 14),
            })
            local onColor = White:Lerp(Black, 0.07)
            Render.Paint(knob, Theme.Secondary:Lerp(onColor, travel), 8)
            Render.Node(knob, "Shadow", "UIStroke", { Color = Black, Transparency = 0.72 })
            return Utilities.Result(node, value)
        end

        local fill = if radio then Theme.Input:Lerp(accent, 0.11) else Theme.Accent
        local edge = Theme.Secondary:Lerp(Theme.Window, 0.35)
        if selected then
            edge = if radio then accent:Lerp(Theme.Border, 0.24) else Theme.Accent
        end
        Render.Paint(box, if selected then fill else base, if radio then 10 else 4, edge, Theme.Toggle)
        if radio then
            local dot = Render.Node(box, "Knob", "Frame", {
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            })
            Render.Set(dot, "Size", if selected then Offset(10, 10) else Offset(0, 0), Theme.Toggle)
            Render.Paint(dot, accent, 6, nil, Theme.Toggle)
        elseif selected and options.Checkmark then
            Render.Image(box, "Tick", "check", Offset(2, 2), Offset(14, 14), Theme.Window)
        end
        return Utilities.Result(node, value)
    end

    function Vanta.Toggle(id: string, options: Options): Result
        return Render.Switch(id, options, "Toggle")
    end

    function Vanta.Checkbox(id: string, options: Options): Result
        return Render.Switch(id, options, "Checkbox")
    end

    function Vanta.Radio(id: string, options: Options): Result
        return Render.Switch(id, options, "Radio")
    end

    function Vanta.Keybind(id: string, options: Options): Result
        local node = Render.Item(id, "Keybind", options, 28, "TextButton")
        local state = Utilities.State(node, options, Key.F)
        if options.Toggle and not options.Disabled then
            Execution.Shortcuts[node] = options.Toggle
        end
        Render.Caption(node, options, 0, math.max(40, #state:Get().Name * 8 + 22))
        local keyWidth = math.max(34, #state:Get().Name * 8 + 16)
        local key = Render.Box(node, "Key", Rect(1, -keyWidth, 0, 1), Offset(keyWidth, 26))
        Render.Paint(key, Theme.Input, Theme.Radius, Theme.Border)
        Render.Text(
            key,
            "KeyName",
            if Execution.Binding == node then "..." else state:Get().Name,
            Offset(0, 0),
            Full,
            { Align = Enum.TextXAlignment.Center }
        )
        node.Data.State = state
        Render.On(node, "Activated", function(): ()
            Execution.Binding = node
        end)
        return Utilities.Result(node, state:Get())
    end



    function Render.Bar(id: string, options: Options, kind: string): Result
        local progress = kind == "Progress"
        local range = kind == "Range"
        local node = Render.Item(id, kind, options, if progress then 25 else 43, "TextButton")
        local low, high = options.Min or 0, options.Max or 100
        assert(high > low, "Invalid slider bounds")
        local state = Utilities.State(node, options, if range then { low, high } else low)
        local value = if progress then options.Value else state:Get()

        local function fraction(number: number): number
            return math.clamp((number - low) / (high - low), 0, 1)
        end

        local a = if range then fraction(value[1]) else 0
        local b = fraction(if range then value[2] else value)
        local label = if range then string.format("%.4g – %.4g", value[1], value[2]) else string.format("%.4g", value)
        if not progress then
            Render.Text(node, "Label", options.Text or id, Offset(0, 0), Rect(1, -68, 0, 21))
        end
        local display = label .. (options.Suffix or "")
        local valueWidth = math.max(40, #display * 7 + 12)
        local badge = Render.Box(node, "Value", Rect(1, -valueWidth, 0, 0), Offset(valueWidth, 22))
        if not progress then
            Render.Paint(badge, Theme.Input, 5)
        end
        Render.Text(badge, "Number", display, Offset(0, 0), Full, { Align = Enum.TextXAlignment.Center, Color = Theme.Text, Size = 13 })
        local track = Render.Box(
            node,
            "Track",
            Offset(4, if progress then 9 else 31),
            Rect(1, if progress then -valueWidth - 10 else -8, 0, 6)
        )
        Render.Paint(track, Theme.Border, 4)
        local fill = Render.Box(track, "Fill", Rect(a, 0, 0, 0), Rect(b - a, 0, 1, 0))
        local color = options.Color or Theme.Accent
        local accent = if progress then color else ControlAccent(color)
        Render.Paint(fill, accent, 4)
        if not progress then
            Render.Gradient(fill, Color3.new(0.74, 0.74, 0.74), White, 0)
            local handles: { number } = if range then { a, b } else { b }
            for index, t in handles do
                local handle = Render.Node(track, "Handle" .. index, "Frame", {
                    Position = Rect(t, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ZIndex = 2,
                })
                local active = node.Data.Hover or (Execution.Drag and Execution.Drag.Node == node)
                Render.Set(handle, "Size", if active then Offset(16, 16) else Offset(14, 14), Theme.Hover)
                Render.Paint(handle, White, 8, Theme.Window)
                Render.Gradient(handle, White, Color3.new(0.85, 0.85, 0.88))
                local halo = Render.Node(handle, "Halo", "UIStroke", { Color = accent, Thickness = 4 })
                Render.Set(halo, "Transparency", if active then 1 - Theme.Glow else 1, Theme.Hover)
            end
            Render.Drag(node, function(origin: Vector2): (Vector2) -> ()
                local function ratio(cursor: Vector2): number
                    return (cursor.X - track.Object.AbsolutePosition.X) / math.max(1, track.Object.AbsoluteSize.X)
                end

                local left = range and ratio(origin) < (a + b) / 2
                return function(cursor: Vector2): ()
                    local nextValue = math.clamp(Utilities.Round(low + ratio(cursor) * (high - low), options), low, high)
                    if range then
                        local current = state:Get()
                        local x = if left then math.min(nextValue, current[2]) else current[1]
                        local y = if left then current[2] else math.max(nextValue, current[1])
                        if current[1] ~= x or current[2] ~= y then
                            Utilities.Change(node, state, { x, y })
                        end
                    else
                        Utilities.Change(node, state, nextValue)
                    end
                end
            end)
        end
        return Utilities.Result(node, value)
    end

    function Vanta.Slider(id: string, options: Options): Result
        return Render.Bar(id, options, "Slider")
    end

    function Vanta.RangeSlider(id: string, options: Options): Result
        return Render.Bar(id, options, "Range")
    end

    function Vanta.Progress(id: string, options: Options): Result
        return Render.Bar(id, options, "Progress")
    end

    function Render.Field(node: Node, text: string, options: Options, commit: (string) -> ()): Node
        local left = options.Inset or (if options.Icon then 32 else 9)
        local field = Render.Node(node, "Field", "TextBox", {
            Position = Offset(left, 2),
            Size = Rect(1, -left - (if options.Numeric then 26 else 8), 1, -4),
            TextColor3 = Render.Ink(node, Theme.Text),
            PlaceholderText = options.Placeholder or "",
            PlaceholderColor3 = Render.Ink(node, Theme.Secondary),
            TextSize = Theme.TextSize,
            FontFace = Utilities.FontFace(Theme.Font),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = if options.Multiline then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center,
            ClearTextOnFocus = false,
            MultiLine = options.Multiline == true,
            TextWrapped = options.Multiline == true,
            TextEditable = not options.Disabled,
            ClipsDescendants = true,
        })
        local object = field.Object
        Render.Paint(node, Theme.Input, Theme.Radius, if object:IsFocused() then Theme.Accent else Theme.Border, Theme.Hover)
        if not object:IsFocused() and object.Text ~= text then
            object.Text = text
        end
        if options.Icon then
            Render.Image(node, "Icon", options.Icon, Offset(8, 7), Offset(16, 16), Theme.Secondary)
        end
        Render.On(field, "Edited", function(): ()
            if options.Live and object:IsFocused() then
                commit(object.Text)
            end
        end)
        Render.On(field, "FocusLost", function(): ()
            if not options.Live then
                commit(object.Text)
            end
        end)
        return field
    end

    function Vanta.Input(id: string, options: Options): Result
        local node = Render.Item(id, "Input", options, if options.Multiline then 76 else Theme.Height)
        local state = Utilities.State(node, options, if options.Numeric then 0 else "")
        local style = table.clone(options)
        if options.Numeric then
            style.Numeric = true
            for index, step in { -1, 1 } do
                local arrow = Render.Box(
                    node,
                    "Step" .. index,
                    Rect(1, -23, 0.5, if index == 1 then 0 else -14),
                    Offset(21, 14),
                    "TextButton"
                )
                Render.Image(arrow, "Arrow", if index == 1 then "chevron-down" else "chevron-up", Offset(4, 0), Offset(13, 13))
                Render.On(arrow, "Activated", function(): ()
                    Utilities.Change(node, state, Utilities.Round(state:Get() + step * (options.Step or 1), options))
                end)
            end
        end
        style.Live = not options.Numeric and options.Live ~= false
        Render.Field(node, tostring(state:Get()), style, function(text: string): ()
            if options.Numeric then
                local number = tonumber(text)
                if number and math.abs(number) < math.huge then
                    Utilities.Change(node, state, Utilities.Round(number, options))
                end
            else
                Utilities.Change(node, state, text)
            end
        end)
        return Utilities.Result(node, state:Get())
    end

    function Vanta.Search(id: string, options: Options): Result
        local style = table.clone(options)
        style.Save = options.Save == true
        style.Icon = "search"
        return Vanta.Input(id, style)
    end
end
--#endregion

--#region Overlays
do
    function Vanta.ClosePopup(): ()
        Execution.Popup = nil
    end

    function Popup.Open(_anchor: Node?, options: Options): ()
        local owner = if _anchor then _anchor.Data.Owner else Interface.Window
        Execution.Serial += 1
        Execution.Popup = {
            Anchor = _anchor,
            Options = options,
            Danger = options.Danger or Theme.Danger or (_anchor and _anchor.Data.Danger),
            Serial = Execution.Serial,
            Started = os.clock(),
            Fields = {},
            Owner = if _anchor then _anchor.Data.Owner else nil,
            Font = if owner then owner.Font else Theme.Font,
            Bold = if owner then owner.Bold else Theme.Bold,
        }
        Execution.Binding = nil
        Execution.Drag = nil
    end

    function Vanta.Dialog(options: Options): ()
        local settings = table.clone(options)
        settings.Modal = true
        Popup.Open(nil, settings)
    end

    function Vanta.Popup(anchor: GuiObject, options: Options): ()
        for _, node in Nodes do
            if node.Object == anchor then
                Popup.Open(node, options)
                return
            end
        end
        error("Expected a Vanta widget")
    end

    function Utilities.Progress(start: number, duration: number): number
        if not Theme.Animate or duration <= 0 then
            return 1
        end

        return 1 - (1 - math.clamp((os.clock() - start) / duration, 0, 1)) ^ 3
    end

    function Utilities.Clamp(point: Vector2, size: Vector2): Vector2
        return point:Max(Vector2.zero):Min((Interface.Root.Object.AbsoluteSize - size):Max(Vector2.zero))
    end

    function Popup.Position(anchor: Node, size: Vector2): Vector2
        local object = anchor.Object
        local point = object.AbsolutePosition - Interface.Root.Object.AbsolutePosition
        local y = point.Y + object.AbsoluteSize.Y + 6
        if y + size.Y > Interface.Root.Object.AbsoluteSize.Y then
            y = point.Y - size.Y - 6
        end
        return Utilities.Clamp(Vector2.new(point.X, y), size)
    end

    function Popup.Draw(): ()
        local popup = Execution.Popup
        local root = Interface.Root
        if not popup then
            local tip = Interface.Tooltip
            if tip then
                local size = Vector2.new(math.clamp(#tip.Text * 7 + 22, 70, 330), 32)
                local point = Popup.Position(tip.Node, size)
                local box = Render.Box(root, "Tooltip", Offset(point.X, point.Y), Offset(size.X, size.Y))
                Render.Set(box, "ZIndex", 100002)
                Render.Paint(box, Theme.Input, Theme.Radius, Theme.Border)
                Render.Text(box, "Text", tip.Text, Offset(9, 0), Rect(1, -18, 1, 0))
            end
            return
        end

        local anchor = popup.Anchor
        if anchor and (anchor.Frame ~= Execution.Frame or anchor.Data.Disabled) then
            Vanta.ClosePopup()
            return
        end

        local options = popup.Options
        local modal = options.Modal
        local progress = Utilities.Progress(popup.Started, Theme.Popup)
        local blocker = Render.Box(root, "Blocker", Offset(0, 0), Full, "TextButton")
        Render.Set(blocker, "ZIndex", 100000)
        Render.Set(blocker, "BackgroundColor3", Black)
        Render.Set(blocker, "BackgroundTransparency", if modal and options.Dim ~= false then 1 - progress * 0.52 else 1)
        Render.On(blocker, "Activated", function(): ()
            if not modal then
                Vanta.ClosePopup()
            end
        end)
        local viewport = root.Object.AbsoluteSize
        local width = math.min(options.Width or 300, viewport.X)
        local panel = Render.Node(root, "Popup" .. popup.Serial, "ScrollingFrame", {})
        Render.Set(panel, "Active", true)
        Render.Set(panel, "ZIndex", 100001)
        Render.Paint(panel, Theme.Section, Theme.Radius + 3, Theme.Border:Lerp(White, 0.15))
        Render.Scroll(panel)
        Render.Layout(panel, { Padding = 12, Gap = 8 })
        Interface.Floating = true
        Render.Scope(panel, function(): ()
            if options.Title then
                Vanta.Label("@title", { Text = options.Title, Bold = true, Size = 16 })
            end
            if options.Description then
                Vanta.Description("@description", options.Description)
            end
            for index, field in options.Fields or {} do
                local state = popup.Fields[index]
                if not state then
                    state = Vanta.State(panel.Path .. ":" .. index, field.Default or "")
                    Vanta.Forget(panel.Path .. ":" .. index)
                    popup.Fields[index] = state
                end
                local input = Vanta.Input("@field" .. index, { Placeholder = field.Text, State = state })
                if index == 1 then
                    popup.Focus = input.Instance:FindFirstChild("Field")
                end
            end
            if options.Body then
                options.Body(popup)
            end
            if modal or options.Buttons then
                local buttons = options.Buttons or { "OK" }
                Vanta.Row("@actions", #buttons, function(): ()
                    for index, title in buttons do
                        if Vanta.Button(tostring(index), { Text = title, Primary = index == #buttons }).Clicked then
                            local values = {}
                            for i, state in popup.Fields do
                                values[i] = state:Get()
                            end
                            Vanta.ClosePopup()
                            if options.Submit then
                                options.Submit(title, values)
                            end
                        end
                    end
                end)
            end
        end)
        Interface.Floating = false
        local layout = panel.Object:FindFirstChildOfClass("UIListLayout")
        local height = math.min(layout.AbsoluteContentSize.Y + 24, viewport.Y)
        local size = Vector2.new(width, height)
        local pos = if anchor then Popup.Position(anchor, size) else (viewport - size) / 2
        Render.Set(panel, "Size", Offset(width, height))
        Render.Set(panel, "Position", Offset(pos.X, pos.Y + (1 - progress) * 5))
        if popup.Focus and not popup.Focused then
            popup.Focused = true
            popup.Focus:CaptureFocus()
        end
    end
end
--#endregion

--#region Navigation
do
    function Utilities.Navigate(window: Options, result: Options): ()
        window.Active = result.Tab or window.Active
        if result.Tab and result.Sub then
            window.Subs[result.Tab] = result.Sub
        end
        local link = result.Expand
        while link do
            link.State:Set(true)
            link = link.Parent
        end
        window.Target = result
        window.Jump = Execution.Frame + 2
        Vanta.ClosePopup()
    end

    function Utilities.Search(window: Options): ()
        Popup.Open(window.Search, {
            Width = 310,
            Body = function(popup: Options): ()
                popup.Query = popup.Query or Vanta.State(Interface.Parent.Path .. "/Input:Query", "")
                local input = Vanta.Search("Query", { State = popup.Query, Placeholder = "Search Components" })
                popup.Focus = input.Instance:FindFirstChild("Field")
                if input.Changed then
                    popup.Index = 1
                end
                local query = string.lower(popup.Query:Get())
                local matches = {}
                for _, result in window.Results do
                    if string.find(string.lower(result.Text), query, 1, true) then
                        table.insert(matches, result)
                    end
                end
                popup.Matches = matches
                popup.Index = math.clamp(popup.Index or 1, 1, math.max(1, #matches))
                popup.Window = window
                local first = math.max(1, popup.Index - 6)
                if #matches == 0 then
                    Vanta.Description("None", "No matches")
                end
                for index = first, math.min(first + 6, #matches) do
                    local result = matches[index]
                    if Vanta.Button("Hit" .. index, { Text = result.Text, Selected = popup.Index == index }).Clicked then
                        Utilities.Navigate(window, result)
                    end
                end
            end,
        })
    end

    function Render.Page(parent: Node, name: string, visible: boolean, body: Body): ()
        local page = Render.Node(parent, name, "ScrollingFrame", { Size = Full })
        local goal = if visible then 1 else 0
        local initial = if parent.Data.Ready then 0 else goal
        local progress = VisualTweens.Transition(page.Data, goal, Theme.Tab, initial)
        local layer = if visible then 4 else 1
        if Interface.Sub then
            layer += 1
        end
        Render.Set(page, "ZIndex", layer)
        Render.Set(page, "Visible", progress > 0)
        Render.Set(page, "Interactable", visible)
        Render.Set(page, "ScrollingEnabled", visible)
        Render.Scroll(page)
        Render.Layout(page, { Padding = Theme.Padding, Gap = Theme.Gap + 3 })
        local previous = Interface.Page
        Interface.Page = page
        Render.Scope(page, body)
        Interface.Page = previous

        -- Only allocate a compositing layer while a nonempty page is moving.
        local host = parent.Object
        if progress > 0 and progress < 1 and page.Data.Order > 0 then
            local fade = Render.Box(parent, "Fade:" .. name, Offset(0, 0), Full, "CanvasGroup")
            Render.Set(fade, "ZIndex", layer)
            Render.Set(fade, "GroupTransparency", 1 - progress ^ 1.5)
            Render.Set(fade, "Interactable", visible)
            host = fade.Object
        end
        if page.Object.Parent ~= host then
            page.Object.Parent = host
        end
        if page.Data.Selected ~= visible then
            if progress == 0 or progress == 1 then
                page.Data.Vertical = parent.Data.Tab ~= Interface.Window.Active
                page.Data.Distance = if visible then 14 else -10
            end
            page.Data.Selected = visible
        end
        local shift = (1 - progress) * page.Data.Distance
        Render.Set(page, "Position", if page.Data.Vertical then Offset(0, shift) else Offset(shift, 0))
    end

    function Render.Tab(id: string, options: Options, body: Body, sub: boolean): ()
        local window = Interface.Window
        local parent = if sub then window.Top else window.Side
        assert(parent, "Primary tabs require a sidebar")
        local tab = Interface.Tab
        local entries = if sub then window.SubEntries[tab] else window.Entries
        local active = if sub then window.Subs[tab] else window.Active

        local function selectTab(): ()
            if sub then
                window.Subs[tab] = id
            else
                window.Active = id
            end
        end
        if not options.Disabled then
            entries[id] = true
            if active == nil then
                selectTab()
                active = id
            end
        end
        local selected = active == id and not options.Disabled
        local order = options.Order or (parent.Data.Order + 1)
        parent.Data.Order += 1
        if options.Group and not sub and window.Group ~= options.Group then
            window.Group = options.Group
            local label = Render.Text(
                parent,
                "Group" .. id,
                options.Group,
                Offset(0, 0),
                Rect(1, 0, 0, 22),
                { Size = 12, Color = Theme.Secondary }
            )
            Render.Set(label, "LayoutOrder", order * 2 - 1)
        end
        local name = if sub then "Sub:" .. tab .. ":" .. id else "Tab:" .. id
        local width = options.Width or (#(options.Text or id) * 8 + (if options.Icon then 61 else 28))
        local button = Render.Box(parent, name, Offset(0, 0), if sub then Offset(width, 32) else Rect(1, 0, 0, 41), "TextButton")
        Render.Set(button, "LayoutOrder", order * 2)
        Render.Set(button, "Visible", not sub or window.Active == tab)
        Render.Action(button, {
            Color = Theme.Sidebar,
            Flat = not sub,
            Side = not sub,
            Disabled = options.Disabled,
            Tooltip = options.Tooltip,
        }, selectTab, selected)
        local compact = not sub and window.Compact
        Render.Caption(button, {
            Text = options.Text or id,
            Icon = options.Icon,
            Disabled = options.Disabled,
            Bold = options.Bold ~= false,
            Size = if compact then Theme.TextSize - 1 elseif sub then Theme.TextSize else Theme.TextSize + 1,
        }, if compact then 9 elseif sub then 14 else 19, 5, if selected then Theme.Text else Theme.Text:Lerp(Theme.Secondary, 0.33))
        if selected and not sub then
            window.SelectedButton = button
        end
        if sub then
            Interface.Sub = id
        else
            Interface.Tab = id
            window.SubEntries[id] = {}
        end
        Render.Index(button, { Text = options.Text or id, Disabled = options.Disabled })
        local skip = Interface.SkipIndex
        Interface.SkipIndex = skip or options.Disabled
        local visible = selected and (not sub or window.Active == tab)
        local previousPage = Nodes[window.Main.Path .. "/" .. name]
        local leaving = previousPage and previousPage.Data.Phase > 0 and Theme.Animate
        if visible or not options.Lazy or leaving then
            Render.Page(window.Main, name, visible, body)
        end
        Interface.SkipIndex = skip
        if sub then
            Interface.Sub = nil
        else
            local current = window.Subs[id]
            if current and not window.SubEntries[id][current] then
                window.Subs[id] = nil
            end
            Interface.Tab = nil
        end
    end

    function Vanta.Tab(id: string, options: Options, body: Body): ()
        Render.Tab(id, options, body, false)
    end

    function Vanta.SubTab(id: string, options: Options, body: Body): ()
        Render.Tab(id, options, body, true)
    end

    function Render.NavigationMotion(window: Options): ()
        local main = window.Main
        local tab = window.Active
        main.Data.Tab = tab
        main.Data.Ready = true

        local button = window.SelectedButton
        if not button or not window.Side then
            return
        end

        local tabs = window.Side.Object
        local delta = button.Object.AbsolutePosition - tabs.AbsolutePosition
        local track = Render.Box(window.Sidebar, "Track", tabs.Position, tabs.Size)
        Render.Set(track, "ClipsDescendants", true)
        Render.Set(track, "Interactable", false)
        Render.Set(track, "ZIndex", 4)
        local mark = Render.Node(track, "Mark", "Frame", {})
        local moving = mark.Data.Tab ~= nil and mark.Data.Tab ~= tab
        mark.Data.Tab = tab
        local target = delta.Y + 4
        if moving then
            mark.Data.Start = Execution.FrameTime
            mark.Data.From = mark.Object.Position.Y.Offset
            mark.Data.Length = mark.Object.Size.Y.Offset
        end

        local y, length = target, 33
        if mark.Data.Start and Theme.Animate and Theme.Tab > 0 then
            local t = math.min(1, (Execution.FrameTime - mark.Data.Start) / Theme.Tab)
            local ease = t * t * (3 - 2 * t)
            local stretch = math.min(26, math.abs(target - mark.Data.From) * 0.3) * math.sin(math.pi * t) ^ 2
            length += (mark.Data.Length - 33) * (1 - ease) + stretch
            y = mark.Data.From + (target - mark.Data.From) * ease - stretch / 2
            if t == 1 then
                mark.Data.Start = nil
            end
        else
            mark.Data.Start = nil
        end
        Render.Set(mark, "Position", Offset(delta.X, y))
        Render.Set(mark, "Size", Offset(3, length))
        local accent = if button.Data.Danger then Theme.DangerAccent else Theme.Accent
        Render.Paint(mark, Theme.Secondary:Lerp(accent, 0.72), 3)
        Render.Node(mark, "Glow", "UIStroke", { Color = accent, Thickness = 3, Transparency = 1 - Theme.Glow * 0.6 })
        local light = Render.Gradient(mark, Theme.Secondary, White)
        VisualTweens.Sweep(light, Vector2.new(0, 0.38), Theme.Sweep * 0.6)
    end

    function Render.WindowControl(bar: Node, icon: string, x: number, callback: Body): ()
        local button = Render.Box(bar, icon, Rect(1, x, 0, 10), Offset(28, 28), "TextButton")
        Render.Action(button, { Flat = true, Color = Theme.Window }, callback)
        Render.Image(button, "Icon", icon, Offset(6, 6), Offset(16, 16))
    end

    function Render.Header(bar: Node, id: string, options: Options, width: number, expansion: number): number
        if options.Header == false then
            return 0
        end

        local sidebar = width > 0
        local available = if sidebar then width else 150
        local compact = available < 160
        local wrap = sidebar and options.WrapHeader ~= false
        local inset = if compact then 12 else 18
        local logo = options.Logo
        if logo == nil then
            logo = if options.Icon == nil then VantaLogo else options.Icon
        end

        local name = if options.Title == nil then id else options.Title
        local subtitle = options.Subtitle
        local hasTitle = type(name) == "string" and name ~= ""
        local hasSubtitle = type(subtitle) == "string" and subtitle ~= ""
        if not logo and not hasTitle and not hasSubtitle then
            return 0
        end

        local size = if not sidebar or compact then 30 else 36
        local stacked = wrap and compact and logo and hasTitle and hasSubtitle
        local left = if logo then inset + size + 8 else inset
        local textWidth = math.max(1, available - left - 8)
        local header = Render.Node(bar, "Title", "Frame", { ClipsDescendants = true })
        local titleHeight, subtitleHeight = 0, 0
        local title, detail
        if hasTitle then
            title = Render.Text(header, "Name", name, Offset(left, 0), Offset(textWidth, 22), {
                Size = if compact then 18 else 20,
                AutoPosition = true,
                Measure = wrap,
                Bold = true,
                Wrap = wrap,
            })
            titleHeight = math.max(22, title.Object.AbsoluteSize.Y)
        end
        if hasSubtitle then
            local x = if stacked then inset else left
            detail = Render.Text(header, "Subtitle", subtitle, Offset(x, 0), Offset(math.max(1, available - x - 8), 17), {
                Color = Theme.Secondary,
                Size = 14,
                Wrap = wrap,
                AutoPosition = true,
                Measure = wrap,
            })
            subtitleHeight = math.max(17, detail.Object.AbsoluteSize.Y)
        end

        local gap = if stacked then 5 else 0
        local topRow = if stacked then math.max(size, titleHeight) + gap else titleHeight
        local textHeight = topRow + subtitleHeight
        local fullHeight = if sidebar then math.max(66, textHeight + 26) else 48
        local height = 48 + math.round((fullHeight - 48) * expansion)
        local top = math.max(0, math.floor((height - textHeight) / 2))
        Render.Set(header, "Size", Offset(available, height))
        if sidebar and options.HeaderDivider ~= false and expansion > 0 then
            local divider = Render.Box(header, "Divider", Rect(0, inset, 1, -1), Rect(1, -2 * inset, 0, 1))
            Render.Paint(divider, Theme.Border:Lerp(Theme.Accent, 0.06), 0)
            Render.Gradient(divider, White, Color3.new(0.52, 0.52, 0.55), 0)
        end
        if logo then
            local x = if hasTitle or hasSubtitle then inset else math.floor((available - size) / 2)
            local y = if stacked then top + (topRow - gap - size) / 2 else (height - size) / 2
            Render.Image(header, "Logo", logo, Offset(x, math.floor(y)), Offset(size, size), options.LogoColor or White)
        end
        if title then
            Render.Set(title, "Position", Offset(left, top + math.floor((topRow - gap - titleHeight) / 2)))
        end
        if detail then
            Render.Set(detail, "Position", Offset(if stacked then inset else left, top + topRow))
        end
        return fullHeight
    end

    local RippleLight = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.18, 0.66),
        NumberSequenceKeypoint.new(0.42, 0.94),
        NumberSequenceKeypoint.new(0.68, 0.78),
        NumberSequenceKeypoint.new(0.9, 0.15),
        NumberSequenceKeypoint.new(1, 0.44),
    })

    local function RippleCurve(age: number, phase: number, tilt: number, depth: number): { Path2DControlPoint }
        local points = table.create(13)
        local rotation = CFrame.Angles(0, 0, tilt)
        local wobble = 0.048 + 0.034 * (1 - age) ^ 2
        local positions = table.create(12)
        for index = 1, 12 do
            local angle = (index - 1) * math.pi / 6
            local radius = 1 + wobble * (math.sin(3 * angle + phase) + 0.25 * math.sin(5 * angle - phase))
            local x = radius * math.cos(angle)
            local y = depth * radius * math.sin(angle)
            positions[index] = rotation * Vector3.new(x, y, 0)
        end

        -- Match the tangents at the seam so the moving highlight never catches a corner.
        for index = 1, 12 do
            local point = positions[index]
            local tangent = (positions[index % 12 + 1] - positions[(index + 10) % 12 + 1]) / 6
            points[index] = Path2DControlPoint.new(
                UDim2.fromScale(0.5 + point.X * 0.44, 0.5 + point.Y * 0.44 / depth),
                UDim2.fromScale(-tangent.X * 0.44, -tangent.Y * 0.44 / depth),
                UDim2.fromScale(tangent.X * 0.44, tangent.Y * 0.44 / depth)
            )
        end
        points[13] = points[1]
        return points
    end

    local SidebarMask = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.13, 0.55),
        NumberSequenceKeypoint.new(0.52, 0.24),
        NumberSequenceKeypoint.new(0.71, 0),
        NumberSequenceKeypoint.new(0.9, 0.12),
        NumberSequenceKeypoint.new(1, 1),
    })

    function Render.SidebarWaves(side: Node, options: Options, height: number, header: number): ()
        local room = height - header - (if options.Search == false then 0 else 44)
        if room < 42 then
            return
        end

        local sweep = Render.Box(side, "Sweep", Offset(0, header), Rect(1, 0, 0, room), "CanvasGroup")
        Render.Set(sweep, "ZIndex", 0)
        Render.Set(sweep, "Interactable", false)
        Render.Node(sweep, "Fade", "UIGradient", { Rotation = 90, Transparency = SidebarMask })
        local animated = Theme.Animate and options.Animated ~= false and Theme.Sweep > 0
        local data = sweep.Data
        local dt = math.min(0.1, Execution.FrameTime - (data.Last or Execution.FrameTime))
        data.Last = Execution.FrameTime
        local period = math.max(2, Theme.Sweep * 1.8)
        data.Time = (data.Time or 0) + (if animated then dt / period else 0)
        local count = math.clamp(math.floor(options.WaveCount or 4), 1, 4)
        local width = math.max(1, side.Object.AbsoluteSize.X)
        for strand = 1, count do
            local offset = (strand - 0.5) / count
            local speed = if strand % 2 == 0 then 1.16 + 0.04 * strand else 0.83 + 0.05 * strand
            local phase = data.Time * speed + offset
            local age = phase % 1
            local spin = phase * math.pi
            local direction = if strand % 2 == 0 then -1 else 1
            local tilt = direction * (0.12 + 0.16 * math.sin(spin * 0.71))
            local centerX = 0.5 + 0.14 * math.sin(spin * 0.87 + strand)
            local centerY = 0.5 + (offset - 0.5) * 0.55 + 0.09 * math.cos(spin * 0.58)
            local radius = 0.19 + 0.93 * age
            local depth = math.clamp(room / width * (0.39 + 0.055 * math.sin(spin)), 0.46, 1.95)
            local diameter = width * radius * 2
            -- Keep the render target fixed while the curve expands inside it.
            local layer = Render.Box(sweep, "Wave" .. strand, Offset(0, 0), UDim2.fromScale(1, 1), "CanvasGroup")
            local ring = Render.Box(layer, "Ring", UDim2.fromScale(centerX, centerY), Offset(diameter, diameter * depth))
            Render.Set(ring, "AnchorPoint", Vector2.new(0.5, 0.5))
            local strength = math.sin(math.pi * age) ^ 1.3
            Render.Set(layer, "GroupTransparency", 1 - strength * 0.74)
            Render.Node(layer, "Light", "UIGradient", {
                Rotation = 78 + 48 * math.sin(spin * direction + strand * 0.85),
                Transparency = RippleLight,
            })
            local curve
            if layer.Data.Time ~= data.Time or layer.Data.Depth ~= depth or layer.Data.Count ~= count then
                layer.Data.Time, layer.Data.Depth, layer.Data.Count = data.Time, depth, count
                curve = RippleCurve(age, spin * 1.4 - strand * 0.78, tilt, depth)
            end
            for index, weight in { 7, 3, 1 } do
                local arc = Render.Node(ring, "Arc" .. index, "Path2D", {
                    Thickness = weight,
                    Visible = true,
                    Color3 = if index == 3 then Theme.Accent else Theme.Sidebar:Lerp(Theme.Accent, Theme.Glow * index * 0.32),
                    ZIndex = index,
                })
                if curve then
                    arc.Object:SetControlPoints(curve)
                end
            end
        end
    end

    function Render.Window(id: string, options: Options, body: Body): ()
        local root = Interface.Root
        local node = Render.Node(root, "Window:" .. id, "Frame", { Active = true })
        local window = node.Data
        if not window.Size then
            window.Visibility = {}
            window.Expansion = {}
            window.Size = options.Size or Vector2.new(500, 300)
            window.Position = options.Position
            window.Subs = {}
        end
        window.Node = node
        window.Font, window.Bold = Theme.Font, Theme.Bold
        window.Open = options.State or Vanta.State(node.Path, true)
        window.Key = options.Key or Key.RightShift
        table.insert(Interface.Windows, window)
        local visible = window.Open:Get()
        if visible and not window.WasVisible then
            Execution.Z += 1
            window.Z = Execution.Z
        end
        window.WasVisible = visible
        local opacity = VisualTweens.Transition(
            window.Visibility,
            if visible then 1 else 0,
            if visible then Theme.Opening else Theme.Closing,
            0
        )
        Render.Set(node, "Visible", visible or opacity > 0)
        Render.Set(node, "Interactable", visible)
        if not visible and opacity <= 0 then
            window.Search = nil
            return
        end

        Interface.Window = window
        local viewport = root.Object.AbsoluteSize
        if viewport.X <= 0 or viewport.Y <= 0 then
            viewport = window.Size
        end
        local maximum = (options.MaxSize or Vector2.new(1800, 1200)):Min(viewport)
        window.Size = window.Size:Max(options.MinSize or Vector2.new(360, 220)):Min(maximum)
        local expansion = VisualTweens.Transition(window.Expansion, if window.Mini then 0 else 1, Theme.Opening, 1)
        local size = Vector2.new(window.Size.X, 48 + (window.Size.Y - 48) * expansion)
        local point = Utilities.Clamp(window.Position or (viewport - window.Size) / 2, size)
        Render.Set(node, "Position", Offset(point.X, point.Y + 14 * (1 - opacity)))
        Render.Set(node, "Size", Offset(size.X, size.Y))
        Render.Set(node, "ZIndex", window.Z)
        local shadow = Render.Box(node, "Shadow", Offset(-1, 0), Rect(1, 2, 1, 3))
        shadow.Data.CustomTransparency = true
        Render.Paint(shadow, Black, 16)
        Render.Set(shadow, "BackgroundTransparency", 1 - (1 - Theme.Shadow) * opacity)
        if options.Effects then
            for index = 1, 5 do
                Render.Node(
                    shadow,
                    "Shadow" .. index,
                    "UIStroke",
                    { Color = Black, Thickness = index * 4, Transparency = 1 - opacity * (0.05 - index * 0.008) }
                )
            end
        end
        local shell = Render.Box(node, "Shell", Offset(0, 0), Full)
        Render.Set(shell, "ZIndex", 2)
        local transparency = options.Transparency or Theme.WindowTransparency
        -- Large CanvasGroups can downsample text. Bypass the render target at full opacity.
        local host = node.Object
        if opacity < 1 or transparency > 0 then
            local fade = Render.Box(node, "WindowFade", Offset(0, 0), Full, "CanvasGroup")
            Render.Set(fade, "ZIndex", 2)
            Render.Set(fade, "GroupTransparency", 1 - opacity * (1 - transparency))
            host = fade.Object
        end
        if shell.Object.Parent ~= host then
            shell.Object.Parent = host
        end
        Render.Paint(shell, Theme.Window, 15)
        local rim = Render.Box(node, "Rim", Offset(0, 0), Full)
        Render.Set(rim, "ZIndex", 6)
        Render.Set(rim, "Interactable", false)
        Render.Node(rim, "Corner", "UICorner", { CornerRadius = UDim.new(0, 15) })
        Render.Node(rim, "Edge", "UIStroke", {
            Color = Theme.Border:Lerp(Theme.Accent, 0.32),
            Thickness = 1,
            Transparency = 1 - opacity,
        })
        Render.Edge(rim, 12)
        local edgeTime = if options.Effects then Theme.Sweep * 1.6 else 0
        VisualTweens.Sweep(Nodes[rim.Path .. "/Edge/Light"], Vector2.new(0.16, 0), edgeTime)
        Render.Set(shell, "ClipsDescendants", true)
        if options.Effects then
            Render.Gradient(shell, White, Color3.new(0.72, 0.72, 0.76), 35)
        end
        local sidebar = options.Sidebar ~= false
        local width = if sidebar then options.SidebarWidth or 148 else 0
        local bar = Render.Box(shell, "Bar", Offset(0, 0), Rect(1, 0, 0, 48))
        local headerHeight = Render.Header(bar, id, options, width, expansion)
        window.Compact = sidebar and width < 160
        Render.Paint(Render.Box(bar, "Line", Offset(width, 47), Rect(1, -width, 0, 1)), Theme.Border, 0)
        if sidebar then
            local side = Render.Box(shell, "Sidebar", Offset(0, 0), Rect(0, width, 1, 0))
            window.Sidebar = side
            Render.Paint(side, Theme.Sidebar, 11)
            if options.Effects and expansion > 0 then
                Render.SidebarWaves(side, options, window.Size.Y, headerHeight)
            end
            Render.Paint(Render.Box(side, "Line", Rect(1, -1, 0, 0), Rect(0, 1, 1, 0)), Theme.Border, 0)
            window.Side = Render.Box(
                side,
                "Tabs",
                Offset(0, headerHeight),
                Rect(1, 0, 0, math.max(0, window.Size.Y - headerHeight - (if options.Search == false then 0 else 47))),
                "ScrollingFrame"
            )
            Render.Scroll(window.Side)
            Render.Layout(window.Side, { Padding = if window.Compact then 8 else 12, Gap = 7 })
            window.Search = nil
            if options.Search ~= false and expansion > 0 then
                local search = Render.Box(side, "Search", Offset(10, window.Size.Y - 40), Offset(width - 20, 30), "TextButton")
                window.Search = search
                Render.Action(search, {}, function(): ()
                    Utilities.Search(window)
                end)
                local compact = width < 165
                local caption = {
                    Icon = if width >= 148 then "search" else nil,
                    Text = if compact then "Search" else "Search...",
                    Size = if compact then 13 else Theme.TextSize,
                }
                Render.Caption(search, caption, if compact then 5 else 8, 49, Theme.Secondary)
                local key = Render.Box(search, "Shortcut", Rect(1, -47, 0.5, -10), Offset(42, 20))
                Render.Paint(key, Theme.Border, 4)
                Render.Text(key, "Hint", "Ctrl K", Offset(0, 0), Full, { Size = 13, Align = Enum.TextXAlignment.Center })
            end
        else
            window.Side = nil
            window.Search = nil
        end
        Render.Set(bar, "ZIndex", 3)
        Render.Set(bar, "Active", headerHeight > 0 or not sidebar)

        Render.Drag(bar, function(origin: Vector2): (Vector2) -> ()
            return function(cursor: Vector2): ()
                window.Position = Utilities.Clamp(point + cursor - origin, size)
            end
        end)
        Render.WindowControl(bar, if window.Mini then "maximize-2" else "minus", -69, function(): ()
            window.Mini = not window.Mini
        end)
        Render.WindowControl(bar, "x", -36, function(): ()
            window.Open:Set(false)
        end)
        if expansion > 0 or not window.Mini then
            local left = if sidebar then width + 12 elseif headerHeight == 0 then 12 else 150
            window.Top = Render.Box(bar, "SubTabs", Offset(left, 6), Rect(1, -left - 90, 0, 37), "ScrollingFrame")
            Render.Scroll(window.Top, true)
            Render.Layout(window.Top, { Columns = 1, Padding = 2, Gap = 13 })
            window.Main = Render.Box(shell, "Main", Offset(width, 48), Rect(1, -width, 0, window.Size.Y - 48))
            window.SelectedButton = nil
            Render.Set(window.Main, "ClipsDescendants", true)
            Render.Set(window.Main, "Interactable", not window.Mini)
            window.Results, window.Entries, window.SubEntries = {}, {}, {}
            window.Group = nil
            Render.Page(window.Main, "Body", true, body)
            Render.NavigationMotion(window)
            if window.Active and not window.Entries[window.Active] then
                window.Active = nil
            end
            if window.Target and Execution.Frame >= window.Jump then
                local target = window.Target
                local targetTab = if target.Sub
                    then window.Top.Object:FindFirstChild("Sub:" .. target.Tab .. ":" .. target.Sub)
                    else nil
                if targetTab then
                    local tabs = window.Top.Object
                    tabs.CanvasPosition = Vector2.new(
                        math.max(0, tabs.CanvasPosition.X + targetTab.AbsolutePosition.X - tabs.AbsolutePosition.X - 3),
                        0
                    )
                end
                local canScroll = target.Page
                    and target.Node.Frame == Execution.Frame
                    and target.Node.Object:IsDescendantOf(target.Page.Object)

                if canScroll then
                    local page = target.Page.Object
                    local y = target.Node.Object.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y
                    page.CanvasPosition = Vector2.new(0, math.max(0, y - 10))
                    window.Highlight = target.Node
                    window.HighlightUntil = os.clock() + 1.1
                end
                window.Target = nil
            end
            local highlight = window.Highlight
            if highlight and highlight.Frame == Execution.Frame and os.clock() < window.HighlightUntil then
                Render.Node(highlight, "Match", "UIStroke", {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = Theme.Accent,
                    Thickness = 1.5,
                    Transparency = 1 - math.min(1, window.HighlightUntil - os.clock()),
                })
            else
                window.Highlight = nil
            end
            local grip = Render.Box(shell, "Resize", Rect(1, -17, 1, -17), Offset(17, 17), "TextButton")
            Render.Set(grip, "ZIndex", 4)
            Render.Image(grip, "Grip", "move-diagonal-2", Offset(0, 0), Offset(13, 13), Theme.Secondary)
            Render.Drag(grip, function(origin: Vector2): (Vector2) -> ()
                window.Position = point
                return function(cursor: Vector2): ()
                    window.Size = size + cursor - origin
                end
            end)
        else
            window.Search = nil
        end
        Interface.Window = nil
    end
end
--#endregion

--#region Selection
do
    function Render.Choices(node: Node, options: Options, state: any, query: string, close: boolean): ()
        for index, item in options.Items do
            if not string.find(string.lower(item), string.lower(query), 1, true) then
                continue
            end

            local value = state:Get()
            local selected = if options.Multi then table.find(value, item) ~= nil else value == item
            local clicked = false
            if node.Data.Columns then
                local icon = if options.Icons then options.Icons[index] else nil
                clicked = Vanta.Button(tostring(index), {
                    Text = item,
                    Icon = icon,
                    Selected = selected,
                    Disabled = options.Disabled,
                    Height = options.Height or Theme.Height,
                }).Clicked
            else
                local row = Render.Item(
                    tostring(index),
                    "Option",
                    { Disabled = options.Disabled },
                    if close then 26 else options.RowHeight or Theme.ListRowHeight,
                    "TextButton"
                )
                Render.Track(row, options)
                Render.On(row, "Activated", function(): ()
                    row.Data.Clicked = true
                end)
                local amount = if selected then 0.13 elseif row.Data.Hover then 0.065 else 0
                Render.Paint(row, Theme.Window:Lerp(Theme.Accent, amount), 4, nil, Theme.Hover)
                Render.Text(row, "Value", item, Offset(7, 0), Rect(1, -12, 1, 0), {
                    Size = if close then Theme.TextSize else Theme.TextSize - 2,
                    Color = if options.Disabled then Theme.Secondary else Theme.Text,
                })
                clicked = Utilities.Result(row).Clicked
            end
            if clicked then
                if options.Multi then
                    local copy = table.clone(value)
                    local found = table.find(copy, item)
                    if found then
                        table.remove(copy, found)
                    else
                        table.insert(copy, item)
                    end
                    Utilities.Change(node, state, copy)
                else
                    Utilities.Change(node, state, item)
                    if close then
                        Vanta.ClosePopup()
                    end
                end
            end
        end
    end

    function Vanta.ListBox(id: string, options: Options): Result
        local node = Render.Item(id, "ListBox", options, 106, "ScrollingFrame")
        Render.Paint(node, Theme.Window, Theme.Radius, Theme.Border)
        Render.Layout(node, { Gap = 0, Padding = 4, PaddingY = 2 })
        Render.Scroll(node)
        Render.Set(node, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
        Render.Set(node, "ScrollBarImageColor3", Theme.Accent)
        local state = Utilities.State(node, options, if options.Multi then {} else "")
        Render.Scope(node, function(): ()
            Render.Choices(node, options, state, options.Query or "", false)
        end)
        return Utilities.Result(node, state:Get())
    end

    function Vanta.Segmented(id: string, options: Options): Result
        local node = Render.Item(id, "Segments", options, Theme.Height)
        local state = Utilities.State(node, options, options.Items[1])
        Render.Layout(node, { Gap = 12, Columns = #options.Items })
        Render.Scope(node, function(): ()
            Render.Choices(node, options, state, "", false)
        end)
        return Utilities.Result(node, state:Get())
    end

    function Vanta.Dropdown(id: string, options: Options): Result
        local node = Render.Item(id, "Dropdown", options, Theme.Height, "TextButton")
        local state = Utilities.State(node, options, if options.Multi then {} else "")
        local value = state:Get()
        local text = if options.Multi then table.concat(value, ", ") else value
        if options.Multi and #value > 0 then
            local strip = Render.Box(node, "Chips", Offset(6, 0), Rect(1, -32, 1, 0))
            Render.Set(strip, "ClipsDescendants", true)
            local x = 0
            for index, item in value do
                local width = math.min(120, #item * 8 + 27)
                local chip = Render.Box(strip, "Chip" .. index, Rect(0, x, 0.5, -10), Offset(width, 20), "TextButton")
                Render.Paint(chip, Theme.Border, 5)
                Render.Text(chip, "Name", item, Offset(6, 0), Rect(1, -21, 1, 0), { Size = 13 })
                Render.Image(chip, "Remove", "x", Rect(1, -15, 0.5, -6), Offset(12, 12))
                Render.On(chip, "Activated", function(): ()
                    local selection = table.clone(state:Get())
                    local found = table.find(selection, item)
                    if found then
                        table.remove(selection, found)
                        Utilities.Change(node, state, selection)
                    end
                end)
                x += width + 4
            end
        else
            Render.Caption(node, {
                Text = if text == "" then options.Placeholder or "Select Option" else text,
                Icon = options.Icon,
            }, 10, 28)
        end
        Render.Image(node, "Arrow", "chevron-down", Rect(1, -23, 0.5, -8), Offset(16, 16))
        node.Data.Options = options
        Render.Action(node, options, function(): ()
            Popup.Open(node, {
                Width = math.max(190, node.Object.AbsoluteSize.X),
                Body = function(popup: Options): ()
                    local settings = node.Data.Options
                    local query = ""
                    if settings.Searchable then
                        local search = Vanta.Search("Filter", { Placeholder = "Filter" })
                        query = search.Value
                        popup.Focus = search.Instance:FindFirstChild("Field")
                    end
                    Vanta.Scroll("Choices", { Height = math.min(200, #settings.Items * 30 + 6), Gap = 4, Padding = 3 }, function(): ()
                        Render.Choices(node, settings, state, query, true)
                    end)
                end,
            })
        end)
        return Utilities.Result(node, value)
    end

    function Vanta.ContextMenu(target: Result, body: Body, _options: Options?): ()
        local button = target.Instance
        for _, node in Nodes do
            if node.Object == button then
                Render.On(node, "InputEnded", function(input: InputObject): ()
                    if input.UserInputType == Enum.UserInputType.MouseButton2 then
                        Popup.Open(node, { Body = body, Width = 190, Danger = _options and _options.Danger })
                    end
                end)
                return
            end
        end
    end

    function Vanta.MenuBar(id: string, entries: { Options }, _options: Options?): ()
        Vanta.Row(id, #entries, function(): ()
            for index, entry in entries do
                local button = Vanta.Button(tostring(index), entry)
                if button.Clicked then
                    Vanta.Popup(button.Instance, { Body = entry.Body, Width = 195 })
                end
            end
        end, _options)
    end
end
--#endregion

--#region Color Picker
do
    local spectrum = {}
    for index = 0, 6 do
        table.insert(spectrum, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
    end
    local Rainbow = ColorSequence.new(spectrum)

    local function Swatch(parent: Node, name: string, position: UDim2, color: Color3, alpha: number): Node
        local node = Render.Box(parent, name, position, Offset(20, 20))
        Render.Paint(node, Theme.Secondary, 4, Theme.Accent)
        if alpha < 1 then
            for index = 0, 15 do
                local x, y = index % 4, math.floor(index / 4)
                if (x + y) % 2 == 0 then
                    Render.Paint(Render.Box(node, "Tile" .. index, Offset(x * 5, y * 5), Offset(5, 5)), Theme.Border, 0)
                end
            end
        end
        local sample = Render.Box(node, "Sample", Offset(0, 0), Full)
        sample.Data.CustomTransparency = true
        Render.Paint(sample, color, 4)
        Render.Set(sample, "BackgroundTransparency", 1 - alpha)
        Render.Set(sample, "ZIndex", 2)
        return node
    end

    local function BindArea(node: Node, update: (number, number) -> ()): ()
        Render.Drag(node, function(_: Vector2): (Vector2) -> ()
            return function(cursor: Vector2): ()
                local delta = (cursor - node.Object.AbsolutePosition) / node.Object.AbsoluteSize
                update(math.clamp(delta.X, 0, 1), math.clamp(delta.Y, 0, 1))
            end
        end)
    end

    function Vanta.ColorPicker(id: string, options: Options): Result
        local node = Render.Item(id, "Color", options, 26, "TextButton")
        local state = Utilities.State(node, options, White)
        local opacity = options.Alpha
        local alpha = if opacity then opacity:Get() else 1
        local current = state:Get()
        Render.Caption(node, options, 0, 30)
        Swatch(node, "Swatch", Rect(1, -21, 0.5, -10), current, alpha)
        Render.On(node, "Activated", function(): ()
            local hue, saturation, value = current:ToHSV()

            local function change(): ()
                Utilities.Change(node, state, Color3.fromHSV(hue, saturation, value))
            end

            local function assign(color: Color3): ()
                hue, saturation, value = color:ToHSV()
                Utilities.Change(node, state, color)
            end
            Popup.Open(Nodes[node.Path .. "/Swatch"], {
                Width = 266,
                Body = function(): ()
                    local color = state:Get()
                    local a = if opacity then opacity:Get() else 1
                    local canvas = Render.Item("Palette", "HSV", {}, 128)
                    local square = Render.Box(canvas, "SV", Offset(0, 0), Rect(1, -26, 1, 0), "TextButton")
                    Render.Paint(square, White, 4)
                    Render.Gradient(square, White, Color3.fromHSV(hue, 1, 1), 0)
                    local shade = Render.Box(square, "Shade", Offset(0, 0), Full)
                    Render.Paint(shade, Black, 4)
                    Render.Node(shade, "Gradient", "UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) })
                    local cursor = Render.Box(square, "Cursor", Rect(saturation, -5, 1 - value, -5), Offset(10, 10))
                    Render.Paint(cursor, color, 6, White)
                    BindArea(square, function(x: number, y: number): ()
                        saturation, value = x, 1 - y
                        change()
                    end)
                    local strip = Render.Box(canvas, "Hue", Rect(1, -15, 0, 0), Rect(0, 15, 1, 0), "TextButton")
                    Render.Paint(strip, White, 4)
                    Render.Node(strip, "Gradient", "UIGradient", { Rotation = 90, Color = Rainbow })
                    Render.Paint(Render.Box(strip, "Marker", Rect(0, -2, hue, -2), Offset(19, 4)), White, 2, Black)
                    BindArea(strip, function(_: number, y: number): ()
                        hue = y
                        change()
                    end)
                    local opacityChanged = opacity
                        and Vanta.Slider("Alpha", { Text = "Opacity", Min = 0, Max = 1, Step = 0.01, State = opacity }).Changed

                    if opacityChanged then
                        node.Data.Changed = true
                    end
                    local preview = Render.Item("Preview", "Preview", {}, 28)
                    Swatch(preview, "Previous", Offset(2, 4), current, alpha)
                    Swatch(preview, "Current", Offset(32, 4), color, a)

                    local hexField = Render.Box(preview, "Hex", Offset(65, 0), Rect(1, -65, 1, 0))
                    Render.Field(hexField, "#" .. color:ToHex(), {}, function(text: string): ()
                        if text:match("^#?%x%x%x%x%x%x$") then
                            assign(Color3.fromHex((text:gsub("^#", ""))))
                        end
                    end)
                    Vanta.Row("RGB", 3, function(): ()
                        for index, channel in { "R", "G", "B" } do
                            local field = Render.Item(channel, "Channel", {}, 28)
                            local channels = { color.R, color.G, color.B }
                            Render.Text(field, "Channel", channel, Offset(8, 0), Offset(13, 28), { Color = Theme.Secondary })
                            local value = tostring(math.round(channels[index] * 255))
                            Render.Field(field, value, { Placeholder = channel, Inset = 24 }, function(text: string): ()
                                local number = tonumber(text)
                                if number then
                                    local nextColor = state:Get()
                                    local parts = { nextColor.R, nextColor.G, nextColor.B }
                                    parts[index] = math.clamp(number, 0, 255) / 255
                                    assign(Color3.new(parts[1], parts[2], parts[3]))
                                end
                            end)
                        end
                    end)
                    local reset = options.Reset ~= false
                        and Vanta.Button("Reset", { Text = "Reset", Icon = "rotate-ccw" }).Clicked

                    if reset then
                        assign(options.Default or current)
                        if opacity then
                            Utilities.Change(node, opacity, alpha)
                        end
                    end
                end,
            })
        end)
        return Utilities.Result(node, current)
    end
end
--#endregion

--#region Notifications
do
    local Symbols = { Success = "check-circle", Warning = "alert-triangle", Error = "x-circle", Information = "info" }

    function Vanta.Notify(options: Options): Body
        Execution.Serial += 1
        local toast: Notification = {
            Options = options,
            Start = os.clock(),
            Id = Execution.Serial,
            Position = options.Position or Theme.NotificationPosition,
            Danger = options.Danger or Theme.Danger,
        }
        table.insert(Notifications, toast)
        return function(): ()
            toast.Exit = toast.Exit or os.clock()
        end
    end

    function Render.Notifications(): ()
        local offsets: { [string]: number } = {}
        local now = os.clock()
        for index = #Notifications, 1, -1 do
            local toast = Notifications[index]
            local options = toast.Options
            local duration = options.Duration or 4
            local elapsed = now - toast.Start
            if duration > 0 and elapsed >= duration and not toast.Exit then
                toast.Exit = now
            end
            local progress = VisualTweens.Transition(toast, if toast.Exit then 0 else 1, Theme.Toast, 0)
            if toast.Exit and progress <= 0 then
                table.remove(Notifications, index)
                continue
            end

            local corner = toast.Position
            local right = string.find(corner, "Right") ~= nil
            local bottom = string.find(corner, "Bottom") ~= nil
            local offset = offsets[corner] or 16
            local height = if options.Description then 61 else 43
            offsets[corner] = offset + height + 9
            local width = math.min(310, Interface.Root.Object.AbsoluteSize.X - 16)
            local stack = Render.Node(Interface.Root, "Stack" .. toast.Id, "Frame", {
                Size = Offset(width, height),
                ZIndex = 99999,
            })
            local target = Rect(
                if right then 1 else 0,
                if right then -width - 16 else 16,
                if bottom then 1 else 0,
                if bottom then -offset - height else offset
            )
            Render.Set(stack, "Position", target, Theme.Toast)
            local slide = (1 - progress) * (width + 22)
            local node = Render.Box(stack, "Notice" .. toast.Id, Offset(if right then slide else -slide, 0), Full)
            local kind = options.Type or (if toast.Danger then "Error" else "Information")
            local color = if toast.Danger then Theme.DangerAccent else Theme[kind] or Theme.Accent
            Render.Paint(node, Theme.Section:Lerp(color, 0.055), 8, Theme.Border:Lerp(color, 0.52))
            Render.Image(node, "Icon", options.Icon or Symbols[kind] or "info", Rect(0, 12, 0.5, -10), Offset(20, 20), color)
            Render.Text(
                node,
                "Title",
                options.Title or kind,
                Offset(43, if options.Description then 7 else 11),
                Rect(1, -77, 0, 21),
                { Bold = true }
            )
            if options.Description then
                Render.Text(
                    node,
                    "Description",
                    options.Description,
                    Offset(43, 27),
                    Rect(1, -72, 0, 23),
                    { Size = 13, Color = Theme.Secondary }
                )
            end
            local close = Render.Box(node, "Close", Rect(1, -29, 0.5, -12), Offset(24, 24), "TextButton")
            Render.Image(close, "Icon", "x", Offset(5, 5), Offset(14, 14))
            Render.On(close, "Activated", function(): ()
                toast.Exit = now
            end)
            if duration > 0 and options.Indicator ~= false then
                local remaining = math.max(0, 1 - elapsed / duration)
                local rail = Render.Box(node, "Rail", Rect(0, 10, 1, -6), Rect(1, -20, 0, 2))
                Render.Paint(rail, Theme.Border, 2)
                local timer = Render.Box(rail, "Timer", Offset(0, 0), UDim2.fromScale(remaining, 1))
                Render.Paint(timer, color, 2)
                local shine = Render.Gradient(timer, Color3.new(0.45, 0.45, 0.45), White, 0)
                VisualTweens.Sweep(shine, Vector2.new(0.34, 0), Theme.Sweep * 0.4)
            end
        end
    end
end
--#endregion

--#region Screen Host
do
    function Utilities.MountScreen(screen: ScreenGui, _parent: Instance?): ()
        if _parent then
            screen.Parent = _parent
            return
        end

        local environment = Files.Api
        local syn = environment.syn
        local protectgui = environment.protectgui or (syn and syn.protect_gui)
        local gethui = environment.gethui

        local hasHost = type(gethui) == "function" or type(protectgui) == "function"
        if hasHost or type(environment.getgenv) == "function" then
            if type(protectgui) == "function" then
                protectgui(screen)
            end

            local host = if type(gethui) == "function" then gethui() else nil
            screen.Parent = host or game:GetService("CoreGui")
            return
        end

        screen.Parent = Services.Players.LocalPlayer:WaitForChild("PlayerGui")
    end
end
--#endregion

--#region Watermark
do
    local function Duration(seconds: number): string
        return string.format("%02d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60)
    end

    local function DrawWatermark(id: string, options: Options): ()
        local node = Render.Node(Interface.Root, "Watermark:" .. id, "Frame", { ZIndex = 90000, Interactable = false })
        local host = Interface.Root.Object
        if not Execution.Screen.Enabled then
            if not Execution.WatermarkScreen then
                local screen = Instance.new("ScreenGui")
                screen.Name = Execution.Screen.Name .. "Watermarks"
                screen.DisplayOrder = Execution.Screen.DisplayOrder
                screen.IgnoreGuiInset = Execution.Screen.IgnoreGuiInset
                screen.ResetOnSpawn = false
                screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                Utilities.MountScreen(screen, Execution.Parent)
                Execution.WatermarkScreen = screen
            end
            host = Execution.WatermarkScreen
        end
        if node.Object.Parent ~= host then
            node.Object.Parent = host
        end
        local data = node.Data
        local now = Execution.FrameTime
        local elapsed = math.floor(now - Execution.Started)
        if data.Second ~= elapsed or data.Title ~= options.Title or data.Game ~= options.Game then
            data.Second, data.Title, data.Game = elapsed, options.Title, options.Game
            local player = Services.Players.LocalPlayer
            local ping = if player then math.round(player:GetNetworkPing() * 1000) else 0
            local values = { options.Title or "Z-Ware", options.Game or Execution.GameName }
            if options.FPS ~= false then
                table.insert(values, `{Execution.Fps or 0} FPS`)
            end
            if options.Ping ~= false then
                table.insert(values, `{ping} ms`)
            end
            if options.Session ~= false then
                table.insert(values, "Session Time: " .. Duration(elapsed))
            end
            if options.Clock ~= false then
                table.insert(values, "Time: " .. os.date("%H:%M:%S"))
            end
            data.Text = table.concat(values, "  |  ")
        end

        local corner = options.Position or "TopRight"
        local right = corner:find("Right", 1, true) ~= nil
        local bottom = corner:find("Bottom", 1, true) ~= nil
        local margin = options.Margin or 14
        local x, y = if right then 1 else 0, if bottom then 1 else 0
        Render.Set(node, "AnchorPoint", Vector2.new(x, y))
        Render.Set(node, "Position", Rect(x, if right then -margin else margin, y, if bottom then -margin else margin))
        Render.Paint(node, Theme.Section, 9, Theme.Border:Lerp(Theme.Accent, 0.18))
        Render.Gradient(node, White, Color3.new(0.7, 0.7, 0.74), 80)
        Render.Image(node, "Logo", options.Icon or VantaLogo, Offset(11, 8), Offset(18, 18), Render.Ink(node, Theme.Accent))
        local text = Render.Text(node, "Label", data.Text, Offset(38, 0), Rect(1, -50, 1, 0), {
            Size = 14,
            Font = options.Font,
            Truncate = Enum.TextTruncate.None,
        })
        local available = math.max(0, host.AbsoluteSize.X - margin * 2)
        Render.Set(node, "Size", Offset(math.min(available, text.Object.TextBounds.X + 51), 34))
        Render.Set(node, "ClipsDescendants", true)
    end

    function Vanta.Watermark(id: string, options: Options): ()
        if options.Visible == false then
            Execution.Watermarks[id] = nil
            return
        end

        local entry = Execution.Watermarks[id] or {}
        entry.Owner = Interface.Window
        entry.Options = options
        entry.Frame = Execution.Frame
        entry.Theme = Theme
        Execution.Watermarks[id] = entry
        DrawWatermark(id, options)
    end

    function Render.Watermarks(): ()
        -- A closed window skips its body. Keep its last declared watermark alive until it returns.
        for id, entry in Execution.Watermarks do
            if entry.Frame == Execution.Frame then
                continue
            end

            local owner = entry.Owner
            if owner and owner.Node.Frame == Execution.Frame and (not owner.WasVisible or owner.Mini) then
                local previous = Theme
                Theme = entry.Theme
                DrawWatermark(id, entry.Options)
                Theme = previous
            else
                Execution.Watermarks[id] = nil
            end
        end
        if Execution.WatermarkScreen and (Execution.Screen.Enabled or not next(Execution.Watermarks)) then
            Execution.WatermarkScreen:Destroy()
            Execution.WatermarkScreen = nil
        end
    end
end
--#endregion

--#region Configuration Panel
do
    function Vanta.ConfigSection(id: string, _options: Options?): ()
        local options: Options = _options or {}
        local path = Interface.Parent.Path .. "/Profiles:" .. id
        local name = Vanta.State(path .. ":Name", "")
        local selected = Vanta.State(path .. ":Selected", "")
        local json = Vanta.State(path .. ":JSON", "")
        local confirm = Vanta.State(path .. ":Confirm", "")
        local ready = Vanta.State(path .. ":Ready", false)

        local function report(title: string, ok: boolean, message: string?): ()
            confirm:Set("")
            Vanta.Notify({ Title = title, Type = if ok then "Success" else "Error", Description = message })
        end

        if not ready:Get() then
            ready:Set(true)
            local ok, err = Config.Refresh()
            if not ok then
                report("Refresh Failed", false, err)
            end
        end

        Vanta.Section(id, { Text = options.Text or "Configuration", Icon = "folder-cog" }, function(): ()
            if not Config.Persistent then
                Vanta.Description("Storage", "Session storage • Export JSON to keep a profile outside this session.")
            end
            Vanta.Row("Create", 2, function(): ()
                Vanta.Input("Name", { Placeholder = "Config Name", State = name, Save = false })
                if Vanta.Button("New", { Text = "Create Config", Icon = "plus" }).Clicked then
                    local ok, err = Config.Save(name:Get())
                    if ok then
                        selected:Set(name:Get())
                    end
                    report("Create Config", ok, err)
                end
            end)
            if not table.find(Config.Names, selected:Get()) then
                selected:Set(Config.Names[1] or "")
                confirm:Set("")
            end
            Vanta.Dropdown("Profiles", {
                Items = Config.Names,
                State = selected,
                Placeholder = "No Profiles",
                Disabled = #Config.Names == 0,
                Save = false,
            })
            local key = selected:Get()
            Vanta.Row("Actions", 4, function(): ()
                local disabled = key == ""
                if Vanta.Button("Load", { Text = "Load", Disabled = disabled }).Clicked then
                    report("Load Config", Config.Load(key))
                end
                if Vanta.Button("Overwrite", { Text = "Overwrite", Disabled = disabled }).Clicked then
                    report("Overwrite Config", Config.Save(key, true))
                end
                local deleting = confirm:Get() == key and not disabled
                if Vanta.Button("Delete", {
                    Text = if deleting then "Confirm Delete" else "Delete",
                    Disabled = disabled,
                    Danger = true,
                }).Clicked then
                    if deleting then
                        report("Delete Config", Config.Delete(key))
                    else
                        confirm:Set(key)
                    end
                end
                if Vanta.Button("Refresh", { Text = "Refresh", Icon = "refresh-cw" }).Clicked then
                    report("Refresh List", Config.Refresh())
                end
            end)
            Vanta.Row("Startup", 2, function(): ()
                if Vanta.Button("Set", { Text = "Set as Autoload", Disabled = key == "" }).Clicked then
                    report("Set Autoload", Config.SetAutoload(key))
                end
                if Vanta.Button("Clear", { Text = "Reset Autoload", Disabled = Config.Autoload == "" }).Clicked then
                    report("Reset Autoload", Config.SetAutoload())
                end
            end)
            Vanta.Description("Auto", "Current autoload: " .. (if Config.Autoload == "" then "None" else Config.Autoload))
            Vanta.Input("Data", { State = json, Save = false, Placeholder = "Config JSON", Live = false })
            Vanta.Row("Transfer", 2, function(): ()
                if Vanta.Button("Import", { Text = "Import JSON", Icon = "upload" }).Clicked then
                    report("Import Config", Config.Import(json:Get()))
                end
                if Vanta.Button("Export", { Text = "Export JSON", Icon = "download" }).Clicked then
                    local ok, value = pcall(Config.Export)
                    if ok then
                        json:Set(value)
                    end
                    report("Export Config", ok, if ok then "Copy the JSON from the field above." else tostring(value))
                end
            end)
        end)
    end
end
--#endregion

--#region Component Styles
do
    local function RestoreTheme<R...>(previous: Options, ...: R...): R...
        Theme = previous
        return ...
    end

    -- Scope colors to a declaration, including children, while preserving the original return values.

    local function Styled<A..., R...>(draw: (string, Options, A...) -> R...): (string, Options, A...) -> R...
        return function(id: string, options: Options, ...: A...): R...
            if not options.Danger or Theme.Danger then
                return draw(id, options, ...)
            end

            local previous = Theme
            Theme = Utilities.DangerTheme(previous)
            return RestoreTheme(previous, draw(id, options, ...))
        end
    end

    function Vanta.Window(id: string, options: Options, body: Body): ()
        if not (options.Font or options.BoldFont or options.Danger) then
            Render.Window(id, options, body)
            return
        end

        local font = options.Font or Theme.Font
        local bold = options.BoldFont or Theme.Bold
        if options.Font and not options.BoldFont then
            bold = Utilities.MediumFace(font)
        end
        local previous = Theme
        if options.Danger then
            Theme = Utilities.DangerTheme(previous)
        end
        local oldFont, oldBold = Theme.Font, Theme.Bold
        Theme.Font, Theme.Bold = font, bold
        Render.Window(id, options, body)
        Theme.Font, Theme.Bold = oldFont, oldBold
        Theme = previous
    end

    Vanta.Watermark = Styled(Vanta.Watermark)
    Vanta.Tab = Styled(Vanta.Tab)
    Vanta.SubTab = Styled(Vanta.SubTab)
    Vanta.Section = Styled(Vanta.Section)
    Vanta.Tree = Styled(Vanta.Tree)
    Vanta.Stack = Styled(Vanta.Stack)
    Vanta.Scroll = Styled(Vanta.Scroll)
    Vanta.Banner = Styled(Vanta.Banner)
    Vanta.Button = Styled(Vanta.Button)
    Vanta.IconButton = Vanta.Button
    Vanta.Image = Styled(Vanta.Image)
    Vanta.Icon = Vanta.Image
    Vanta.Label = Styled(Vanta.Label)
    Vanta.Status = Styled(Vanta.Status)
    Vanta.Badge = Styled(Vanta.Badge)
    Vanta.Toggle = Styled(Vanta.Toggle)
    Vanta.Checkbox = Styled(Vanta.Checkbox)
    Vanta.Radio = Styled(Vanta.Radio)
    Vanta.Slider = Styled(Vanta.Slider)
    Vanta.RangeSlider = Styled(Vanta.RangeSlider)
    Vanta.Progress = Styled(Vanta.Progress)
    Vanta.Keybind = Styled(Vanta.Keybind)
    Vanta.Input = Styled(Vanta.Input)
    Vanta.Search = Styled(Vanta.Search)
    Vanta.Dropdown = Styled(Vanta.Dropdown)
    Vanta.ListBox = Styled(Vanta.ListBox)
    Vanta.Segmented = Styled(Vanta.Segmented)
    Vanta.ColorPicker = Styled(Vanta.ColorPicker)
end
--#endregion

--#region Runtime
do
    local function UpdateBlur(): ()
        local camera = workspace.CurrentCamera
        local size = math.clamp(Theme.Blur, 0, 56)
        if not camera or size == 0 then
            return
        end

        for _, window in Interface.Windows do
            if window.WasVisible and not window.Mini then
                local host = table.clone(Interface.Root)
                host.Object = camera
                local blur = Render.Node(host, "VantaBlur", "BlurEffect", { Size = size })
                if blur.Object.Parent ~= camera then
                    blur.Object.Parent = camera
                end
                return
            end
        end
    end

    local function InputBegan(input: InputObject, processed: boolean): ()
        local code = input.KeyCode
        local popup = Execution.Popup
        local binding = Execution.Binding
        local isPointer = input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch

        if input.UserInputType == Enum.UserInputType.Keyboard then
            if binding then
                if code ~= Key.Escape then
                    Utilities.Change(binding, binding.Data.State, code)
                end
                Execution.Binding = nil
                return
            end

            if popup then
                if code == Key.Escape then
                    Vanta.ClosePopup()
                elseif popup.Matches then
                    if code == Key.Up then
                        popup.Index -= 1
                    elseif code == Key.Down then
                        popup.Index += 1
                    elseif code == Key.Return and popup.Matches[popup.Index] then
                        Utilities.Navigate(popup.Window, popup.Matches[popup.Index])
                    end
                end
                return
            end

            if processed or Input:GetFocusedTextBox() then
                return
            end

            local handled = false
            local top = nil
            for _, window in Interface.Windows do
                if code == window.Key then
                    window.Open:Set(not window.Open:Get())
                    handled = true
                end
                if window.WasVisible and window.Search and (not top or top.Z < window.Z) then
                    top = window
                end
            end
            if top and code == Key.K and (Input:IsKeyDown(Key.LeftControl) or Input:IsKeyDown(Key.RightControl)) then
                Utilities.Search(top)
                return
            end

            if not handled then
                for node, toggle in Execution.Shortcuts do
                    if node.Data.State:Get() == code then
                        toggle:Set(not toggle:Get())
                        return
                    end
                end
            end
        elseif not popup and isPointer then
            local top = nil
            for _, window in Interface.Windows do
                local object = window.Node.Object
                local delta = Vector2.new(input.Position.X, input.Position.Y) - object.AbsolutePosition
                local inside = delta.X >= 0
                    and delta.Y >= 0
                    and delta.X < object.AbsoluteSize.X
                    and delta.Y < object.AbsoluteSize.Y
                if inside and object.Visible and (not top or top.Z < window.Z) then
                    top = window
                end
            end
            if top and top.Z ~= Execution.Z then
                Execution.Z += 1
                top.Z = Execution.Z
            end
        end
    end

    function Vanta.Shutdown(): ()
        if not Execution.Screen then
            return
        end

        for _, connection in Execution.Connections do
            connection:Disconnect()
        end
        Execution.Frame += 1
        Render.Clean()
        if Execution.WatermarkScreen then
            Execution.WatermarkScreen:Destroy()
        end
        Execution.Screen:Destroy()
        table.clear(Execution)
        table.clear(Interface)
        table.clear(States)
        table.clear(StateIds)
        Utilities.ClearConfig()
        table.clear(Notifications)
    end

    function Vanta.Step(): ()
        assert(Execution.Screen, "Start Vanta first")
        Execution.Frame += 1
        Execution.FrameTime = os.clock()
        Execution.Frames += 1
        local elapsed = Execution.FrameTime - Execution.Sample
        if elapsed >= 0.5 then
            Execution.Fps = math.round(Execution.Frames / elapsed)
            Execution.Frames = 0
            Execution.Sample = Execution.FrameTime
        end
        table.clear(Execution.Shortcuts)
        Interface.Windows = {}
        Interface.Tooltip = nil

        Execution.Draw()
        if not Execution.Screen then
            return
        end

        UpdateBlur()
        Render.Watermarks()

        local previous = Theme
        local overlay = Execution.Popup or Interface.Tooltip
        if overlay and (overlay.Danger or (overlay.Node and overlay.Node.Data.Danger)) then
            Theme = Utilities.DangerTheme(previous)
        end
        if overlay and overlay.Font then
            Theme = table.clone(Theme)
            Theme.Font, Theme.Bold = overlay.Font, overlay.Bold
        end
        Popup.Draw()
        Theme = previous
        Render.Notifications()
        Render.Clean()
    end



    function Vanta.Start(draw: Body, _options: Options?): ScreenGui
        Vanta.Shutdown()
        local options: Options = _options or {}
        Utilities.StartConfig(options)
        Execution.Started = os.clock()
        Execution.GameName = options.GameName or "Roblox"
        Execution.Frames = 0
        Execution.Sample = Execution.Started

        local screen = Instance.new("ScreenGui")
        screen.Name = options.Name or "Vanta"
        screen.ResetOnSpawn = false
        screen.DisplayOrder = options.DisplayOrder or 30
        screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screen.IgnoreGuiInset = options.IgnoreGuiInset ~= false
        Utilities.MountScreen(screen, options.Parent)

        Execution.Screen = screen
        Execution.Parent = options.Parent
        Execution.Watermarks = {}
        Execution.Draw = draw
        Execution.Frame, Execution.Serial, Execution.Z = 0, 0, 0
        Execution.Shortcuts = {}

        local root = Instance.new("Frame")
        root.Name = "Viewport"
        root.Size = Full
        root.BackgroundTransparency = 1
        root.Parent = screen
        Interface.Root = { Object = root, Path = "" }
        Interface.Windows = {}

        local connections = {
            Input.InputBegan:Connect(InputBegan),
            Input.InputChanged:Connect(function(input: InputObject): ()
                local drag = Execution.Drag
                if not drag then
                    return
                end

                local mouse = drag.Input.UserInputType == Enum.UserInputType.MouseButton1
                if input == drag.Input or (mouse and input.UserInputType == Enum.UserInputType.MouseMovement) then
                    drag.Move(Vector2.new(input.Position.X, input.Position.Y))
                end
            end),
            Input.InputEnded:Connect(function(input: InputObject): ()
                local drag = Execution.Drag
                if drag and drag.Input == input then
                    Execution.Drag = nil
                end
            end),
            screen.Destroying:Connect(function(): ()
                if Execution.Screen == screen then
                    Vanta.Shutdown()
                end
            end),
        }
        Execution.Connections = connections

        if not options.Manual then
            table.insert(connections, Services.Run.RenderStepped:Connect(function(): ()
                local previous = Theme
                local ok, message = xpcall(function(): boolean
                    Vanta.Step()
                    return true
                end, debug.traceback)

                if not ok then
                    Theme = previous
                    Vanta.Shutdown()
                    warn(`Vanta stopped: {message}`)
                end
            end))
        end

        return screen
    end
end
--#endregion

return Vanta
