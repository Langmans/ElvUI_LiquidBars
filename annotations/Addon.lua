---@meta
-- Types for the plugin, for WoW Lua LS only: not in the .toc, not packaged. The parts of ElvUI and
-- of Smooth Animated Bars' borrowed files the plugin touches, and the plugin's own tables.

---ElvUI's global: { E, L, V, P, G }; the plugin uses the engine (E), the profile defaults (P) and
---the global defaults (G).
---@class ElvUIGlobal
---@field [1] ElvUIEngine
---@field [4] table<string, AddonSettings>
---@field [5] table<string, {dev: AddonDevData}>

---@type ElvUIGlobal
ElvUI = nil

---@class ElvUIEngine
---@field db table<string, AddonSettings> the profile
---@field global table<string, {dev: AddonDevData}>
---@field oUF {objects: AddonFrame[]} ElvUI's oUF, with every frame it spawned
---@field Options? {args: table<string, table>}
---@field GetModule fun(self: ElvUIEngine, name: "UnitFrames"|"DataBars"): table
---@field NewModule fun(self: ElvUIEngine, name: string, ...: string): AddonModule
---@field RegisterModule fun(self: ElvUIEngine, name: string)

---The plugin's ElvUI module, with AceHook and AceEvent.
---@class AddonModule
---@field GetName fun(self: AddonModule): string
---@field SecureHook fun(self: AddonModule, object: table, method: string, handler: string)
---@field RegisterEvent fun(self: AddonModule, event: string, handler: string?)

---A value the client hides from addons (WoW: Forever in combat): it can be passed on, never
---compared or tested.
---@class AddonSecret

---One of ElvUI's unit frames, the fields the plugin reads.
---@class AddonFrame: Button
---@field __unit string? oUF's unit for the frame (ElvUI's frames have no frame.unit)
---@field unitframeType string
---@field Health StatusBar?
---@field Power StatusBar?
---@field Cutaway? table<string, Texture> ElvUI's cutaway textures, "Health" and "Power"
---@field PowerPrediction? {mainBar: StatusBar?} ElvUI's power prediction (UF:Construct_PowerPrediction)

---One of ElvUI's unit frame bars, with the ClipFrame ElvUI puts on it.
---@class AddonBar: StatusBar
---@field ClipFrame? Frame

---Smooth Animated Bars' theme (Themes.lua), as far as the plugin reads it.
---@class AddonTheme
---@field name string
---@field fillB? number[] the colour at the liquid's front, its main colour
---@field physics? table<string, number>
---@field Resolve? fun(self: AddonTheme, unit: string?, preview: boolean?): AddonTheme?

---Smooth Animated Bars' themes (Themes.lua).
---@class AddonThemes
---@field list table<string, AddonTheme>
---@field order string[]
---@field default string
---@field Get fun(key: string): AddonTheme
---@field FromColor fun(color: number[], template: AddonTheme, deep: boolean?): AddonTheme
---@field UnitColor fun(unit: string?, preview: boolean?): number[]?

---Smooth Animated Bars' liquid (Liquid.lua), the methods the plugin calls.
---@class AddonLiquid
---@field SetTheme fun(self: AddonLiquid, theme: AddonTheme)
---@field SetSize fun(self: AddonLiquid, width: number, height: number)
---@field SetOptions fun(self: AddonLiquid, options: AddonEffects)
---@field Snap fun(self: AddonLiquid, edge: number)
---@field Splash fun(self: AddonLiquid, intensity: number, fromX: number, toX: number)
---@field Update fun(self: AddonLiquid, dt: number, edge: number)
---@field HideAll fun(self: AddonLiquid)
---@field IsQuiet fun(self: AddonLiquid): boolean
---@field tips Texture[] the slices of the bright line along the front
---@field glow Texture the glow on the front

---@class AddonLiquidClass
---@field New fun(parent: Frame, width: number, height: number, theme: AddonTheme, options: AddonEffects): AddonLiquid

---A frame seen through a mirror (Mirror.lua): its textures are made mirrored, its other methods are
---the frame's.
---@class AddonMirror: Frame
---@field real Frame

---A texture made through a mirror: the calls that place it flipped, the rest passed on.
---@class AddonMirrored: Texture
---@field real Texture

---Whatever a passed-on call takes or gives back.
---@alias AddonValue number|string|boolean|table|nil

---A method a mirror or a mirrored texture passes on to the real region.
---@alias AddonForward fun(self: table, ...: AddonValue): AddonValue

---What Themes.lua asks of Smooth Animated Bars' core, stood in for by Borrow.lua.
---@class AddonBorrowedCore
---@field Get fun(setting: string): nil

---_DebugLog's global (a window of log tabs); nil when it is not loaded.
---@class DebugLogApi
---@field DebugLog fun(tab: string, format: string, ...: string) adds a line to the tab, made on first use

