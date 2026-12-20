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
export type Timing = { Debounce: number?, Throttle: number? }
export type TreeItem = {
    Id: string,
    Text: string?,
    Icon: (string | number)?,
    Open: boolean?,
    Disabled: boolean?,
    Tooltip: string?,
    Children: { TreeItem }?,
}

export type State<T> = {
    Get: (self: State<T>) -> T,
    Set: (self: State<T>, value: T) -> boolean,
    Subscribe: (self: State<T>, callback: (T) -> (), _timing: Timing?) -> Body,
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

    local Coordinates = { 0, 49, 98, 147, 196, 257, 306, 355, 404, 453, 514, 563, 612, 661, 710, 759, 771, 808, 820, 857, 869, 906, 918, 955, 967 }
    local Origins = {}
    -- Each letter indexes one coordinate shared across all nine sheets.
    for letter in ([[
QAAQQFFQQKKQSAQBBQASSFQGGQFSSKQLLQKSUASBQCCQBSAUUFSGQHHQGSFUUKSLQMMQLSKUWAUBSCQDDQCSBUAWWFUGSHQIIQHS
GUFWWKULSMQNNQMSLUKWYAWBUCSDQEEQDSCUBWAYYFWGUHSIQJJQISHUGWFYYKWLUMSNQOOQNSMULWKYYBWCUDSEESDUCWBYYGWH
UISJJSIUHWGYYLWMUNSOQPOSNUMWLYYCWDUEEUDWCYYHWIUJJUIWHYYMWNUOSPQROUNWMYYDWEEWDYYIWJJWIYYNWOUPSRQTOWNY
YEEYYJJYYOWPURSTQVOYYPWRUTSVQXYRWTUVSXYTWVUXYVWXYX
]]):gmatch("%u") do
        table.insert(Origins, Coordinates[string.byte(letter) - 64])
    end

    local function RegisterAtlas(asset: number, entries: string): ()
        local index = 1
        -- An uppercase prefix stores the number of characters shared with the previous name (A = 1).
        local previous = ""
        for token in entries:gmatch("%S+") do
            local prefix = string.byte(token) - 64
            local name = if prefix >= 1 and prefix <= 26 then previous:sub(1, prefix) .. token:sub(2) else token
            previous = name
            Icons[name] = { asset, Origins[index], Origins[index + 1] }
            index += 2
        end
    end

    RegisterAtlas(16898612629, [[
a-arrow-down Hup Blarge-small accessibility Btivity-square H air-vent Cplay alarm-check Glock-check Lminus
Loff Lplus K Fminus Fplus Fsmoke Bbum Bert-circle Foctagon Ftriangle Bign-center-horizontal Mvertical L
Fend-horizontal Jvertical Fhorizontal-distribute-center Ze-end Ze-start Qjustify-center Yend Ystart
Qspace-around Wbetween Fjustify Fleft Fright Fstart-horizontal Lvertical Fvertical-distribute-center Zend
Zstart Ojustify-center Wend Wstart Ospace-around Ubetween ambulance Bpersand Is anchor Bgry Bnoyed Btenna
Bvil aperture Bp-window-mac J Cle archive-restore Hx G Bea-chart Bmchair Brow-big-down-dash N Jleft-dash N
Jright-dash O Jup-dash L Fdown-0-1 K1-0 Ka-z Kcircle Kfrom-line Kleft-from-circle Psquare O Knarrow-wide
Kright-from-circle Qsquare P Ksquare Kto-dot Nline Kup Kwide-narrow Kz-a J Fleft-circle Kfrom-line Kright
Ksquare Kto-line J Fright-circle Lfrom-line Lleft Lsquare Lto-line K Fup-0-1 I1-0 Ia-z Icircle Idown
Ifrom-dot Nline Ileft-from-circle Nsquare M Inarrow-wide Iright-from-circle Osquare N Isquare Ito-line
Iwide-narrow Iz-a H Es-up-from-line asterisk at-sign Bom audio-lines Fwaveform award axe Bis-3d baby Bckpack
Bdge-alert Fcent Gheck Fdollar-sign Feuro Fhelp Findian-rupee Hfo Fjapanese-yen Fminus Fpercent Glus
Gound-sterling Frussian-ruble Fswiss-franc Fx E Bggage-claim Bn Cana Cknote Br-chart-2 J3 J4 Jbig
Jhorizontal-big T I Ccode Bseline Bth Ctery-charging Hfull Hlow Hmedium Hwarning G beaker Cn-off D Bd-double
Dsingle
    ]])
    RegisterAtlas(16898612819, [[
bed Bef Cr-off D Bll-dot Eelectric Eminus Eoff Eplus Ering D Btween-horizontal-end Sstart Hvertical-end
Qstart bike Bnary Bohazard Brd Btcoin blend Binds Bocks Buetooth-connected Joff Jsearching I bold Ct Bmb Bne
Bok-a Fudio Echeck Fopy Edashed Fown Eheadphones Hrt Eimage Ekey Elock Emarked Finus Eopen-check Jtext I
Eplus Etext Fype Eup-2 G Fser Ex D Dmark-check Iminus Iplus Ix H Cm-box Bt-message-square C Bx-select C Ces
braces Dkets Cin-circuit Gog E Bick-wall Cefcase-business Jmedical I Cng-to-front Bush bug-off Dplay C
Bilding-2 H Bs-front C cable-car E Bke-slice D Blculator Cendar-check-2 N Jlock Idays Ifold Iheart Iminus-2 N
Ioff Iplus-2 M Irange Isearch Ix-2 J H Bmera-off F Bndlestick-chart Dy-cane Foff E Cnabis Bptions-off H
Br-front Dtaxi-front C Cavan Crot Bse-lower Esensitive Eupper Csette-tape Ct Dle Bt cctv check-check Gircle-2
L Fsquare-2 L E Cf-hat Crry Cvron-down-circle Msquare L Hfirst Hlast Ieft-circle Msquare L Hright-circle
Nsquare M Hup-circle Ksquare J Gs-down-up M Ileft-right M Iright-left N Iup-down K Brome Burch cigarette-off
I Brcle-alert Hrrow-down Mleft Mout-down-left Vright Qup-left Tright Mright Mup Gcheck-big L Jvron-down Oleft
Oright
    ]])
    RegisterAtlas(16898613044, [[
circle-chevron-up Gdashed Hivide Hollar-sign It-dashed J Gellipsis Hqual Gfading-plus Ggauge Ghelp Gminus
Goff Gparking-off N Iuse Hercent Hlay Ius Hower Gslash-2 L Htop Guser-round K Gx F Duit-board Btrus
clapperboard Bipboard-check Kopy Jedit Jlist Jminus Jpaste Ken-line M Klus Jsignature Jtype Jx I Bock-1 G0 G1
G2 F2 F3 F4 F5 F6 F7 F8 F9 E Cud-cog Fdownload Grizzle Ffog Fhail Flightning Fmoon-rain J Foff Frain-wind J
Fsnow Gun-rain I Fupload E Ey Cver Bub code-2 Exml D Dpen Dsandbox Bffee Bg Bins Blumns-2 H3 H4 G Bmbine
Cmand Cpass Donent Duter Bncierge-bell Ce Cstruction Ctact-2 Hround G Einer Drast Bokie Eng-pot Bpy-check
Eminus Eplus Eslash Ex D Dleft Dright Brner-down-left Lright Gleft-down Lup Gright-down Mup Gup-left Jright
cpu creative-commons Cdit-card Boissant Cp Css Ehair Cwn cuboid Bp-soda Brrency cylinder database-backup Izap
H delete Bssert diameter Dond-percent G Bce-1 E2 E3 E4 E5 E6 Ds Bff Bsc-2 E3 Ealbum D Bvide-circle Gsquare F
dna-off C dock Bg Bllar-sign Bnut Bor-closed Eopen Bt Bwnload-cloud H drafting-compass Cma Bibbble Cll Boplet
Gs Bum Dstick dumbbell ear-off C
    ]])
    RegisterAtlas(16898613353, [[
earth-lock E eclipse egg-fried Doff C ellipsis-vertical H equal-not E eraser euro expand Bternal-link eye-off
C facebook Ctory Bn Bst-forward feather Bnce Brris-wheel figma Ble-archive Fudio-2 J Fxis-3d Ebadge-2 J
Gr-chart-2 N Fox Echeck-2 J Flock Fode-2 I Gg Ediff Ggit Fown Eedit Eheart Eimage Fnput Ejson-2 I Ekey-2 H
Eline-chart Fock-2 I Eminus-2 J Fusic Eoutput Epen-line H Fie-chart Flus-2 I Equestion Escan Fearch-2 K
Fignature Fliders Fpreadsheet Ftack Fymlink Eterminal Gxt Fype-2 I Eup Evideo-2 J Folume-2 K Ewarning Ex-2 F
D Ds Cm Cter-x F Bngerprint Bre-extinguisher Bsh-off Esymbol D flag-off Etriangle-left Nright D Cme-kindling
E Cshlight-off J Dk-conical-off M Fround Bip-horizontal-2 O Evertical-2 M Bower-2 F focus Bld-horizontal
Evertical Der-archive Gcheck Hlock Jsed Hog Gdot Iwn Gedit Ggit-2 J Gheart Ginput Gkanban Hey Glock Gminus
Gopen-dot K Hutput Gpen Hlus Groot Gsearch-2 M Hymlink Inc Gtree Gup Gx F Fs Botprints Brklift Cm-input Cward
frame Er Bown fuel Bllscreen Bnction-square gallery-horizontal-end R Hthumbnails Hvertical-end P Bmepad-2 G
Bntt-chart-square K Buge-circle E Bvel gem ghost gift Bt-branch-plus J Dcommit-horizontal Kvertical
Gpare-arrows K
    ]])
    RegisterAtlas(16898613509, [[
git-fork Dgraph Dmerge Dpull-request-arrow Qclosed Rreate-arrow W Qdraft P Chub Clab glass-water Ees Bobe-2
Flock E goal grab Cduation-cap Cpe Bid-2x2 E3x3 Cp-horizontal Evertical D Boup guitar ham Cmer Bnd-coins
Eheart Glping Emetal Eplatter D Dshake Brd-drive-download Kupload J Ehat Bsh Bze hdmi-port heading-1 H2 H3 H4
H5 H6 G Dphones Dset Crt-crack Fhandshake Foff Fpulse E Cter Blp-circle Ding-hand Bxagon highlighter Bstory
home Bp-off C Bspital Btel Burglass ice-cream-2 Jbowl Jcone I image-down Fminus Foff Fplus Fup E Es Bport
inbox Bdent-decrease Gincrease F Cian-rupee Bfinity Co Bspection-panel Ctagram italic Beration-ccw Kw
japanese-yen joystick kanban-square-dashed M F key-round Dsquare C Cboard-music H lamp-ceiling Edesk Efloor
Ewall-down Jup D Bnd-plot Dmark Cguages Bptop-2 Gminimal F Bsso-select E Bugh Byers-2 G3 F Cout-dashboard
Ggrid Glist Gpanel-left Mtop Gtemplate F leaf Dy-green library-big Hsquare G Bfe-buoy Bgature Chtbulb-off I
Bne-chart Ck-2-off F D Dedin Bst-checks Follapse Eend Efilter Eminus Fusic Eordered Eplus Erestart Estart
Etodo Free Evideo Ex D loader-2 Gcircle F Bcate-fixed Goff F Ck-keyhole-open L Eopen D Bg-in Dout Bllipop
luggage m-square magnet Bil-check Eminus
    ]])
    RegisterAtlas(16898613613, [[
mail-open Eplus Equestion Esearch Ewarning Ex D Dbox Ds Bp-pin-off G Gned C Brtini Bximize-2 H medal
Bgaphone-off I Bh Bmory-stick Bnu-square D Brge Bssage-circle-code Odashed Oheart Omore Ooff Oplus Oquestion
Oreply Owarning Ox N Hsquare-code Odashed Piff Pot Oheart Omore Ooff Oplus Oquote Oreply Oshare Otext
Owarning Ox N Gs-square mic-2 Doff Dvocal C Croscope Ewave Blestone Ck-off D Bnimize-2 H Cus-circle Fsquare E
monitor-check Hdot Jwn Hoff Hpause Ilay Hsmartphone Ipeaker Itop Hup Hx G Bon-star D Bre-horizontal Evertical
Buntain-snow H Cse-pointer-2 Nclick Nsquare-dashed T M E Bve-3d Ediagonal-2 M Fown-left Jright I Ehorizontal
Eleft Eright Eup-left Hright G Evertical D music-2 F3 F4 E navigation-2-off L Koff J network Bwspaper nfc
notebook-pen Itabs Jext H Dpad-text-dashed L nut-off C octagon-alert Hpause Hx G option orbit outdent
package-2 Hcheck Hminus Hopen Hplus Hsearch Hx G Bint-bucket Froller Ebrush-2 J Blette Cmtree
Bnel-bottom-close Mdashed Minactive Mopen L Fleft-close Kdashed Kinactive Kopen J Fright-close Ldashed
Linactive Lopen K Ftop-close Jdashed Jinactive Jopen I Es-left-bottom Gright-bottom Gtop-left Bperclip
Brentheses Cking-circle-off N Hmeter Hsquare-off N Cty-popper Buse-circle
    ]])
    RegisterAtlas(16898613699, [[
pause-octagon E Bw-print pc-case pen-line Dsquare Dtool C Ccil-line Gruler F Ctagon Brcent-circle Hdiamond
Hsquare G Cson-standing phone-call Fforwarded Fincoming Fmissed Foff Gutgoing E pi-square B Bano Bckaxe
Cture-in-picture-2 R Be-chart Bggy-bank Blcrow-square G Cl Bn-off C Bpette Bzza plane-landing Ftakeoff E
Cy-circle Esquare D Bug-2 Ezap-2 H D Cs-circle Esquare D pocket-knife F Bdcast Binter-off G Bpcorn Csicle
Bund-sterling Bwer-circle Foff Fsquare E presentation Binter Bojector Cportions puzzle pyramid qr-code quote
rabbit Bdar Ciation Dcal Do-receiver Ftower E Dus Bil-symbol Cnbow Bt Cio receipt-cent Heuro Hindian-rupee
Hjapanese-yen Hpound-sterling Hrussian-ruble Hswiss-franc Htext G Ctangle-ellipsis Jhorizontal Jvertical
Cycle Bdo-2 Edot D Bfresh-ccw-dot K Iw-off J Digerator Bgex Bmove-formatting Bpeat-1 G2 F Clace-all G Dy-all
E Bwind ribbon rocket Ding-chair Bller-coaster Btate-3d Gccw-square J Hw-square I Bute-off E Er Bws-2 E3 E4 D
rss ruler Bssian-ruble sailboat Blad Bndwich Btellite-dish I Bve-all D scale-3d E Ding Cn-barcode Eeye Eface
Eline Esearch Etext D Ctter-chart Bhool-2 F Bissors-line-dashed Isquare-dashed-bottom O H Breen-share-off L
Coll-text F search-check Hode Gslash Gx F Bnd-horizontal Eto-back D Bparator-horizontal Jvertical Brver-cog
Hrash Goff
    ]])
    RegisterAtlas(16898613777, [[
server Bttings-2 H shapes Cre-2 E Beet Cll Bield-alert Gban Gcheck Gellipsis Ghalf Gminus Goff Gplus
Gquestion Gx F Cp-wheel D Crt Bopping-bag Ksket Icart Cvel Cwer-head Brink Cub Buffle sigma-square E
Cnal-high Glow Gmedium Gzero F Dpost-big H Bren skip-back Eforward Bull slack Csh Bice Cders-horizontal
Hvertical G smartphone-charging Knfc J Bile-plus E snail Bowflake sofa Bup space Cde Crkle Gs Beaker Cech
Cll-check-2 K Bline Dt-square-horizontal Mvertical E Bray-can Cout square-activity Hrrow-down-left Rright Q
Mleft Mout-down-left Vright Qup-left Tright Mright Mup-left Pright O Hsterisk Gbottom-dashed-scissors
Gcheck-big L Jvron-down Oleft Oright Oup Hode Gdashed-bottom-code T Nkanban Nmouse-pointer Hivide Hot Gequal
Gfunction Ggantt-chart Gkanban Glibrary Gm Henu Hinus House-pointer Gparking-off N Hen Ircent Hi Ilcrow Hlay
Ius Hower Gradical Gscissors Higma Hlash Hplit-horizontal Mvertical Htack Gterminal Guser-round K Gx F Circle
Erel stamp Cr-half Eoff D Bep-back Eforward Cthoscope Bicker Ey-note Bop-circle Cre Bretch-horizontal
Hvertical Cikethrough subscript Ctitles Bn-dim Dmedium Eoon Dsnow C Crise Cset Bperscript swatch-book
Biss-franc Ctch-camera Bord Es syringe table-2 Fcells-merge Lsplit Golumns-split Fproperties Frows-split E
Et-smartphone F Fs Bg Cs Blly-1
    ]])
    RegisterAtlas(16898613869, [[
tally-2 F3 F4 F5 Bngent Brget telescope Bnt-tree D Brminal-square H Bst-tube-2 Jdiagonal I Is
Bxt-cursor-input K Equote Esearch Glect D theater Crmometer-snowflake Mun K Bumbs-down Gup ticket-check
Gminus Gpercent Hlus Gslash Gx F Bmer-off Freset E toggle-left Gright Brnado Cus Buchpad-off H Bwer-control
By-brick tractor Cffic-cone Cin-front-tunnel K Ftrack Cm-front Csh-2 E Bee-deciduous Epalm Fine Ds Cllo
Cnding-down Iup Biangle-alert Iright H Bophy Buck turtle tv-2 B twitch Dter type umbrella-off H underline
Co-2 Edot D Bfold-horizontal Gvertical Bgroup Biversity Blink-2 F Cock-keyhole F Bplug upload-cloud F usb
Ber-2 Echeck-2 J Fircle-2 K Fog-2 H Eminus-2 J Eplus-2 I Eround-check Log Kminus Kplus Ksearch Kx J Esearch
Fquare-2 K Ex-2 F D Ds-2 Fround E utensils-crossed H Bility-pole variable Bult vegan Bnetian-mask vibrate-off
G Bdeo-off E Etape Bew voicemail Blume-1 G2 Gx F Bte wallet-2 Gcards Gminimal F Dpaper Bnd-2 Esparkles D
Brehouse Bshing-machine Btch Bves Bypoints webcam Chook-off G Bight wheat-off E Bole-word wifi-off D Bnd
Ce-off D workflow Cm wrap-text Bench x-circle Boctagon Bsquare x youtube zap-off C zoom-in Eout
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

--#region Lifecycle
local Lifecycle = {}
do
    type Callback = (...any) -> ...any
    local listeners: { [string]: { [Callback]: boolean } } = {}
    local timers: { [thread]: boolean } = {}

    local function listen(event: string, callback: Callback): Body
        local group = listeners[event] or {}
        listeners[event] = group
        group[callback] = true
        return function(): ()
            group[callback] = nil
        end
    end

    function Lifecycle.Emit(event: string, ...: any): ()
        local group = listeners[event]
        if not group then
            return
        end

        for callback in table.clone(group) do
            if group[callback] then
                local ok, message = pcall(callback, ...)
                if not ok then
                    warn(`Vanta {event}: {message}`)
                end
            end
        end
    end

    function Lifecycle.Clear(): ()
        for _, group in listeners do
            table.clear(group)
        end
        table.clear(listeners)
        for timer in timers do
            task.cancel(timer)
        end
        table.clear(timers)
    end

    function Lifecycle.Timed<T>(callback: (T) -> (), timing: Timing): ((T) -> (), Body)
        local debounce = math.max(0, timing.Debounce or 0)
        local throttle = math.max(0, timing.Throttle or 0)
        local nextTime = 0
        local pending: thread? = nil
        local function cancel(): ()
            local timer = pending
            if timer and timers[timer] then
                timers[timer] = nil
                task.cancel(timer)
            end
            pending = nil
        end

        local function update(value: T): ()
            cancel()
            local delay = math.max(debounce, nextTime - os.clock())
            local function deliver(): ()
                if pending then
                    timers[pending] = nil
                    pending = nil
                end
                nextTime = os.clock() + throttle
                callback(value)
            end
            if delay <= 0 then
                deliver()
            else
                local timer = task.delay(delay, deliver)
                pending = timer
                timers[timer] = true
            end
        end
        return update, cancel
    end

    function Vanta.OnReady(callback: Body): Body
        if Execution.Ready then
            local ok, message = pcall(callback :: Callback)
            if not ok then
                warn(`Vanta Ready: {message}`)
            end
            return function(): () end
        end
        return listen("Ready", callback)
    end

    function Vanta.OnUnload(callback: Body): Body
        return listen("Unload", callback)
    end

    function Vanta.OnVisibilityChanged(callback: (boolean, string) -> ()): Body
        return listen("Visibility", callback)
    end

    function Vanta.OnConfigLoaded(callback: (string) -> ()): Body
        return listen("Config", callback)
    end

    function Vanta.OnThemeChanged(callback: (Options) -> ()): Body
        return listen("Theme", callback)
    end
end
--#endregion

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
        local changed = false
        for key, value in values do
            if Theme[key] ~= value then
                Theme[key] = value
                changed = true
            end
        end
        if changed then
            Lifecycle.Emit("Theme", table.clone(values))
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
        for key, value in values do
            Theme[key] = value
        end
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
            Subscribe = function(self: State<T>, callback: (T) -> (), _timing: Timing?): Body
                local listener = callback
                local cancel: Body? = nil
                if _timing then
                    listener, cancel = Lifecycle.Timed(callback, _timing)
                end
                listeners[listener] = true
                return function(): ()
                    listeners[listener] = nil
                    if cancel then
                        cancel()
                    end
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
        if data.Debounce or data.Throttle or data.Due then
            local now = Execution.FrameTime
            if data.Changed then
                data.Due = math.max(now + (data.Debounce or 0), data.NextChange or 0)
            end
            data.Changed = data.Due ~= nil and now >= data.Due
            if data.Changed then
                data.Due = nil
                data.NextChange = now + (data.Throttle or 0)
            end
        end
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
        node.Props[key] = value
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
            if parent.Data and parent.Data.Decoration then
                node.Data.Decoration = parent.Data.Decoration
                node.Data.Decoration[node] = true
            end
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
        -- Snapshot before destroying any ancestor, then restore after automatic canvas layout.
        for node, offsets in Execution.ScrollFrames do
            local data = node.Data
            local frame = node.Object
            if node.Frame ~= Execution.Frame then
                local position = data.Restore or frame.CanvasPosition
                offsets[node.Path] = if position ~= Vector2.zero then position else nil
                Execution.ScrollFrames[node] = nil
            elseif data.Restore then
                local target = data.Restore
                frame.CanvasPosition = target
                if (frame.CanvasPosition - target).Magnitude < 1 or Execution.FrameTime >= data.RestoreUntil then
                    data.Restore = nil
                end
            end
        end

        -- Release external resources before an ancestor can destroy the component's frame.
        for node, dispose in Execution.Disposers do
            if node.Frame ~= Execution.Frame then
                Execution.Disposers[node] = nil
                local ok, message = pcall(dispose)
                if not ok then
                    warn(`Vanta cleanup failed at {node.Path}: {message}`)
                end
            end
        end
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
                if node.Data.Decoration then
                    node.Data.Decoration[node] = nil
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
        if node.Data.Hover and not options.Disabled and options.Tooltip and os.clock() - node.Data.Since > 0.38 then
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
            local fade = if _selected then 0 elseif node.Data.Hover or node.Data.Pressed then 0.1 else 0.28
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
        local window = Interface.Window
        if window and not Execution.ScrollFrames[node] then
            window.Offsets = window.Offsets or {}
            Execution.ScrollFrames[node] = window.Offsets
            node.Data.Restore = window.Offsets[node.Path]
            node.Data.RestoreUntil = Execution.FrameTime + 0.5
            window.Offsets[node.Path] = nil
        end

        Render.Set(node, "CanvasSize", Offset(0, 0))
        Render.Set(node, "ScrollBarThickness", 3)
        Render.Set(node, "ScrollBarImageColor3", Theme.Secondary)
        Render.Set(node, "AutomaticCanvasSize", if _horizontal then Enum.AutomaticSize.X else Enum.AutomaticSize.Y)
        Render.Set(node, "ScrollingDirection", if _horizontal then Enum.ScrollingDirection.X else Enum.ScrollingDirection.Y)
    end

    function Render.Scope(node: Node, body: Body): ()
        local previous = Interface.Parent
        local disabled = Interface.Disabled
        Interface.Parent = node
        Interface.Disabled = disabled or node.Data.Disabled
        body()
        Interface.Parent = previous
        Interface.Disabled = disabled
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
        if not options.Hidden then
            data.Order += 1
        end
        local count = data.Columns or 1
        local share = 1 / count
        if data.Weights then
            local total = 0
            for _, weight in data.Weights do
                total += weight
            end
            share = data.Weights[math.max(1, data.Order)] / total
        end
        local width = options.Width or data.ItemWidth or UDim.new(share, -data.Gap * (count - 1) * share)
        if type(width) == "number" then
            width = UDim.new(0, width)
        end
        local size = options.Height or height
        local order = options.Order or data.Order
        local host = parent
        if options.Description and kind ~= "Section" and kind ~= "Tree" and kind ~= "Banner" then
            host = Render.Node(parent, "Description:" .. kind .. ":" .. id, "Frame", {
                Size = UDim2.new(width, UDim.new(0, 0)),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = order,
                Visible = not options.Hidden,
            })
            Render.Layout(host, { Gap = 2 })
            local hint = Render.Text(host, "Hint", options.Description, Offset(0, 0), Rect(1, 0, 0, 16), {
                Color = Theme.Secondary,
                Size = 13,
                Wrap = true,
            })
            Render.Set(hint, "AutomaticSize", Enum.AutomaticSize.Y)
            Render.Set(hint, "LayoutOrder", 1)
            width = UDim.new(1, 0)
            order = 0
        end
        local node = Render.Node(parent, kind .. ":" .. id, _class or "Frame", {
            Size = UDim2.new(width, if typeof(size) == "UDim" then size else UDim.new(0, size)),
            LayoutOrder = order,
            Visible = not options.Hidden,
            AutomaticSize = if size == 0 then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
            Interactable = not options.Disabled,
        })
        if host ~= parent or node.Data.Described then
            node.Data.Described = host ~= parent
            if node.Object.Parent ~= host.Object then
                node.Object.Parent = host.Object
            end
        end
        node.Data.Debounce, node.Data.Throttle = options.Debounce, options.Throttle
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
        local layout = options
        local columns = options.Columns
        local adaptive = Interface.Window and Interface.Window.Responsive
        local threshold = options.Breakpoint or (adaptive and columns and columns * 172)
        if threshold and node.Object.AbsoluteSize.X < threshold then
            layout = table.clone(options)
            layout.Columns, layout.Weights, layout.Direction = nil, nil, nil
        end
        Render.Layout(node, layout)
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

--#region Embedded Components
do
    type Update = (Frame, Options, Options) -> ()

    function Vanta.Custom(id: string, options: Options, _update: Update?): Result
        local node = Render.Item(id, "Custom", options, 100)
        local data = node.Data
        if not data.Context then
            Render.Set(node, "ClipsDescendants", true)
            local context = {}
            if options.Mount then
                local dispose = options.Mount(node.Object, context, options)
                assert(dispose == nil or type(dispose) == "function", "Mount must return a cleanup function or nil")
                Execution.Disposers[node] = dispose
            end
            data.Context = context
        end
        if _update then
            _update(node.Object, data.Context, options)
        end
        return Utilities.Result(node, data.Context)
    end

    local function Scene(world: Node, source: Instance?): (Vector3, number)
        world.Object:ClearAllChildren()
        if not source then
            return Vector3.zero, 1
        end

        assert(source:IsA("Model") or source:IsA("BasePart"), "Viewport expects a Model or BasePart")
        local copy: Instance = assert(source:Clone(), "Viewport source must be Archivable")
        for _, child in copy:GetDescendants() do
            if child:IsA("LuaSourceContainer") then
                child:Destroy()
            end
        end
        copy.Parent = world.Object
        local frame, size = world.Object:GetBoundingBox()
        return frame.Position, math.max(0.01, size.Magnitude / 2)
    end

    function Vanta.Viewport(id: string, options: Options): Result
        local node = Render.Item(id, "Viewport", options, 200, "ViewportFrame")
        local data = node.Data
        local world = Render.Node(node, "World", "WorldModel", {})
        local fov = math.clamp(options.FOV or 35, 1, 120)
        local camera = Render.Node(node, "Camera", "Camera", { FieldOfView = fov })
        Render.Set(node, "CurrentCamera", camera.Object)
        Render.Set(node, "Ambient", options.Ambient or Color3.fromRGB(85, 85, 98))
        Render.Set(node, "LightColor", options.LightColor or White)
        Render.Set(node, "LightDirection", options.LightDirection or Vector3.new(0.35, -1, -0.55))
        Render.Paint(node, options.Color or Theme.Input, Theme.Radius, Theme.Border)
        if not data.Center or data.Source ~= options.Model or data.Revision ~= options.Revision then
            data.Center, data.Radius = Scene(world, options.Model)
            data.Source, data.Revision = options.Model, options.Revision
            data.Yaw, data.Pitch = 0, 0
        end

        local draggable = options.Drag ~= false and not options.Disabled and not options.Camera
        Render.Set(node, "Active", draggable)
        Render.Drag(node, function(origin: Vector2): (Vector2) -> ()
            local yaw, pitch = data.Yaw, data.Pitch
            return function(cursor: Vector2): ()
                if node.Object.Active then
                    data.Yaw = yaw - (cursor.X - origin.X) * 0.012
                    data.Pitch = pitch + (cursor.Y - origin.Y) * 0.012
                end
            end
        end)
        local now = Execution.FrameTime
        local dt = math.clamp(now - (data.Last or now), 0, 0.1)
        data.Last = now
        if options.Camera then
            Render.Set(camera, "CFrame", options.Camera)
        else
            if Theme.Animate and options.Rotate and not options.Disabled and not (Execution.Drag and Execution.Drag.Node == node) then
                local speed = if options.Rotate == true then 24 else options.Rotate
                data.Yaw += math.rad(speed) * dt
            end
            local size = node.Object.AbsoluteSize
            local aspect = math.clamp(size.X / math.max(1, size.Y), 0.01, 1)
            local angle = math.atan(math.tan(math.rad(fov / 2)) * aspect)
            local distance = data.Radius * 1.08 / math.sin(angle) / math.max(0.01, options.Zoom or 1)
            local pitch = math.clamp(math.rad(options.Pitch or 15) + data.Pitch, -1.5, 1.5)
            local yaw = math.rad(options.Yaw or 30) + data.Yaw
            local orbit = CFrame.fromOrientation(-pitch, yaw, 0)
            Render.Set(camera, "CFrame", CFrame.new(data.Center) * orbit * CFrame.new(0, 0, distance))
        end
        return Utilities.Result(node, world.Object)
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
        local data = node.Data
        local now = Execution.FrameTime
        local active = not Interface.Page or Interface.Page.Props.Interactable
        if options.Timer or options.Cooldown then
            local timer = math.max(0, options.Timer or 0)
            if data.Timer ~= timer then
                data.Timer = timer
                data.Unlock = nil
            end
            if active and not data.Unlock then
                data.Unlock = now + timer
            end
            local deadline = math.max(data.Unlock or now + timer, Execution.Cooldowns[node.Path] or 0)
            local remaining = math.ceil(deadline - now)
            if remaining > 0 then
                style.Disabled = true
                style.Text = if style.Text then `{style.Text} ({remaining}s)` else `{remaining}s`
                style.Icon = nil
            end
        else
            data.Timer = nil
        end
        if data.ArmedUntil and (style.Disabled or not active or not options.DoubleClick or now > data.ArmedUntil) then
            data.ArmedUntil = nil
        end
        if data.ArmedUntil then
            style.Text = options.ConfirmText or "Click Again"
            style.Icon = nil
        end
        if options.Primary then
            style.Bold = true
        end
        local press = VisualTweens.Press(node)
        -- Animate only the backing plate so text never reflows during a press.
        local surface = Render.Box(node, "Surface", Offset(2 * press, 2 * press), Rect(1, -4 * press, 1, -2 * press))
        Render.Set(surface, "ZIndex", 0)
        Render.Action(node, style, function(): ()
            local time = os.clock()
            if options.DoubleClick and (not data.ArmedUntil or time > data.ArmedUntil) then
                data.ArmedUntil = time + (options.DoubleClickTime or 0.45)
                data.Clicked = false
                return
            end

            data.ArmedUntil = nil
            if options.Cooldown and options.Cooldown > 0 then
                Execution.Cooldowns[node.Path] = time + options.Cooldown
                data.Disabled = true
            end
        end, options.Selected or options.Primary, surface)
        local color = if style.Disabled then Theme.Secondary else options.TextColor or Theme.Text
        if style.Icon and not style.Text then
            local size = Theme.IconSize
            Render.Image(node, "Symbol", style.Icon, Rect(0.5, -size / 2, 0.5, -size / 2), Offset(size, size), color)
        else
            style.Align = Enum.TextXAlignment.Center
            local caption = Render.Text(
                node,
                "Centered",
                style.Text or "",
                if style.Icon then Rect(0.5, (Theme.IconSize + 8) / 2, 0, 0) else Offset(0, 0),
                Rect(1, if style.Icon then -Theme.IconSize - 16 else 0, 1, 0),
                { Bold = style.Bold, Align = style.Align, Color = color }
            )
            Render.Set(caption, "AnchorPoint", if style.Icon then Vector2.new(0.5, 0) else Vector2.zero)
            if style.Icon then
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
            local rate = math.clamp(options.EffectFPS or (Interface.Window and Interface.Window.EffectFPS) or 24, 1, 60)
            local elapsed = math.floor((Execution.FrameTime - Execution.Started) * rate) / rate
            local phase = if animated then elapsed * math.pi / Theme.Sweep else 0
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
            { Size = 17, Color = Theme.Secondary:Lerp(Theme.Text, 0.12) }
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
    local flags: Options = {}

    function Utilities.Matches(condition: any): boolean
        if type(condition) == "function" then
            return condition() == true
        elseif type(condition) ~= "table" then
            return condition == true
        elseif type(condition.Get) == "function" then
            return condition:Get() == true
        end

        for key, expected in condition do
            local state = flags[key] or States[key]
            if not state or state:Get() ~= expected then
                return false
            end
        end
        return true
    end

    function Utilities.TrackFlag(key: string, state: any): ()
        flags[key] = state
    end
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
        elseif binding.Kind == "TreeView" then
            assert(raw == "" or options.Keys[raw], "Unknown tree item")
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

    local AccountsFile = "autoload.accounts.json"
    local Assignments: { [string]: string } = {}
    local Priority = { "UserId", "Username", "DisplayName", "Global" }
    Config.AutoloadMode = ""

    function Utilities.Account(mode: string): string
        local player = Services.Players.LocalPlayer
        if not player then
            return ""
        elseif mode == "UserId" then
            return tostring(player.UserId)
        elseif mode == "Username" then
            return player.Name
        elseif mode == "DisplayName" then
            return player.DisplayName
        end
        return ""
    end

    local function Target(mode: string, _value: (string | number)?): string?
        if mode == "Global" then
            return "Global"
        end

        local value = if _value == nil then Utilities.Account(mode) else tostring(_value)
        value = value:match("^%s*(.-)%s*$") or ""
        if mode == "UserId" then
            if not value:match("^%-?%d+$") or #value > 16 then
                return nil
            end
            value = value:gsub("^(%-?)0+(%d)", "%1%2")
        elseif mode == "Username" then
            value = value:gsub("^@", ""):lower()
            if not value:match("^[%w_]+$") or #value > 20 then
                return nil
            end
        elseif mode ~= "DisplayName" or value == "" or #value > 128 or value:find("%c") then
            return nil
        end
        return mode .. ":" .. value
    end

    local function ReadAccounts(): { [string]: string }
        local raw = Files.Read(AccountsFile)
        local accounts: { [string]: string } = {}
        if raw then
            local data = Services.Http:JSONDecode(raw)
            assert(type(data) == "table", "Invalid autoload assignments")
            for key, name in data do
                assert(type(key) == "string" and key ~= "Global" and Files.Valid(name), "Invalid account assignment")
                accounts[key] = name
            end
        end
        return accounts
    end

    local function WriteAccounts(accounts: { [string]: string }): ()
        Files.Write(AccountsFile, if next(accounts) then Services.Http:JSONEncode(accounts) else nil)
    end

    local function Assign(key: string, name: string?): ()
        if key == "Global" then
            Files.Write("autoload.txt", name)
            return
        end
        local accounts = ReadAccounts()
        if name then
            accounts[key] = name
        else
            accounts[key] = nil
        end
        WriteAccounts(accounts)
    end

    function Config.GetAutoload(mode: string, _value: (string | number)?): string
        local key = Target(mode, _value)
        return if key then Assignments[key] or "" else ""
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
            local accounts = ReadAccounts()
            accounts.Global = Files.Read("autoload.txt") or ""
            for key, profile in accounts do
                if not table.find(names, profile) then
                    accounts[key] = nil
                end
            end
            Assignments = accounts
            Config.Names = names
            Config.Autoload, Config.AutoloadMode = "", ""
            for _, mode in Priority do
                local profile = Config.GetAutoload(mode)
                if profile ~= "" then
                    Config.Autoload, Config.AutoloadMode = profile, mode
                    break
                end
            end
        end)
        return ok, if ok then nil else tostring(err)
    end

    local function Update(name: string, action: string, _target: string?): (boolean, string?)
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
                local accounts = ReadAccounts()
                local changed = false
                for key, profile in accounts do
                    if profile == name then
                        accounts[key] = nil
                        changed = true
                    end
                end
                if changed then
                    WriteAccounts(accounts)
                end
                if Files.Read("autoload.txt") == name then
                    Files.Write("autoload.txt", nil)
                end
                Files.Write(file, nil)
            elseif action == "Autoload" then
                Assign(assert(_target), name)
            else
                Files.Write(file, Config.Export())
                if _target then
                    local assigned, reason = Utilities.Try(function(): ()
                        Assign(_target, name)
                    end)
                    if not assigned then
                        Files.Write(file, existing)
                        error(reason)
                    end
                end
            end
        end)
        if not ok then
            return false, tostring(err)
        end
        return Config.Refresh()
    end

    function Config.Save(name: string, _overwrite: boolean?, _mode: string?, _value: (string | number)?): (boolean, string?)
        local target = if _mode then Target(_mode, _value) else nil
        if _mode and not target then
            return false, "Invalid autoload target"
        end
        return Update(name, if _overwrite then "Overwrite" else "Create", target)
    end

    function Config.Load(name: string): (boolean, string?)
        local ok, message = Update(name, "Load")
        if ok then
            Lifecycle.Emit("Config", name)
        end
        return ok, message
    end

    function Config.Delete(name: string): (boolean, string?)
        return Update(name, "Delete")
    end

    function Config.SetAutoload(_name: string?, _mode: string?, _value: (string | number)?): (boolean, string?)
        local target = Target(_mode or "Global", _value)
        if not target then
            return false, "Invalid autoload target"
        end
        if _name then
            return Update(_name, "Autoload", target)
        end

        local ok, err = Utilities.Try(function(): ()
            Assign(target, nil)
        end)
        if not ok then
            return false, tostring(err)
        end
        return Config.Refresh()
    end

    function Utilities.ClearConfig(): ()
        table.clear(Bindings)
        table.clear(flags)
        table.clear(Pending)
        table.clear(Assignments)
        Config.AutoloadMode = ""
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
        if options.Flag and not Interface.Floating then
            Utilities.TrackFlag(options.Flag, state)
        end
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
        local window = Interface.Window
        local locked = options.Disabled or Interface.SkipIndex or (window and window.Disabled)
        if options.Toggle and not locked then
            Execution.Shortcuts[node.Path] = { Key = state, Toggle = options.Toggle, Window = Interface.Window }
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

    function Render.Hud(node: Node, _anchor: Node?): ()
        local host = Interface.Root.Object
        if not Execution.Screen.Enabled and not (_anchor and _anchor.Object:IsDescendantOf(host)) then
            Execution.HudFrame = Execution.Frame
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
                local width = math.min(math.clamp(#tip.Text * 7 + 22, 70, 330), math.max(40, root.Object.AbsoluteSize.X))
                local box = Render.Node(root, "Tooltip", "Frame", { Interactable = false })
                Render.Hud(box, tip.Node)
                Render.Set(box, "ZIndex", 100002)
                Render.Paint(box, Theme.Input, Theme.Radius, Theme.Border)
                local label = Render.Text(box, "Text", tip.Text, Offset(9, 6), Offset(width - 18, 20), {
                    Wrap = true,
                    Measure = true,
                })
                local size = Vector2.new(width, label.Object.Size.Y.Offset + 12)
                local point = Popup.Position(tip.Node, size)
                Render.Set(box, "Position", Offset(point.X, point.Y))
                Render.Set(box, "Size", Offset(size.X, size.Y))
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
        Render.Hud(blocker, anchor)
        Render.Hud(panel, anchor)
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
        local narrow = not sub and window.Narrow
        Render.Caption(button, {
            Text = options.Text or id,
            Icon = if narrow then nil else options.Icon,
            Disabled = options.Disabled,
            Bold = options.Bold ~= false,
            Size = if narrow then 13 elseif compact then Theme.TextSize - 1 else Theme.TextSize + (if sub then 0 else 1),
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

        if expansion == 0 then
            local row = Render.Box(bar, "CompactTitle", Offset(14, 0), Rect(1, -94, 1, 0))
            Render.Set(row, "ClipsDescendants", true)
            local x = 0
            if logo then
                Render.Image(row, "Logo", logo, Offset(0, 10), Offset(28, 28), options.LogoColor or White)
                x = 36
            end
            if hasTitle then
                local title = Render.Text(row, "Name", name, Offset(x, 0), Rect(1, -x, 1, 0), { Size = 18, Bold = true })
                x += math.ceil(title.Object.TextBounds.X) + 13
            end
            if hasSubtitle and row.Object.AbsoluteSize.X - x >= 48 then
                if hasTitle then
                    Render.Paint(Render.Box(row, "Divider", Offset(x, 16), Offset(1, 16)), Theme.Border, 0)
                    x += 13
                end
                Render.Text(row, "Subtitle", subtitle, Offset(x, 0), Rect(1, -x, 1, 0), {
                    Color = Theme.Secondary:Lerp(Theme.Window, 0.14),
                    Size = 14,
                })
            end
            return 48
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
                Color = Theme.Secondary:Lerp(Theme.Sidebar, 0.14),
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

    local ContactMask = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.16, 0),
        NumberSequenceKeypoint.new(0.84, 0),
        NumberSequenceKeypoint.new(1, 1),
    })

    local function Lightning(wave: Options): ()
        local count = wave.Segments
        local points = table.create(count + 1)
        local phase, seed = wave.Phase, wave.Angle * 37
        local angle = wave.Bearing + 0.18 * math.sin(phase)
        local dx, dy = math.cos(angle), math.sin(angle)
        local length = 1.08 / math.max(dx, math.abs(dy))
        local bend = 0.16 * math.sin(phase * 0.73)
        for index = 0, count do
            local t = index / count
            local along = length * (t - 0.5) + 0.047 * math.noise(index, seed, phase)
            local across = bend * math.sin(t * math.pi) + 0.15 * math.noise(index * 0.63, phase, seed)
            local x = wave.Center + dx * along - dy * across
            local y = 0.5 + dy * along + dx * across
            points[index + 1] = Path2DControlPoint.new(UDim2.fromScale(x, y))
        end
        wave.Curve = points

        local trail = table.create(7)
        local head = 0.5 + 0.33 * math.sin(wave.Travel)
        for index = 1, 7 do
            local sample = 1 + count * (head - (7 - index) * 0.016 * math.cos(wave.Travel))
            local start = math.floor(sample)
            local point = points[start].Position:Lerp(points[start + 1].Position, sample - start)
            trail[index] = Path2DControlPoint.new(point)
        end
        wave.Trail = trail

        for fork, spec in wave.Forks do
            local root = points[spec.Root].Position
            local branch = { Path2DControlPoint.new(root) }
            local heading = angle + spec.Angle + 0.12 * math.sin(phase + fork)
            for index = 1, spec.Count do
                local distance = spec.Length * index / spec.Count
                local drift = 0.09 * math.noise(index * 0.71, seed + fork, phase)
                local x = math.cos(heading) * distance - math.sin(heading) * drift
                local y = math.sin(heading) * distance + math.cos(heading) * drift
                branch[index + 1] = Path2DControlPoint.new(root + UDim2.fromScale(x, y))
            end
            wave.Branches[fork] = branch
        end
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
        -- Cap the combined brightness when paths cross.
        Render.Set(sweep, "GroupTransparency", 0.48)
        local animated = Theme.Animate and options.Animated ~= false and Theme.Sweep > 0 and not Interface.Window.Transitioning
        local data = sweep.Data
        local period = math.max(5, Theme.Sweep * 4.5)
        data.Random = data.Random or Random.new()
        local count = math.clamp(math.floor(options.WaveCount or 6), 1, 8)
        local width = math.max(1, side.Object.AbsoluteSize.X)
        local rate = math.clamp(options.EffectFPS or 24, 1, 60)
        local tickIndex = if animated then math.floor((Execution.FrameTime - Execution.Started) * rate) else -1
        local sameLayout = data.Width == width and data.Room == room and data.Count == count
        local sameTheme = data.Accent == Theme.Accent and data.Sidebar == Theme.Sidebar and data.Glow == Theme.Glow
        if data.Tick == tickIndex and sameLayout and sameTheme then
            for child in data.Decoration do
                child.Frame = Execution.Frame
            end
            return
        end

        data.Decoration = data.Decoration or {}
        data.Tick = tickIndex
        data.Width, data.Room, data.Count = width, room, count
        data.Accent, data.Sidebar, data.Glow = Theme.Accent, Theme.Sidebar, Theme.Glow
        local dt = math.min(math.max(0.15, 1 / rate), Execution.FrameTime - (data.Last or Execution.FrameTime))
        data.Last = Execution.FrameTime
        Render.Node(sweep, "Fade", "UIGradient", { Rotation = 90, Transparency = SidebarMask })
        local layers: { Node } = {}
        for strand = 1, count do
            layers[strand] = Render.Node(sweep, "Wave" .. strand, "CanvasGroup", {})
        end
        for strand, layer in layers do
            local offset = (strand - 0.5) / count
            local wave = layer.Data
            local age = wave.Age or (offset + data.Random:NextNumber(-0.2, 0.2) / count)
            if not wave.Speed or age >= 1 then
                -- Change trajectory only while the previous pulse is invisible.
                wave.Speed = data.Random:NextNumber(0.74, 1.16)
                wave.Angle = data.Random:NextNumber(0, math.pi * 2)
                local random = data.Random
                local best = -1
                local bearing = 0
                for _ = 1, 12 do
                    local candidate = random:NextNumber(-1.42, 1.42)
                    local score = 1
                    for index, other in layers do
                        if other.Data.Bearing then
                            local distance = math.abs(math.sin(candidate - other.Data.Bearing))
                            score = math.min(score, distance * math.max(1, math.abs(index - strand)))
                        end
                    end
                    if score > best then
                        best, bearing = score, candidate
                    end
                end
                wave.Bearing = bearing
                wave.Center = 0.5 + math.abs(math.sin(bearing)) * random:NextNumber(-0.26, 0.26)
                wave.Segments = random:NextInteger(7, 11)
                wave.Forks = {}
                wave.Branches = {}
                local sideSign = if random:NextNumber() < 0.5 then 1 else -1
                for fork = 1, random:NextInteger(2, 3) do
                    local root = 1 + math.round(wave.Segments * (fork + random:NextNumber(-0.32, 0.32)) / 4)
                    wave.Forks[fork] = {
                        Root = root,
                        Angle = sideSign * random:NextNumber(0.52, 1.32) + (if root > wave.Segments / 2 then math.pi else 0),
                        Count = random:NextInteger(2, 4),
                        Length = random:NextNumber(0.25, 0.48),
                    }
                    sideSign = -sideSign
                end
                if age >= 1 then
                    age = -data.Random:NextNumber(0.04, 0.2)
                end
            end
            wave.Age = math.min(1, age + (if animated then dt * wave.Speed / period else 0))
            age = math.max(0, wave.Age)
            local spin = age * math.pi * 1.6 + wave.Angle
            local centerY = 0.5 + (offset - 0.5) * 0.84 + 0.32 / count * math.cos(spin * 1.35)
            local radius = 0.42 + 0.64 * age
            local stretch = math.min(0.39, 0.69 / count)
            local depth = math.clamp(room / width * stretch * (1 + 0.14 * math.sin(spin)), 0.32, 1.95)
            local diameter = width * radius * 2
            wave.Y = centerY
            wave.Diameter, wave.Depth = diameter, depth
            wave.Phase = spin * 1.4 - strand * 0.78
            wave.Travel = spin * 2.35
            wave.Pulse = (0.5 + 0.5 * math.cos(wave.Travel * 2)) ^ 2
            wave.Strength = math.sin(math.pi * age) ^ 0.5
            wave.Changed = wave.Drawn ~= age
            if wave.Changed then
                wave.Drawn = age
                Lightning(wave)
            end
            Render.Set(layer, "GroupTransparency", 1 - wave.Strength * (0.26 + 0.21 * wave.Pulse))
        end

        -- Fade only the approaching ends, leaving the rest of each arc free to drift.
        for index = 2, count do
            local upper = layers[index - 1].Data
            local lower = layers[index].Data
            local bottom = upper.Y + upper.Diameter * upper.Depth * 0.44 / room
            local top = lower.Y - lower.Diameter * lower.Depth * 0.44 / room
            local seam = math.clamp((bottom + top) / 2, upper.Y, lower.Y)
            local blend = math.clamp((bottom - top + 0.05) / 0.07, 0, 1)
            upper.End = seam + (1 - math.min(1, lower.Strength * 3) * blend) * math.max(0.06, bottom - seam + 0.06)
            lower.Start = seam - (1 - math.min(1, upper.Strength * 3) * blend) * math.max(0.06, seam - top + 0.06)
        end

        for index, layer in layers do
            local wave = layer.Data
            local span = wave.Diameter * wave.Depth
            -- Bound each compositing surface to the visible part of its wave.
            local top = if index == 1 then 0 else wave.Start
            local bottom = if index == count then 1 else wave.End
            local layerHeight = math.max(1, math.ceil((bottom - top) * room))
            Render.Set(layer, "Position", Rect(0, 0, top, 0))
            Render.Set(layer, "Size", Rect(1, 0, 0, layerHeight))
            Render.Node(layer, "Contact", "UIGradient", { Rotation = 90, Transparency = ContactMask })
            local y = (wave.Y - top) * room - span / 2
            local bolt = Render.Box(layer, "Bolt", Offset(0, y), Rect(1, 0, 0, span))
            local changed = wave.Changed
            local glow = Theme.Glow * (0.75 + 1.65 * wave.Pulse)
            for order, thickness in { [2] = 7, [5] = 1 } do
                local intensity = if order == 5 then 1 else math.min(0.78, glow * 0.074 * order ^ 2)
                local arc = Render.Node(bolt, "Arc" .. order, "Path2D", {
                    Thickness = thickness,
                    Visible = true,
                    Color3 = Theme.Sidebar:Lerp(Theme.Accent, intensity),
                    ZIndex = order,
                })
                if changed then
                    arc.Object:SetControlPoints(wave.Curve)
                end
            end
            local tip = Render.Node(bolt, "Tip", "Path2D", {
                Thickness = 1 + 0.8 * wave.Pulse,
                Visible = Theme.Glow > 0,
                Color3 = Theme.Accent:Lerp(White, 0.38 * wave.Pulse),
                ZIndex = 6,
            })
            if changed then
                tip.Object:SetControlPoints(wave.Trail)
            end
            for fork = 1, #wave.Forks do
                local branch = Render.Node(bolt, "Fork" .. fork, "Path2D", {
                    Thickness = 1,
                    Visible = true,
                    Color3 = Theme.Sidebar:Lerp(Theme.Accent, 0.44 + wave.Pulse * 0.28),
                    ZIndex = 4,
                })
                if changed then
                    branch.Object:SetControlPoints(wave.Branches[fork])
                end
            end
        end
    end

end
--#endregion

--#region Loading
do
    local ArcFade = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.18, 0.52),
        NumberSequenceKeypoint.new(0.52, 1),
        NumberSequenceKeypoint.new(1, 1),
    })

    local function Ease(value: number): number
        local t = math.clamp(value, 0, 1)
        return t * t * t * (10 + t * (6 * t - 15))
    end

    local Loading = {}
    Loading.__index = Loading

    type Controller = {
        Title: string?,
        WelcomeText: (string | false)?,
        Duration: number?,
        Logo: (string | number)?,
        Progress: number,
        TotalSteps: number,
        CurrentStep: number,
        Status: string,
        Description: string,
    }

    type Loader = typeof(setmetatable({} :: Controller, Loading))

    function Loading.SetCurrentStep(self: Loader, step: number): ()
        self.CurrentStep = math.clamp(step, 0, self.TotalSteps)
        self.Progress = self.CurrentStep / self.TotalSteps
    end

    function Loading.SetTotalSteps(self: Loader, steps: number): ()
        self.TotalSteps = math.max(1, steps)
        Loading.SetCurrentStep(self, self.CurrentStep)
    end

    function Loading.SetProgress(self: Loader, percent: number): ()
        Loading.SetCurrentStep(self, self.TotalSteps * math.clamp(percent, 0, 100) / 100)
    end

    function Loading.SetMessage(self: Loader, message: string): ()
        self.Status = message
    end

    function Loading.SetDescription(self: Loader, description: string): ()
        self.Description = description
    end

    function Loading.Finish(self: Loader): ()
        Loading.SetCurrentStep(self, self.TotalSteps)
    end

    function Vanta.CreateLoading(_settings: Options?): Loader
        local settings: Options = _settings or {}
        local state: Controller = {
            Title = settings.Title,
            WelcomeText = settings.WelcomeText,
            Duration = settings.Duration,
            Logo = settings.Logo,
            Status = settings.Message or settings.Status or "Loading",
            Description = settings.Description or "",
            Progress = 0,
            CurrentStep = 0,
            TotalSteps = math.max(1, settings.TotalSteps or 100),
        }
        local loader = setmetatable(state, Loading)
        loader:SetCurrentStep(settings.CurrentStep or 0)
        return loader
    end

    local RibbonFade = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.12, 0.24),
        NumberSequenceKeypoint.new(0.48, 0),
        NumberSequenceKeypoint.new(0.88, 0.22),
        NumberSequenceKeypoint.new(1, 1),
    })

    local Glint = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.32, 1),
        NumberSequenceKeypoint.new(0.46, 0.72),
        NumberSequenceKeypoint.new(0.5, 0.08),
        NumberSequenceKeypoint.new(0.54, 0.72),
        NumberSequenceKeypoint.new(0.68, 1),
        NumberSequenceKeypoint.new(1, 1),
    })

    local function Strand(strand: number, phase: number, amplitude: number): { Path2DControlPoint }
        local points = table.create(15)
        for sample = 0, 14 do
            local x = (sample - 1) / 12
            local a = 7 * x - phase + strand * 1.15
            local b = 11 * x + phase * 0.68 - strand * 0.84
            local y = 0.22 * math.sin(a) + 0.095 * math.cos(b) + strand * 0.08
            local slope = 1.54 * math.cos(a) - 1.045 * math.sin(b)
            local tangent = amplitude * slope / 36
            points[sample + 1] = Path2DControlPoint.new(
                UDim2.fromScale(x, 0.5 + amplitude * y),
                UDim2.fromScale(-1 / 36, -tangent),
                UDim2.fromScale(1 / 36, tangent)
            )
        end
        return points
    end

    local function Ribbon(parent: Node, time: number, progress: number, amplitude: number): ()
        local silk = Render.Box(parent, "Ribbon", Rect(0, 0, 0.5, -46), Rect(1, 0, 0, 92), "CanvasGroup")
        Render.Node(silk, "Fade", "UIGradient", { Transparency = RibbonFade })
        local phase = time * 1.65 + progress * 2.2
        local update = silk.Data.Phase ~= phase or silk.Data.Amplitude ~= amplitude
        silk.Data.Phase, silk.Data.Amplitude = phase, amplitude
        local light = Theme.Accent:Lerp(Theme.Text, 0.18)
        for index = 1, 17 do
            local strand = (index - 9) / 8
            local points = if update then Strand(strand, phase, amplitude) else nil

            local intensity = 0.08 + 0.26 * (1 - math.abs(strand)) ^ 2
            local line = Render.Node(silk, "Silk" .. index, "Path2D", {
                Color3 = if index == 9 then light else Theme.Window:Lerp(light, intensity),
                Thickness = 1,
                Visible = true,
                ZIndex = if index == 9 then 3 else 2,
            })
            if points then
                line.Object:SetControlPoints(points)
            end
            if index == 9 then
                for layer, thickness in { 16, 7, 3 } do
                    local glow = Render.Node(silk, "Bloom" .. layer, "Path2D", {
                        Color3 = Theme.Window:Lerp(light, 0.026 * layer ^ 2),
                        Thickness = thickness,
                        Visible = true,
                        ZIndex = 1,
                    })
                    if points then
                        glow.Object:SetControlPoints(points)
                    end
                end
                local beam = Render.Box(silk, "Beam", Offset(0, 0), Full, "CanvasGroup")
                Render.Set(beam, "ZIndex", 4)
                Render.Node(beam, "Trail", "UIGradient", {
                    Transparency = Glint,
                    Offset = Vector2.new((time * 0.43 + progress * 0.36) % 1.4 - 0.7, 0),
                })
                local spark = Render.Node(beam, "Crest", "Path2D", {
                    Color3 = light,
                    Thickness = 3,
                    Visible = true,
                })
                if points then
                    spark.Object:SetControlPoints(points)
                end
            end
        end
    end

    local function Welcome(card: Node, settings: Options, elapsed: number, exit: number): ()
        local appear = Ease((elapsed - 0.1) / 0.48)
        local release = Ease(exit / 0.35)
        local width = math.min(438, card.Object.AbsoluteSize.X)
        local content = Render.Box(card, "Greeting", Rect(0.5, -width / 2, 0.5, -106), Offset(width, 212), "CanvasGroup")
        Render.Set(content, "GroupTransparency", 1 - appear * (1 - release))
        local text = settings.WelcomeText or "Welcome to Vanta"
        local y = math.round(28 + 9 * (1 - appear) - 8 * release)
        if settings.Logo then
            Render.Image(content, "Logo", settings.Logo, Rect(0.5, -13, 0, y - 22), Offset(26, 26), White)
            y += 14
        end
        local title = Render.Text(content, "Welcome", text, Offset(20, y), Rect(1, -40, 0, 62), {
            Align = Enum.TextXAlignment.Center,
            Bold = true,
            Wrap = true,
            Size = 27,
        })
        Render.Set(title, "TextTruncate", Enum.TextTruncate.AtEnd)
        local field = Render.Box(content, "Field", Offset(0, 98), Rect(1, 0, 0, 92))
        Ribbon(field, elapsed, 0, appear * (1 - release))
    end

    local function Content(card: Node, options: Options, settings: Options, elapsed: number, progress: number, exit: number): ()
        local appear = Ease((elapsed - 0.14) / 0.46)
        local release = Ease(exit / 0.35)
        local width = math.min(438, card.Object.AbsoluteSize.X)
        local content = Render.Box(card, "Content", Rect(0.5, -width / 2, 0.5, -106), Offset(width, 212), "CanvasGroup")
        Render.Set(content, "GroupTransparency", 1 - appear * (1 - release))
        Ribbon(content, elapsed, progress, appear * (1 - release))
        local left = if settings.Logo then 62 else 24
        local y = 18 + 10 * (1 - appear) - 12 * release
        if settings.Logo then
            Render.Image(content, "Logo", settings.Logo, Offset(24, y), Offset(30, 30), White)
        end
        Render.Text(content, "Title", settings.Title or options.Title or "Vanta", Offset(left, y), Rect(1, -left - 110, 0, 31), {
            Size = 24,
            Bold = true,
        })
        Render.Text(content, "Percent", `{math.floor(progress * 100 + 0.00001)}%`, Rect(1, -110, 0, y), Offset(86, 31), {
            Align = Enum.TextXAlignment.Right,
            Size = 24,
        })
        local description = settings.Description or ""
        local bottom = (if description == "" then 167 else 154) + 12 * release
        local message = settings.Status or "Loading"
        Render.Text(content, "Status", message, Offset(24, bottom), Rect(1, -48, 0, 19), { Size = 14 })
        if description ~= "" then
            Render.Text(content, "Description", description, Offset(24, bottom + 19), Rect(1, -48, 0, 17), {
                Color = Theme.Secondary,
                Size = 13,
            })
        end
        local track = Render.Box(content, "Track", Offset(24, 199), Rect(1, -48, 0, 3))
        Render.Paint(track, Theme.Border, 2)
        local fill = Render.Box(track, "Fill", Offset(0, 0), UDim2.fromScale(progress, 1))
        Render.Paint(fill, Theme.Accent, 2)
        Render.Gradient(fill, Color3.new(0.38, 0.38, 0.42), White, 0)
    end

    function Render.Loading(node: Node, options: Options, size: Vector2): (number, Vector2)
        local window = node.Data
        if window.Loaded or options.Loading == false then
            window.Loaded = true
            return 1, Vector2.zero
        end

        local settings: Options = if type(options.Loading) == "table" then options.Loading else {}
        local now = Execution.FrameTime
        window.StartedLoading = window.StartedLoading or now
        local animated = Theme.Animate and options.Animated ~= false
        local elapsed = if animated then now - window.StartedLoading else 0
        local manual = settings.Progress ~= nil
        local duration = math.max(0, settings.Duration or (if manual then 1.4 else 1.9))
        local greeting = settings.WelcomeText ~= false and duration > 0
        if not manual and not greeting then
            window.Loaded = true
            return 1, Vector2.zero
        end
        local progress = math.clamp(settings.Progress or 1, 0, 1)
        if manual and animated then
            local delta = now - (window.ProgressTime or now)
            local gap = (window.Displayed or progress) - progress
            local remaining = gap * math.exp(-22 * delta)
            if math.abs(remaining) > 0.001 then
                progress += remaining
            end
            window.Displayed, window.ProgressTime = progress, now
        end
        if progress >= 1 then
            window.Completed = window.Completed or now
            local hold = if greeting then duration else 0
            window.Ready = window.Ready or math.max(window.Completed + hold, window.StartedLoading + 0.58)
        end
        local exit = if window.Ready then math.max(0, now - window.Ready) else 0
        if window.Ready and (not animated or exit >= 0.9) then
            window.Loaded = true
            return 1, Vector2.zero
        end

        local time = if animated then elapsed else 1
        local spread = Ease(time / 0.42)
        local unfold = Ease((time - 0.08) / 0.46)
        local width = math.min(438, size.X)
        local height = math.min(242, size.Y)
        local x = 4 + (width - 4) * spread + (size.X - width) * Ease((exit - 0.1) / 0.58)
        local y = 3 + (height - 3) * unfold + (size.Y - height) * Ease((exit - 0.19) / 0.59)
        local reveal = Ease((exit - 0.28) / 0.62)
        local inset = Vector2.new(math.round((size.X - x) / 2), math.round((size.Y - y) / 2))
        local card = Render.Box(node, "Loading", UDim2.fromScale(0.5, 0.5), Offset(x, y))
        Render.Set(card, "AnchorPoint", Vector2.new(0.5, 0.5))
        Render.Set(card, "ClipsDescendants", true)
        Render.Set(card, "ZIndex", 1)
        card.Data.CustomTransparency = true
        Render.Paint(card, Theme.Window:Lerp(Theme.Accent, 0.035 * (1 - reveal)), 15)
        Render.Set(card, "BackgroundTransparency", reveal)
        Render.Gradient(card, White, Color3.new(0.58, 0.58, 0.64), 74)
        for index = 1, 3 do
            Render.Node(card, "Halo" .. index, "UIStroke", {
                Color = Theme.Accent,
                Thickness = index * 5,
                Transparency = 1 - (1 - reveal) * spread * (0.038 / index + 0.028 * math.sin(exit * 3.4)),
            })
        end
        local edge = Render.Node(card, "Edge", "UIStroke", {
            Color = Theme.Accent,
            Thickness = 1,
            Transparency = 1 - (1 - reveal) * (1 - 0.36 * unfold),
        })
        Render.Node(edge, "Light", "UIGradient", { Rotation = time * 90, Transparency = ArcFade })
        if exit < 0.35 then
            if greeting and window.Completed then
                Welcome(card, settings, now - window.Completed, exit)
            elseif manual then
                Content(card, options, settings, time, progress, exit)
            end
        end
        return reveal, inset
    end
