local ControlFactory = {}
ControlFactory.__index = ControlFactory

-- Dynamic UI Control Factory (Phase 6):
-- Renders validated layouts through core/ui_adapter.lua (SofwanGlass).
-- Guarantees:
--   - Never generates unsupported UI control types
--   - Detects & blocks conflicting bindings
--   - Preserves duplicate mount protection & Maid cleanup
--   - Isolates per-control failures so one bad mapping never breaks the UI

local function buildColor3(defaultCfg)
    if typeof and typeof(defaultCfg) == "Color3" then
        return defaultCfg
    end
    if type(Color3) == "table" or type(Color3) == "userdata" then
        if type(defaultCfg) == "table" and type(defaultCfg.args) == "table" then
            local a = defaultCfg.args
            if defaultCfg.ctor == "Color3.fromRGB" and #a >= 3 and type(Color3.fromRGB) == "function" then
                return Color3.fromRGB(tonumber(a[1]) or 255, tonumber(a[2]) or 255, tonumber(a[3]) or 255)
            elseif defaultCfg.ctor == "Color3.new" and #a >= 3 and type(Color3.new) == "function" then
                return Color3.new(tonumber(a[1]) or 1, tonumber(a[2]) or 1, tonumber(a[3]) or 1)
            elseif defaultCfg.ctor == "Color3.fromHex" and type(a[1]) == "string" and type(Color3.fromHex) == "function" then
                local ok, c = pcall(Color3.fromHex, a[1])
                if ok and c then return c end
            end
        end
        if type(Color3.fromRGB) == "function" then
            return Color3.fromRGB(10, 132, 255)
        end
    end
    return defaultCfg
end

function ControlFactory.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _ui = deps.UI,
        _bindingEngine = deps.BindingEngine,
        _callbackFactory = deps.CallbackFactory,
        _layoutEngine = deps.LayoutEngine,
        _logger = deps.Logger,
    }, ControlFactory)
end

function ControlFactory:ToElementDef(item, bridge, opts)
    local m = item.mapping
    local ctl = m.control
    local cfg = type(m.config) == "table" and m.config or {}

    if self._bindingEngine and not self._bindingEngine:IsSupportedControl(ctl) then
        return nil, "Unsupported control type: " .. tostring(ctl)
    end

    if self._bindingEngine then
        local okBind, issues = self._bindingEngine:ValidateBinding(m)
        if not okBind then
            return nil, table.concat(issues, "; ")
        end
    end

    local cb = self._callbackFactory and self._callbackFactory:Build(m, bridge, opts) or nil

    local baseDef = {
        Id = item.id,
        Title = item.title,
        Desc = item.desc,
        Order = item.order,
        Save = (ctl ~= "Button" and ctl ~= "Paragraph" and ctl ~= "Custom"),
        RunOnLoad = false, -- Security invariant: NEVER auto-run generated bindings on mount!
    }

    if ctl == "Toggle" then
        baseDef.Type = "Toggle"
        baseDef.Default = cfg.default == true
        baseDef.Callback = cb
    elseif ctl == "Slider" then
        baseDef.Type = "Slider"
        baseDef.Min = tonumber(cfg.min) or 0
        baseDef.Max = tonumber(cfg.max) or 100
        baseDef.Step = tonumber(cfg.step) or 1
        baseDef.Default = tonumber(cfg.default) or baseDef.Min
        baseDef.Callback = cb
    elseif ctl == "Dropdown" then
        baseDef.Type = "Dropdown"
        baseDef.Options = cfg.options or {}
        baseDef.Multi = cfg.multi == true
        baseDef.Default = cfg.default or baseDef.Options[1]
        baseDef.Callback = cb
    elseif ctl == "Button" then
        baseDef.Type = "Button"
        baseDef.Callback = cb
    elseif ctl == "Input" then
        baseDef.Type = "Input"
        baseDef.Numeric = cfg.numeric == true
        baseDef.Default = tostring(cfg.default or "")
        baseDef.Placeholder = cfg.placeholder or (baseDef.Numeric and "Enter number" or "Enter value")
        baseDef.Callback = cb
    elseif ctl == "Keybind" then
        baseDef.Type = "Keybind"
        baseDef.Default = tostring(cfg.default or "F")
        baseDef.Callback = cb
    elseif ctl == "ColorPicker" then
        baseDef.Type = "ColorPicker"
        baseDef.Default = buildColor3(cfg.default)
        baseDef.Callback = cb
    elseif ctl == "Paragraph" then
        baseDef.Type = "Paragraph"
        baseDef.Content = cfg.content or item.desc or "Read-only status"
    elseif ctl == "Custom" then
        -- Custom controls never execute silently; render safe descriptive Paragraph
        baseDef.Type = "Paragraph"
        baseDef.Content = (item.desc or "Complex behavior") .. " (configure in UI Studio)"
    else
        return nil, "Unsupported control type: " .. tostring(ctl)
    end

    return baseDef, nil
end

function ControlFactory:Render(tabObj, mappings, bridge, ctx, opts)
    opts = type(opts) == "table" and opts or {}
    local ui = opts.UI or self._ui
    if not ui or not tabObj then
        return {
            ok = false,
            error = "UIAdapter and target tab are required",
            mounted = {},
            rejected = {},
            conflicts = {},
        }
    end

    local conflicts = self._bindingEngine and self._bindingEngine:DetectConflicts(mappings) or {}
    local layout = self._layoutEngine and self._layoutEngine:BuildLayout(mappings, opts) or { sections = {} }

    local mounted = {}
    local rejected = {}
    local sectionPrefix = opts.SectionPrefix and (tostring(opts.SectionPrefix) .. " — ") or ""
    local childMaid = ctx and ctx.Maid and type(ctx.Maid.CreateChildMaid) == "function" and ctx.Maid:CreateChildMaid() or nil
    local renderCtx = {}
    if type(ctx) == "table" then
        for k, v in pairs(ctx) do renderCtx[k] = v end
    end
    if childMaid then renderCtx.Maid = childMaid end
    renderCtx.ModuleName = opts.ModuleName or renderCtx.ModuleName or "GeneratedUI"

    for _, section in ipairs(layout.sections or {}) do
        local secObj = ui:GetOrCreateSection(tabObj, sectionPrefix .. section.name)
        for _, item in ipairs(section.items or {}) do
            local elemDef, errDef = self:ToElementDef(item, bridge, {
                UI = ui,
                Logger = self._logger,
                ModuleName = renderCtx.ModuleName,
                RequireApproval = opts.RequireApproval,
            })
            if not elemDef then
                table.insert(rejected, { id = item.id, title = item.title, reason = errDef })
            else
                local okAdd, handleOrErr = xpcall(function()
                    return ui:AddElement(secObj, elemDef, renderCtx)
                end, debug.traceback)
                if okAdd and handleOrErr then
                    table.insert(mounted, {
                        id = item.id,
                        title = item.title,
                        control = item.control,
                        section = section.name,
                        handle = handleOrErr,
                    })
                else
                    table.insert(rejected, {
                        id = item.id,
                        title = item.title,
                        reason = tostring(handleOrErr),
                    })
                end
            end
        end
    end

    return {
        ok = true,
        mounted = mounted,
        mountedCount = #mounted,
        rejected = rejected,
        conflicts = conflicts,
        duplicatesRemoved = layout.duplicatesRemoved or {},
        skipped = layout.skipped or {},
        maid = childMaid,
    }
end

return ControlFactory