---@type DebugLogApi?
DLAPI = nil

---The addon's namespace, the `...` every file gets.
---@class AddonNamespace
---@field NAME string the folder's name, which every name the game sees comes from
---@field L table<string, string> the client's strings (Locales\)
---@field Core AddonBorrowedCore
---@field Themes AddonThemes
---@field Liquid AddonLiquidClass
---@field IsSecret fun(value: string|number|boolean|table|nil): boolean
---@field unitOrder string[]
---@field partOrder string[]
---@field dataOrder string[]
---@field powerOrder string[]
---@field holders table<StatusBar, AddonHolder>
---@field driver Frame
---@field db fun(): AddonSettings
---@field Scaled fun(theme: AddonTheme, height: number): AddonTheme
---@field UnitOf fun(holder: AddonHolder): string?
---@field Recolor fun(holder: AddonHolder, force: boolean?)
---@field Splash fun(holder: AddonHolder, intensity: number, force: boolean?)
---@field Shift fun(holder: AddonHolder)
---@field Attach fun(bar: StatusBar, kind: string, setting: string, owner: (AddonFrame|string)?): AddonHolder?
---@field ByUnit fun(holder: AddonHolder): boolean
---@field ForgetLooks fun()
---@field levelOrder string[]
---@field levels table<string, AddonEffects> Smooth Animated Bars' three levels, by key
---@field groupOrder string[]
---@field Level fun(): string
---@field Effects fun(): AddonEffects
---@field ApplyEffects fun()
---@field Mirror fun(frame: Frame): AddonMirror
---@field Detach fun(bar: StatusBar)
---@field Live fun(): AddonHolder[]
---@field AttachFrame fun(frame: AddonFrame)
---@field AttachDataBars fun()
---@field ApplyAll fun()
---@field InsertOptions fun()
---@field DevOptions? fun(): table
---@field Log fun(category: string, text: string, problem: string?)

---The liquid on one bar and its frames (Bar.lua).
---@class AddonHolder
---@field bar StatusBar
---@field clip Frame cuts the liquid off at the bar
---@field mover Frame one bar wide, on the fill's right edge
---@field front Frame holds the liquid's front (its line and glow), faded on a full bar
---@field over Frame holds ElvUI's overlays above the liquid (cutaway, power prediction), never faded
---@field prediction? StatusBar ElvUI's power prediction bar while it is above this liquid
---@field effects? AddonEffects the effect switches the liquid was given
---@field fill Texture? the bar's fill, kept hidden while the liquid is live
---@field anchored Texture? the fill the mover is anchored to
---@field alpha number the alpha ElvUI gave the fill, given back when the liquid goes
---@field liquid AddonLiquid the liquid for the way the bar fills now
---@field liquids table<boolean, AddonLiquid> each way's liquid, by reversed, made when first needed
---@field reversed boolean the bar fills from the right: the liquid is mirrored
---@field live boolean
---@field kind string what the bar shows: "health", "power", "experience", ...
---@field setting string its look as set: "elvui", "power" or a theme's key
---@field choice? string the look it has now
---@field owner (AddonFrame|string)? the frame it is on, or the unit it follows
---@field width number
---@field height number
---@field r? number the bar's colour the look was made from, in steps (Bar.lua's COLOR_STEPS)
---@field g? number
---@field b? number
---@field look? AddonTheme the look the liquid has now
---@field check number seconds since the colour and fill were looked at
---@field idle number seconds a liquid at rest has waited
---@field splashAt number when the next splash may come

---@class AddonBarSettings
---@field on boolean
---@field theme string "elvui", "power" (power bars) or a theme's key

---@class AddonUnitSettings
---@field health AddonBarSettings
---@field power AddonBarSettings

---Smooth Animated Bars' effect switches, read live by every liquid.
---@class AddonEffects
---@field waves boolean
---@field swirl boolean
---@field bubbles boolean
---@field sparkles boolean
---@field ambient boolean
---@field lightning boolean

---The plugin's settings in ElvUI's profile.
---@class AddonSettings
---@field units table<string, AddonUnitSettings>
---@field data table<string, AddonBarSettings>
---@field power table<string, string> the look per power type token
---@field effects AddonEffects the "custom" level's switches
---@field levels table<string, string> the level per group size: "party", "raid", "bigRaid"
---@field bigRaid number raids of more members than this are big raids
---@field fadeFront boolean
---@field aboveOverlays boolean the liquid above ElvUI's overlays (power prediction, cutaway)
---@field tintPrediction boolean ElvUI's power prediction in the liquid's colour

---Development screenshots' saved data (Dev.lua), in ElvUI's global data.
---@class AddonDevData
---@field on boolean
---@field shots table<string, boolean>