end
--#endregion

--#region Window
do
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
        window.Id = id
        window.Disabled = options.Disabled
        window.Responsive = options.Responsive == true
        window.Font, window.Bold = Theme.Font, Theme.Bold
        window.Open = options.State or Vanta.State(node.Path, true)
        window.Key = options.Key or Key.RightShift
        table.insert(Interface.Windows, window)
        -- Keep a running intro mounted until its final frame, even if the caller changes visibility.
        local visible = window.Loading == true or (options.Visible ~= false and window.Open:Get())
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
        local reveal, inset = Render.Loading(node, options, size)
        window.Loading = not window.Loaded
        window.Transitioning = opacity < 1 or expansion < 1 or window.Loading
        window.EffectFPS = options.EffectFPS
        Render.Set(node, "Interactable", visible and not window.Loading and not options.Disabled)
        opacity *= reveal
        local point = Utilities.Clamp(window.Position or (viewport - window.Size) / 2, size)
        local shift = if window.Loading then 0 else 14 * (1 - opacity)
        Render.Set(node, "Position", Offset(point.X, point.Y + shift))
        Render.Set(node, "Size", Offset(size.X, size.Y))
        Render.Set(node, "ZIndex", window.Z)
        local origin = Offset(inset.X, inset.Y)
        local bounds = Rect(1, -2 * inset.X, 1, -2 * inset.Y)
        if window.Loading then
            local shade = Render.Box(node, "Backdrop", Offset(-point.X, -point.Y), Offset(viewport.X, viewport.Y))
            Render.Set(shade, "ZIndex", 0)
            Render.Set(shade, "BackgroundColor3", Theme.Window)
            local enter = math.min(1, (Execution.FrameTime - window.StartedLoading) / 0.42)
            Render.Set(shade, "BackgroundTransparency", 1 - 0.6 * enter * (1 - reveal))
        end
        local shadow = Render.Box(node, "Shadow", origin + Offset(-1, 0), bounds + Offset(2, 3))
        Render.Set(shadow, "ZIndex", 0)
        shadow.Data.CustomTransparency = true
        Render.Paint(shadow, Black, 16)
        Render.Set(shadow, "BackgroundTransparency", 1 - (1 - Theme.Shadow) * opacity)
        local effects = options.Effects ~= false
        if effects then
            for index = 1, 5 do
                Render.Node(
                    shadow,
                    "Shadow" .. index,
                    "UIStroke",
                    { Color = Black, Thickness = index * 4, Transparency = 1 - opacity * (0.05 - index * 0.008) }
                )
            end
        end
        -- Crop around a full-size layout so text and columns never reflow as the card opens.
        local crop = if reveal > 0 then inset else Vector2.zero
        local shell = Render.Box(node, "Shell", Offset(-crop.X, -crop.Y), Rect(1, 2 * crop.X, 1, 2 * crop.Y))
        Render.Set(shell, "Visible", reveal > 0)
        Render.Set(shell, "ZIndex", 2)
        local transparency = options.Transparency or Theme.WindowTransparency
        -- Large CanvasGroups can downsample text. Bypass the render target at full opacity.
        local host = node.Object
        if reveal > 0 and (opacity < 1 or transparency > 0) then
            local fade = Render.Box(node, "WindowFade", origin, bounds, "CanvasGroup")
            if window.Loading then
                Render.Node(fade, "Corner", "UICorner", { CornerRadius = UDim.new(0, 15) })
            end
            Render.Set(fade, "ZIndex", 2)
            Render.Set(fade, "GroupTransparency", 1 - opacity * (1 - transparency))
            host = fade.Object
        end
        if shell.Object.Parent ~= host then
            shell.Object.Parent = host
        end
        Render.Paint(shell, Theme.Window, 15)
        local rim = Render.Box(node, "Rim", origin, bounds)
        Render.Set(rim, "ZIndex", 6)
        Render.Set(rim, "Interactable", false)
        Render.Node(rim, "Corner", "UICorner", { CornerRadius = UDim.new(0, 15) })
        Render.Node(rim, "Edge", "UIStroke", {
            Color = Theme.Border:Lerp(Theme.Accent, 0.32),
            Thickness = 1,
            Transparency = 1 - opacity,
        })
        Render.Edge(rim, 12)
        local edgeTime = if effects and options.Animated ~= false then Theme.Sweep * 1.6 else 0
        VisualTweens.Sweep(Nodes[rim.Path .. "/Edge/Light"], Vector2.new(0.16, 0), edgeTime)
        Render.Set(shell, "ClipsDescendants", true)
        if effects then
            Render.Gradient(shell, White, Color3.new(0.72, 0.72, 0.76), 35)
        end
        local sidebar = options.Sidebar ~= false
        local width = if sidebar then options.SidebarWidth or 148 else 0
        if sidebar and window.Responsive then
            width = math.min(width, math.max(106, math.floor(size.X * 0.27)))
        end
        local bar = Render.Box(shell, "Bar", Offset(0, 0), Rect(1, 0, 0, 48))
        local headerHeight = Render.Header(bar, id, options, width, expansion)
        window.Compact = sidebar and width < 160
        window.Narrow = window.Responsive and width < 140
        if expansion > 0 then
            Render.Paint(Render.Box(bar, "Line", Offset(width, 47), Rect(1, -width, 0, 1)), Theme.Border, 0)
        end
        if sidebar and expansion > 0 then
            local side = Render.Box(shell, "Sidebar", Offset(0, 0), Rect(0, width, 1, 0))
            window.Sidebar = side
            Render.Paint(side, Theme.Sidebar, 11)
            if effects then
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
                Render.Caption(search, caption, if compact then 5 else 8, if window.Narrow then 5 else 49, Theme.Secondary)
                if not window.Narrow then
                    local key = Render.Box(search, "Shortcut", Rect(1, -47, 0.5, -10), Offset(42, 20))
                    Render.Paint(key, Theme.Border, 4)
                    Render.Text(key, "Hint", "Ctrl K", Offset(0, 0), Full, { Size = 13, Align = Enum.TextXAlignment.Center })
                end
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
            if not window.Loading then
                window.Mini = not window.Mini
            end
        end)
        Render.WindowControl(bar, "x", -36, function(): ()
            if not window.Loading then
                window.Open:Set(false)
            end
        end)
        if expansion > 0 then
            window.BodyFrame = Execution.Frame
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
                    window.Top.Data.Restore = nil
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
                    target.Page.Data.Restore = nil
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

    function Vanta.TreeView(id: string, options: Options): Result
        local node = Render.Item(id, "TreeView", options, 180, "ScrollingFrame")
        Render.Paint(node, Theme.Window, Theme.Radius, Theme.Border)
        Render.Layout(node, { Gap = 2, Padding = 5 })
        Render.Scroll(node)
        Render.Set(node, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
        Render.Set(node, "ScrollBarImageColor3", Theme.Accent)

        local keys: { [string]: boolean } = {}
        local function index(items: { TreeItem }): ()
            for _, item in items do
                local key = item.Id
                assert(type(key) == "string" and key ~= "" and not key:find("/", 1, true), "Expected a tree ID without /")
                assert(not keys[key], `Duplicate tree ID {key}`)
                keys[key] = true
                if item.Children then
                    index(item.Children)
                end
            end
        end
        index(options.Items)
        local binding = table.clone(options)
        binding.Keys = keys
        local state = Utilities.State(node, binding, "")
        local selected = state:Get()
        local order = 0
        local function visit(items: { TreeItem }, depth: number, locked: boolean): ()
            for _, item in items do
                order += 1
                local key = item.Id
                local disabled = locked or item.Disabled == true
                local children = item.Children
                local branch = children and #children > 0
                local indent = depth * (options.Indent or 16)
                local row = Render.Node(node, "Row:" .. key, "Frame", {
                    Size = Rect(1, 0, 0, options.RowHeight or 27),
                    LayoutOrder = order,
                    ClipsDescendants = true,
                })
                local button = Render.Box(row, "Select", Offset(indent + 22, 0), Rect(1, -indent - 22, 1, 0), "TextButton")
                local style = {
                    Text = item.Text or key,
                    Icon = item.Icon or (if branch then "folder" else "file"),
                    Tooltip = item.Tooltip,
                    Disabled = disabled,
                    Size = 14,
                }
                Render.Track(button, style)
                Render.On(button, "Activated", function(): ()
                    Utilities.Change(node, state, key)
                end)
                local active = selected == key
                local fill = if active then Theme.Window:Lerp(Theme.Accent, 0.13) else Theme.Input
                row.Data.CustomTransparency = true
                Render.Paint(row, fill, Theme.Radius)
                Render.Set(row, "BackgroundTransparency", if active or button.Data.Hover then 0 else 1)
                Render.Caption(button, style, 2, 6, if active then Theme.Accent else Theme.Text)
                if branch then
                    local expanded = Vanta.State(row.Path .. ":Open", item.Open == true)
                    local arrow = Render.Box(row, "Expand", Offset(indent, 0), Rect(0, 22, 1, 0), "TextButton")
                    Render.Track(arrow, { Disabled = disabled })
                    Render.On(arrow, "Activated", function(): ()
                        expanded:Set(not expanded:Get())
                    end)
                    local icon = Render.Image(arrow, "Arrow", "chevron-right", Rect(0, 4, 0.5, -7), Offset(14, 14))
                    Render.Set(icon, "Rotation", if expanded:Get() then 90 else 0, Theme.Hover)
                    if expanded:Get() and children then
                        visit(children, depth + 1, disabled)
                    end
                end
            end
        end
        visit(options.Items, 0, options.Disabled == true)
        return Utilities.Result(node, selected)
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

--#region Watermark
do
    local function Duration(seconds: number): string
        return string.format("%02d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60)
    end

    local function DrawWatermark(id: string, options: Options): ()
        local node = Render.Node(Interface.Root, "Watermark:" .. id, "Frame", { ZIndex = 90000, Interactable = false })
        Render.Hud(node)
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
        local available = math.max(0, node.Object.Parent.AbsoluteSize.X - margin * 2)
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
    end
end
--#endregion

--#region Floating Menus
do
    function Vanta.IsWindowVisible(id: string): boolean
        local node = Nodes["/Window:" .. id]
        return node ~= nil and node.Data.WasVisible == true and Execution.Screen.Enabled
    end

    function Vanta.FloatingMenu(id: string, options: Options, body: Body): ()
        local main = Interface.Windows[1]
        local owner = options.Window or (main and main.Id)
        if options.Visible == false or (options.State and not options.State:Get()) then
            return
        end
        if not options.AlwaysVisible and (not Execution.Screen.Enabled or (owner and not Vanta.IsWindowVisible(owner))) then
            return
        end

        local panel = Render.Node(Interface.Root, "Float:" .. id, "Frame", {
            Size = Offset(options.Width or 240, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 80000,
        })
        Render.Hud(panel)
        local position = Vanta.State(panel.Path, options.Position or Vector2.new(16, 64))
        local size = panel.Object.AbsoluteSize
        local point = Utilities.Clamp(position:Get(), size)
        Render.Set(panel, "Position", Offset(point.X, point.Y))
        Render.Layout(panel, {})
        Render.Scope(panel, function(): ()
            Vanta.Section("Body", {
                Text = options.Title or id,
                Icon = options.Icon,
                Collapsible = false,
                Danger = options.Danger,
                Scroll = options.Scroll,
                ScrollHeight = options.Height,
            }, body)
        end)
        local header = Nodes[panel.Path .. "/Section:Body/Header"]
        Render.Set(header, "Interactable", options.Draggable ~= false)
        Render.Drag(header, function(origin: Vector2): (Vector2) -> ()
            return function(cursor: Vector2): ()
                position:Set(Utilities.Clamp(point + cursor - origin, size))
            end
        end)
    end
end
--#endregion

--#region Configuration Panel
do
    local Modes = { "Global", "UserId", "Username", "DisplayName" }

    function Vanta.ConfigSection(id: string, _options: Options?): ()
        local options: Options = _options or {}
        local path = Interface.Parent.Path .. "/Profiles:" .. id
        local name = Vanta.State(path .. ":Name", "")
        local selected = Vanta.State(path .. ":Selected", "")
        local scope = Vanta.State(path .. ":Scope", "Global")
        local json = Vanta.State(path .. ":JSON", "")
        local ready = Vanta.State(path .. ":Ready", false)

        local function report(title: string, ok: boolean, message: string?): ()
            Vanta.Notify({ Title = title, Type = if ok then "Success" else "Error", Description = message })
        end

        local function confirm(action: string, message: string, apply: () -> (boolean, string?), _danger: boolean?): ()
            Vanta.Dialog({
                Title = action,
                Description = message,
                Buttons = { "Cancel", "Confirm" },
                Danger = _danger,
                Submit = function(choice: string): ()
                    if choice == "Confirm" then
                        report(action, apply())
                    end
                end,
            })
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
            end
            Vanta.Dropdown("Profiles", {
                Items = Config.Names,
                State = selected,
                Placeholder = "No Profiles",
                Disabled = #Config.Names == 0,
                Save = false,
            })
            local key = selected:Get()
            local mode = scope:Get()
            local global = mode == "Global"
            local account = Vanta.State(path .. ":Target:" .. mode, Utilities.Account(mode))
            local value = account:Get()
            local target = if global then "all accounts" else `{mode}: {value}`
            local assigned = Config.GetAutoload(mode, value)
            local available = global or value:find("%S") ~= nil
            Vanta.Row("Actions", 4, function(): ()
                local disabled = key == ""
                if Vanta.Button("Load", { Text = "Load", Disabled = disabled }).Clicked then
                    confirm("Load Config", `Apply "{key}" and replace your current settings?`, function(): (boolean, string?)
                        return Config.Load(key)
                    end)
                end
                if Vanta.Button("Overwrite", { Text = "Overwrite", Disabled = disabled }).Clicked then
                    Vanta.Dialog({
                        Title = "Overwrite Config",
                        Description = `Replace "{key}" for everyone using this profile?`
                            .. (if available then ` You can also set it as autoload for {target}.` else ""),
                        Width = 460,
                        Buttons = if available then { "Cancel", "Profile Only", "Save & Assign" } else { "Cancel", "Profile Only" },
                        Danger = true,
                        Submit = function(choice: string): ()
                            if choice == "Save & Assign" then
                                report("Overwrite Config", Config.Save(key, true, mode, value))
                            elseif choice == "Profile Only" then
                                report("Overwrite Config", Config.Save(key, true))
                            end
                        end,
                    })
                end
                if Vanta.Button("Delete", { Text = "Delete", Disabled = disabled, Danger = true }).Clicked then
                    confirm("Delete Config", `Permanently delete "{key}"?`, function(): (boolean, string?)
                        return Config.Delete(key)
                    end, true)
                end
                if Vanta.Button("Refresh", { Text = "Refresh", Icon = "refresh-cw" }).Clicked then
                    report("Refresh List", Config.Refresh())
                end
            end)
            Vanta.Separator("StartupLine")
            local username = Utilities.Account("Username")
            local current = if Config.Autoload == "" then "None" else `{Config.Autoload} ({Config.AutoloadMode})`
            Vanta.Label("Auto", { Text = `Auto Load for @{username}: {current}`, Bold = true, Wrap = true })
            Vanta.Row("Scope", if global then 1 else 2, function(): ()
                Vanta.Dropdown("Mode", { Items = Modes, State = scope, Save = false })
                if not global then
                    Vanta.Input(mode, { Placeholder = mode, State = account, Save = false })
                end
            end, { Breakpoint = 340 })
            local profile = if assigned == "" then "None" else assigned
            Vanta.Description("Assignment", `Assigned to {target}: {profile}`)
            Vanta.Row("Startup", 2, function(): ()
                local disabled = key == "" or not available or assigned == key
                if Vanta.Button("Set", { Text = "Set as Autoload", Disabled = disabled }).Clicked then
                    confirm("Set Autoload", `Load "{key}" on startup for {target}?`, function(): (boolean, string?)
                        return Config.SetAutoload(key, mode, value)
                    end)
                end
                if Vanta.Button("Clear", { Text = "Reset Autoload", Disabled = assigned == "" }).Clicked then
                    confirm("Reset Autoload", `Remove "{assigned}" as autoload for {target}?`, function(): (boolean, string?)
                        return Config.SetAutoload(nil, mode, value)
                    end)
                end
            end)
            Vanta.Input("Data", { State = json, Save = false, Placeholder = "Config JSON", Live = false })
            Vanta.Row("Transfer", 2, function(): ()
                if Vanta.Button("Import", { Text = "Import JSON", Icon = "upload" }).Clicked then
                    local source = json:Get()
                    confirm("Import Config", "Apply the imported settings to this session?", function(): (boolean, string?)
                        return Config.Import(source)
                    end)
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

--#region Metrics
do
    local function Format(value: number, options: Options): string
        local digits = math.clamp(math.floor(options.Decimals or 0), 0, 8)
        return (options.Prefix or "") .. string.format(`%.{digits}f`, value) .. (options.Suffix or "")
    end

    local function Number(node: Node, target: number, options: Options): number
        local data = node.Data
        local duration = options.Duration or 0.35
        local now = Execution.FrameTime
        if data.Target ~= target then
            data.From, data.Target = data.Display or options.From or target, target
            data.Start = if data.Last and now - data.Last < 0.1 then data.Last else now
        end
        data.Last = now
        local animate = Theme.Animate and options.Animated ~= false and duration > 0
        local t = if animate then math.clamp((now - data.Start) / duration, 0, 1) else 1
        data.Display = target + (data.From - target) * (1 - t) ^ 3
        return data.Display
    end

    function Vanta.AnimatedNumber(id: string, options: Options): Result
        local node = Render.Item(id, "AnimatedNumber", options, (options.Size or 24) + 6)
        local target = if options.State then options.State:Get() else options.Value
        local value = Number(node, target, options)
        Render.Text(node, "Number", Format(value, options), Offset(0, 0), Full, {
            Color = options.Color or Theme.Text,
            Size = options.Size or 24,
            Bold = options.Bold ~= false,
            Align = options.Align,
        })
        return Utilities.Result(node, value)
    end

    function Vanta.Graph(id: string, options: Options): Result
        local node = Render.Item(id, "Graph", options, 156)
        local data = node.Data
        local limit = math.clamp(math.floor(options.Capacity or 60), 2, 128)
        local values = options.Values
        if not values then
            data.Samples = data.Samples or {}
            values = data.Samples
            if options.Value ~= nil and Execution.FrameTime >= (data.Next or 0) then
                table.insert(values, options.Value)
                data.Next = Execution.FrameTime + (options.Interval or 0.25)
            end
            while #values > limit do
                table.remove(values, 1)
            end
        end

        local count = math.min(limit, #values)
        local color = options.Color or Theme.Accent
        Render.Paint(node, Theme.Input, Theme.Radius, Theme.Border)
        Render.Text(node, "Name", options.Text or id, Offset(12, 6), Rect(1, -104, 0, 22), { Bold = true })
        if count == 0 then
            data.Count = 0
            Render.Text(node, "Empty", "No samples", Offset(0, 0), Full, { Align = Enum.TextXAlignment.Center })
            return Utilities.Result(node)
        end

        local last = values[#values]
        local low, high = last, last
        local first = #values - count + 1
        for index = first, #values do
            low, high = math.min(low, values[index]), math.max(high, values[index])
        end
        low, high = options.Min or low, options.Max or high
        if high <= low then
            if not options.Min and not options.Max then
                low, high = low - 1, high + 1
            elseif not options.Min then
                low = high - 1
            elseif not options.Max then
                high = low + 1
            else
                error("Graph Max must exceed Min")
            end
        end

        local text = Format(Number(node, last, options), options)
        Render.Text(node, "Latest", text, Rect(1, -100, 0, 6), Offset(88, 22), { Align = Enum.TextXAlignment.Right })
        local plot = Render.Box(node, "Plot", Offset(12, 40), Rect(1, -68, 1, -58))
        local axis = { Color = Theme.Secondary, Size = 12, Align = Enum.TextXAlignment.Right }
        Render.Text(node, "High", string.format("%.4g", high), Rect(1, -54, 0, 31), Offset(44, 18), axis)
        Render.Text(node, "Low", string.format("%.4g", low), Rect(1, -54, 1, -27), Offset(44, 18), axis)
        for index = 0, 3 do
            local line = Render.Box(plot, "Grid" .. index, UDim2.fromScale(0, index / 3), Rect(1, 0, 0, 1))
            Render.Paint(line, Theme.Border, 0)
        end
        local dirty = data.Count ~= count or data.Low ~= low or data.High ~= high
        data.Count, data.Low, data.High = count, low, high
        data.Previous = data.Previous or {}
        local points = data.Points or {}
        data.Points = points
        if #points > count then
            table.clear(points)
        end
        local y = 0
        for index = first, #values do
            local x = if count == 1 then 1 else (index - first) / (count - 1)
            y = 1 - math.clamp((values[index] - low) / (high - low), 0, 1)
            local slot = index - first + 1
            if dirty or data.Previous[slot] ~= y then
                dirty = true
                data.Previous[slot] = y
                points[slot] = Path2DControlPoint.new(UDim2.fromScale(x, y))
            end
        end
        if count > 1 then
            local path = Render.Node(plot, "Line", "Path2D", { Thickness = 2, Color3 = color, Visible = true, ZIndex = 2 })
            if dirty then
                path.Object:SetControlPoints(points)
            end
        end
        local dot = Render.Box(plot, "Tip", Rect(1, -3, y, -3), Offset(6, 6))
        Render.Set(dot, "ZIndex", 3)
        Render.Paint(dot, color, 3)
        return Utilities.Result(node, last)
    end
end
--#endregion

--#region Console
do
    type Entry = { Level: string, Text: string, Time: string }
    local Log = {}
    Log.__index = Log
    type Journal = typeof(setmetatable({} :: { Entries: { Entry }, Limit: number }, Log))

    function Vanta.CreateConsole(_capacity: number?): Journal
        local entries: { Entry } = {}
        return setmetatable({ Entries = entries, Limit = math.max(1, math.floor(_capacity or 100)) }, Log)
    end

    function Log.Write(self: Journal, text: string, _level: string?): ()
        local level = _level or "Info"
        assert(level == "Info" or level == "Warning" or level == "Error" or level == "Success", "Invalid log level")
        if #self.Entries >= self.Limit then
            table.remove(self.Entries, 1)
        end
        local entry: Entry = { Text = text, Level = level, Time = tostring(os.date("%H:%M:%S")) }
        table.insert(self.Entries, entry)
    end

    function Log.Clear(self: Journal): ()
        table.clear(self.Entries)
    end

    function Vanta.Console(id: string, options: Options): ()
        local log: Journal = options.Log
        local layout = table.clone(options)
        layout.Height = nil
        local node = Render.Item(id, "Console", layout, 0)
        Render.Layout(node, { Gap = 7 })
        Render.Scope(node, function(): ()
            local query = ""
            Vanta.Row("Tools", 2, function(): ()
                query = Vanta.Search("Filter", { Placeholder = "Filter logs..." }).Value:lower()
                if Vanta.Button("Clear", { Icon = "trash-2", Text = "Clear" }).Clicked then
                    log:Clear()
                end
            end, { Weights = { 3, 1 }, Breakpoint = 290 })
            local level = Vanta.Dropdown("Level", {
                Items = { "All", "Info", "Warning", "Error", "Success" },
                Default = "All",
                Save = false,
            }).Value
            Vanta.Scroll("Messages", { Height = options.Height or 160, Gap = 4 }, function(): ()
                local row = 0
                for index = #log.Entries, 1, -1 do
                    local entry = log.Entries[index]
                    if level ~= "All" and level ~= entry.Level then
                        continue
                    end
                    local text = `{entry.Time}  [{entry.Level}]  {entry.Text}`
                    if not text:lower():find(query, 1, true) then
                        continue
                    end
                    row += 1
                    local color = if entry.Level == "Info" then Theme.Text else Theme[entry.Level]
                    Vanta.Label(tostring(row), { Text = text, Color = color, Size = 14, Wrap = true })
                end
                if row == 0 then
                    Vanta.Description("Empty", "No matching messages")
                end
            end)
        end)
    end
end
--#endregion

--#region Adaptive Layout
do
    function Vanta.Responsive(id: string, options: Options, body: (boolean, number) -> ()): ()
        local node = Render.Item(id, "Responsive", options, 0)
        local width = node.Object.AbsoluteSize.X
        local compact = width < (options.Breakpoint or 560)
        local layout = table.clone(options)
        if compact then
            layout.Columns, layout.Weights, layout.Direction = nil, nil, nil
        else
            layout.Columns = math.max(1, options.Columns or 2)
        end
        Render.Layout(node, layout)
        Render.Scope(node, function(): ()
            body(compact, width)
        end)
    end

    function Vanta.ErrorBoundary(id: string, options: Options, body: Body): boolean
        local node = Render.Item(id, "Boundary", options, 0)
        Render.Layout(node, { Gap = 6 })
        local data = node.Data
        if data.Reset ~= options.ResetKey then
            data.Reset, data.Error = options.ResetKey, nil
        end
        if not data.Error then
            local context, theme = Interface, Theme
            local child = Render.Box(node, "Protected", Offset(0, 0), Rect(1, 0, 0, 0))
            Render.Set(child, "AutomaticSize", Enum.AutomaticSize.Y)
            Render.Layout(child, options)
            Interface = table.clone(context)
            Interface.Parent = child
            Theme = table.clone(theme)
            local ok, message = xpcall(function(): boolean
                body()
                return true
            end, function(err: unknown): string
                return debug.traceback(tostring(err), 2)
            end)
            Interface, Theme = context, theme
            if ok then
                return true
            end

            data.Error = tostring(message)
            local prefix = child.Path .. "/"
            for path, item in Nodes do
                if path == child.Path or path:sub(1, #prefix) == prefix then
                    item.Frame = -1
                    Execution.Shortcuts[path] = nil
                end
            end
            if options.OnError then
                local handled, problem = pcall(options.OnError, data.Error)
                if not handled then
                    warn(problem)
                end
            else
                warn(data.Error)
            end
        end

        Render.Scope(node, function(): ()
            Vanta.Label("Failure", { Text = options.Text or "Component unavailable", Color = Theme.Error })
            if Vanta.Button("Retry", { Text = "Retry", Icon = "refresh-cw" }).Clicked then
                data.Error = nil
            end
        end)
        return false
    end
end
--#endregion

--#region Component Styles
do
    local function RestoreTheme<R...>(previous: Options, ...: R...): R...
        Theme = previous
        return ...
    end

    local function Resolve(options: Options): Options
        if options.VisibleWhen == nil and options.DisabledWhen == nil and options.DangerWhen == nil and not Interface.Disabled then
            return options
        end

        local style = table.clone(options)
        if options.VisibleWhen ~= nil and not Utilities.Matches(options.VisibleWhen) then
            style.Hidden = true
            style.Visible = false
        end
        if Interface.Disabled or style.Hidden or Utilities.Matches(options.DisabledWhen) then
            style.Disabled = true
        end
        if Utilities.Matches(options.DangerWhen) then
            style.Danger = true
        end
        style.VisibleWhen, style.DisabledWhen, style.DangerWhen = nil, nil, nil
        return style
    end

    local function Styled<A..., R...>(draw: (string, Options, A...) -> R...): (string, Options, A...) -> R...
        return function(id: string, options: Options, ...: A...): R...
            options = Resolve(options)
            if not options.Danger or Theme.Danger then
                return draw(id, options, ...)
            end

            local previous = Theme
            Theme = Utilities.DangerTheme(previous)
            return RestoreTheme(previous, draw(id, options, ...))
        end
    end

    local function Scope<A...>(draw: (string, Options, A...) -> ()): (string, Options, A...) -> ()
        return function(id: string, options: Options, ...: A...): ()
            local style = Resolve(options)
            if style.Hidden then
                return
            end

            local disabled = Interface.Disabled
            local previous = Theme
            if style.Danger and not Theme.Danger then
                Theme = Utilities.DangerTheme(previous)
            end
            Interface.Disabled = style.Disabled
            draw(id, style, ...)
            Interface.Disabled = disabled
            Theme = previous
        end
    end

    function Vanta.Window(id: string, options: Options, body: Body): ()
        options = Resolve(options)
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
    Vanta.Tab = Scope(Vanta.Tab)
    Vanta.SubTab = Scope(Vanta.SubTab)
    Vanta.Section = Scope(Vanta.Section)
    Vanta.Tree = Scope(Vanta.Tree)
    Vanta.Stack = Scope(Vanta.Stack)
    Vanta.Scroll = Scope(Vanta.Scroll)
    Vanta.Responsive = Scope(Vanta.Responsive)
    Vanta.FloatingMenu = Scope(Vanta.FloatingMenu)
    Vanta.Banner = Styled(Vanta.Banner)
    Vanta.Button = Styled(Vanta.Button)
    Vanta.IconButton = Vanta.Button
    Vanta.Image = Styled(Vanta.Image)
    Vanta.AnimatedNumber = Styled(Vanta.AnimatedNumber)
    Vanta.Graph = Styled(Vanta.Graph)
    Vanta.Console = Scope(Vanta.Console)
    Vanta.Custom = Styled(Vanta.Custom)
    Vanta.Viewport = Styled(Vanta.Viewport)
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
    Vanta.TreeView = Styled(Vanta.TreeView)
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
                    if not window.Loading then
                        window.Open:Set(not window.Open:Get())
                    end
                    handled = true
                end
                if window.WasVisible and not window.Loading and window.Search and (not top or top.Z < window.Z) then
                    top = window
                end
            end
            if top and code == Key.K and (Input:IsKeyDown(Key.LeftControl) or Input:IsKeyDown(Key.RightControl)) then
                Utilities.Search(top)
                return
            end

            if not handled then
                for _, shortcut in Execution.Shortcuts do
                    local owner = shortcut.Window
                    if shortcut.Key:Get() == code and not (owner and owner.Loading) then
                        shortcut.Toggle:Set(not shortcut.Toggle:Get())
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
        if not Execution.Screen or Execution.Closing then
            return
        end

        Execution.Closing = true
        Lifecycle.Emit("Unload")
        Lifecycle.Clear()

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
        for path, deadline in Execution.Cooldowns do
            if Execution.FrameTime >= deadline then
                Execution.Cooldowns[path] = nil
            end
        end
        Execution.Frames += 1
        local elapsed = Execution.FrameTime - Execution.Sample
        if elapsed >= 0.5 then
            Execution.Fps = math.round(Execution.Frames / elapsed)
            Execution.Frames = 0
            Execution.Sample = Execution.FrameTime
        end
        Execution.Shortcuts, Execution.LastShortcuts = Execution.LastShortcuts, Execution.Shortcuts
        table.clear(Execution.Shortcuts)
        Interface.Windows = {}
        Interface.Tooltip = nil

        Execution.Draw()
        if not Execution.Screen then
            return
        end

        -- Hidden and minimized windows skip their bodies, but their state bindings remain live.
        for path, shortcut in Execution.LastShortcuts do
            local window = shortcut.Window
            if window and not window.Disabled and window.Node.Frame == Execution.Frame and window.BodyFrame ~= Execution.Frame then
                Execution.Shortcuts[path] = shortcut
            end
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
        if Execution.WatermarkScreen and Execution.HudFrame ~= Execution.Frame then
            Execution.WatermarkScreen:Destroy()
            Execution.WatermarkScreen = nil
        end
        local visibility = Execution.Visibility
        for _, window in Interface.Windows do
            local visible = window.WasVisible and Execution.Screen.Enabled
            local lastVisible = visibility[window.Id]
            visibility[window.Id] = visible
            if lastVisible ~= nil and lastVisible ~= visible then
                Lifecycle.Emit("Visibility", visible, window.Id)
            end
        end
        for id, visible in visibility do
            if not Nodes["/Window:" .. id] then
                visibility[id] = nil
                if visible then
                    Lifecycle.Emit("Visibility", false, id)
                end
            end
        end
        if not Execution.Ready then
            Execution.Ready = true
            Lifecycle.Emit("Ready")
        end
    end



    local RenderErrors: { string } = {}

    function Vanta.GetRenderErrors(): { string }
        return table.clone(RenderErrors)
    end

    local function ConnectRenderer(screen: ScreenGui): RBXScriptConnection
        local running = false
        local retryAt, failures = 0, 0
        local warnings: { string } = {}
        local resetAt = 0
        local function report(message: unknown): string
            local trace = debug.traceback(tostring(message), 2)
            local index = table.find(RenderErrors, trace)
            if index then
                table.remove(RenderErrors, index)
            end
            RenderErrors[2] = RenderErrors[1]
            RenderErrors[1] = trace
            local now = os.clock()
            if now >= resetAt then
                table.clear(warnings)
                resetAt = now + 10
            end
            if #warnings < 2 and not table.find(warnings, trace) then
                table.insert(warnings, trace)
                warn(`Vanta render failed, retrying: {trace}`)
            end
            return trace
        end

        return Services.Run.RenderStepped:Connect(function(): ()
            if running or os.clock() < retryAt or Execution.Screen ~= screen then
                return
            end

            running = true
            local previous = Theme
            local font, bold = previous.Font, previous.Bold
            local windows = Interface.Windows
            local ok = xpcall(Vanta.Step, report)
            running = false
            if Execution.Screen ~= screen then
                return
            end
            if ok then
                failures = 0
                return
            end

            -- Discard unfinished scopes without destroying the mounted UI or its input connections.
            Theme = previous
            Theme.Font, Theme.Bold = font, bold
            Interface = { Root = Interface.Root, Windows = windows }
            Execution.Shortcuts, Execution.LastShortcuts = Execution.LastShortcuts, Execution.Shortcuts
            Execution.Drag, Execution.Binding, Execution.Popup = nil, nil, nil
            local now = os.clock()
            failures = math.min(failures + 1, 6)
            retryAt = now + (if failures == 1 then 0 else math.min(1, 0.05 * 2 ^ (failures - 2)))
        end)
    end

    function Vanta.Start(draw: Body, _options: Options?): ScreenGui
        Vanta.Shutdown()
        table.clear(RenderErrors)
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
        Execution.Disposers = {}
        Execution.ScrollFrames = {}
        Execution.Cooldowns = {}
        Execution.Visibility = {}
        Execution.Draw = draw
        Execution.Frame, Execution.Serial, Execution.Z = 0, 0, 0
        Execution.Shortcuts = {}
        Execution.LastShortcuts = {}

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
            table.insert(connections, ConnectRenderer(screen))
        end

        return screen
    end
end
--#endregion

return Vanta
