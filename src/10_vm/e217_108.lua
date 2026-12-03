-- entry 217  key [108]  Function  source lines 42157-45986  120640 chars  3830 lines
__vm[108] = function(I, L, L, L, L, L) return function(L) return function() local u = { };
        do
          local function j(D) return game:GetService(D);
        end;
        local D = j("TweenService");
        local m = j("UserInputService");
        local z = j("RunService");
        local g = j("HttpService");
        local X, J = j("GuiService"), Enum;
        local S = Color3.fromRGB;
        local a = UDim2.new;
        local T = UDim2.fromScale;
        local e = UDim2.fromOffset;
        local f = Vector2.new;
        local d = UDim.new;
        local p = S(255, 255, 255);
        local W = S(0, 0, 0);
        local l = S(64, 150, 255);
        local G = f(0.5, 0.5);
        local V = f(0, 0.5);
        local K = f(1, 0.5);
        local h = f(0.5, 0);
        local w = T(0.5, 0.5);
        local y = T(0.5, 0);
        local i = T(1, 1);
        local k = f(1280, 720);
        local C = math.floor;
        local v = math.clamp;
        local N = math.max;
        local q = math.min;
        local t = math.abs;
        local Y, c = math.ceil, tostring;
        local n, s = J.SortOrder.LayoutOrder, "rbxasset://fonts/families/GothamSSm.json";
        local E = Font.new(s, J.FontWeight.ExtraBold, J.FontStyle.Normal);
        local o = Font.new(s, J.FontWeight.ExtraBold, J.FontStyle.Italic);
        local Q = Font.fromEnum(J.Font.FredokaOne);
          local function U(...) local A, H = { }, { ... };
            for x, R in ipairs(H) do
            A[x] = ColorSequenceKeypoint.new(R[1], R[2]);
          end;
          return ColorSequence.new(A);
        end;
        local A = U({ 0, p }, { 0.486159176, p }, { 0.519031167, S(221, 221, 221) }, { 1, S(236, 236, 236) });
        local H = U({ 0, S(0, 36, 84) }, { 1, S(0, 31, 54) });
        local x = U({ 0, l }, { 1, S(40, 110, 210) });
        local R = U({ 0, S(120, 175, 255) }, { 0.0570934266, S(90, 155, 250) }, { 1, S(64, 150, 255) });
        local M = U({ 0, S(250, 190, 90) }, { 0.0155709349, S(245, 165, 36) }, { 1, S(245, 165, 36) });
        local O = m.TouchEnabled and not m.KeyboardEnabled and not m.MouseEnabled;
        local B = J.TextXAlignment.Left;
        local _ = J.HorizontalAlignment.Center;
        local Z = J.TextXAlignment.Right;
        local P = J.EasingStyle.Quart;
        local F = J.EasingStyle.Quint;
        local b = J.ApplyStrokeMode.Contextual;
        local r = J.ApplyStrokeMode.Border;
        local Iu, Lu = J.UserInputType, J.UserInputState.Begin;
        local uu = Iu.MouseButton1;
        local ju = Iu.MouseMovement;
        local Du, mu = Iu.Touch, { };
          local function zu(gu, Xu) local Ju = gu:Connect(Xu);
          mu[#mu + 1] = Ju;
          return Ju;
        end;
          local function gu(Xu, Ju, Su) return zu(Xu:GetPropertyChangedSignal(Ju), Su);
        end;
        local Xu, Ju, Su = S(198, 198, 198), { TextLabel = 1, TextButton = 1, TextBox = 1 }, { n = "Name", A = "AnchorPoint", P = "Position", S = "Size", B = "BackgroundColor3", T = "BackgroundTransparency", Z = "ZIndex", O = "LayoutOrder", X = "TextXAlignment", W = "TextWrapped", V = "Visible", C = "ClipsDescendants", R = "Rotation", H = "HorizontalAlignment", Y = "SortOrder", a = "Active", t = "TextTransparency", y = "TextYAlignment", PH = "PlaceholderText", PC3 = "PlaceholderColor3", G = "Padding", x = "Text" };
          local function au(Tu, eu) local fu = Instance.new(Tu);
            if Ju[Tu] then
            fu.BackgroundTransparency = 1;
            fu.Text = "";
          end;
            if Tu == "TextButton" then
            fu.AutoButtonColor = false;
            elseif Tu == "ImageButton" then
            fu.AutoButtonColor = false;
          end;
            if Tu == "TextBox" then
            fu.ClearTextOnFocus = false;
          end;
            if fu:IsA("GuiObject") then
            fu.BorderSizePixel = 0;
            local ea = Instance.new("UICorner");
            ea.CornerRadius = UDim.new(0, 8);
            ea.Parent = fu;
          end;
            for Ju, Tu in next, eu, nil do
              if type(Ju) == "number" then
              Tu.Parent = fu;
              elseif Ju ~= "p" then
                if Ju ~= "Parent" then
                fu[Su[Ju] or Ju] = Tu;
              end;
            end;
          end;
          fu.Parent = eu.p or eu.Parent;
          return fu;
        end;
          local function Ju(Su) return au("Frame", Su);
        end;
          local function Su(Tu) return a(1, 0, 0, Tu);
        end;
          local function Tu(eu) return au("TextButton", eu);
        end;
          local function eu(fu, du, pu, Wu) local lu = au("UIStroke", { Thickness = fu, Color = du or W, ApplyStrokeMode = pu and b or r, LineJoinMode = J.LineJoinMode.Round, Transparency = Wu or 0 });
            pcall(function() lu.BorderOffset = d(0, 0);
            lu.BorderStrokePosition = J.BorderStrokePosition.Outer;
            lu.StrokeSizingMode = J.StrokeSizingMode.ScaledSize;
          end);
          return lu;
        end;
          local function fu(du, pu) return au("UIGradient", { Color = du, R = 90, n = pu });
        end;
          local function du(pu) return au("UIAspectRatioConstraint", { DominantAxis = pu and J.DominantAxis.Height or J.DominantAxis.Width });
        end;
          local function pu(Wu) Wu.FontFace = E;
          Wu.TextColor3 = p;
          Wu.TextScaled = true;
          Wu.LineHeight = 1;
          eu(0.08, W, true).Parent = Wu;
          return Wu;
        end;
          local function Wu(lu, Gu) lu.FontFace = Gu;
          lu.TextColor3 = p;
          lu.TextScaled = true;
          lu.LineHeight = 1;
          fu(A, "TextStyleGradient").Parent = lu;
          Gu = eu(0.065, p, true);
          fu(H, "StrokeStyleGradient").Parent = Gu;
          Gu.Parent = lu;
          return lu;
        end;
          local function lu(Gu, Vu) local Ku = au("TextLabel", Gu);
            if Vu then
            return Wu(Ku, Vu == true and E or Vu);
          end;
          return pu(Ku);
        end;
          local function Wu(Gu) Gu.TextTransparency = 0.32;
          local Vu = Gu:FindFirstChildOfClass("UIStroke");
          Vu.Thickness = 0.06;
          Vu.Transparency = 0.2;
          return Gu;
        end;
          local function Gu(Vu, Ku, hu, wu, yu) local iu = D:Create(Vu, TweenInfo.new(hu or 0.15, wu or J.EasingStyle.Quad, yu or J.EasingDirection.Out), Ku);
          iu:Play();
          return iu;
        end;
          local function D(Vu, Ku, hu) return Gu(Vu, { BackgroundTransparency = Ku }, hu);
        end;
          local function Vu(Ku) local hu = Ku.UserInputType;
          return hu == uu or hu == Du;
        end;
          local function Ku(hu) return f(hu.Position.X, hu.Position.Y);
        end;
          local function hu(wu, yu, iu, ku) local Cu, vu;
            for Nu, Nu in ipairs(wu) do
              zu(Nu.InputBegan, function(wu) if not(Cu) then
                if wu.UserInputState == Lu then
                  if Vu(wu) then
                    if yu(wu) ~= false then
                    local yu;
                    yu, Cu = wu.UserInputType == Du and wu or nil, true;
                    vu = yu;
                  end;
                end;
              end;
            end;
          end);
        end;
          local function wu() Cu = false;
        end;
          local yu, Nu = zu(m.InputChanged, function(qu) if Cu then
            if vu and qu == vu then
            iu(qu);
            elseif not(vu) then
              if qu.UserInputType == ju then
              iu(qu);
            end;
          end;
        end;
      end), m.InputEnded;
        local function iu(qu) local tu = Cu and(qu.UserInputType == uu or qu == vu);
          if tu then
          Cu, vu = false, nil;
            if ku then
            ku();
          end;
        end;
      end;
      return wu, yu, zu(Nu, iu);
    end;
    u.errs = { };
      local function wu(yu, ...) if yu then
      local iu, ku = pcall(yu, ...);
        if not(iu) then
          if #u.errs < 50 then
          u.errs[#u.errs + 1] = c(ku);
        end;
      end;
    end;
  end;
    local function yu(iu, ku, Cu) local vu, Nu, qu = au("UIScale", { p = iu, n = "InteractionScale" }), false;
      local function tu(Yu, cu) if qu then
      qu:Cancel();
    end;
    qu = Gu(vu, { Scale = Yu }, cu);
  end;
    zu(iu.MouseEnter, function() Nu = true;
    tu(ku, 0.1);
  end);
    zu(iu.MouseLeave, function() Nu = false;
    tu(1, 0.1);
  end);
    zu(iu.MouseButton1Down, function() tu(Cu, 0.055);
  end);
    zu(iu.MouseButton1Up, function() tu(Nu and ku or 1, 0.08);
  end);
end;
s, Iu = setmetatable, { __mode = "k" };
local iu = s({ }, Iu);
  local function ku(Cu, vu) local Nu, qu = Cu.AbsolutePosition, Cu.AbsoluteSize;
  return Cu.Parent and Cu.Visible and vu.X >= Nu.X and vu.X <= Nu.X + qu.X and vu.Y >= Nu.Y and vu.Y <= Nu.Y + qu.Y;
end;
  zu(m.InputChanged, function(Cu) local vu = iu[Cu];
    if vu then
    vu.p = Ku(Cu);
      if(vu.p - vu.s).Magnitude > 10 then
      vu.x = true;
    end;
  end;
end);
  local function Cu(vu, Nu) vu.Active = true;
    zu(vu.InputBegan, function(qu) if qu.UserInputType == Du then
      if qu.UserInputState == Lu then
      local tu = Ku(qu);
      iu[qu] = { b = vu, s = tu, p = tu };
    end;
  end;
end);
  zu(vu.Activated, function(qu) if qu then
    if qu.UserInputType == Du then
    local tu = iu[qu];
      if tu then
        if tu.b ~= vu then
        return;
        elseif tu.x then
        return;
        elseif not(ku(vu, tu.p)) then
        return;
      end;
      else
      return;
    end;
  end;
end;
wu(Nu);
end);
end;
local iu = { };
  zu(z.Heartbeat, function() if #iu > 0 then
  local vu = iu;
  iu = { };
    for Nu, Nu in ipairs(vu) do
    wu(Nu);
  end;
end;
end);
  u.q = function(vu) local Nu = iu;
  Nu[#Nu + 1] = vu;
end;
  local function iu(vu, Nu, qu, tu, Yu, cu) local nu, su = Ju({ p = vu, n = "Caret", A = G, P = qu, S = tu, T = 1, Z = Yu, du(true) }), { { 0.335355, 45 }, { 0.664645, - 45 } };
    for vu, vu in ipairs(su) do
    Ju({ p = nu, n = "Arm", A = G, P = T(vu[1], 0.535355), R = vu[2], S = T(0.6657, cu or 0.2), B = Nu, Z = Yu + 1 });
  end;
  return nu;
end;
  local function vu(Nu) local qu = Tu({ p = Nu.p, n = Nu.n, A = G, P = Nu.P or w, S = Nu.S, O = Nu.O or 0, Z = Nu.Z or 99 });
  local tu = Ju({ p = qu, n = "Main", A = G, P = w, S = T(1, Nu.full and 1 or 0.92), B = S(38, 41, 48), eu(Nu.full and 0.09 or 0.08) });
  local Yu = Ju({ p = tu, n = "ColorFrame", A = h, P = y, S = T(1, 0.9), B = p, fu(R, "AccentGradient") });
  Ju({ p = tu, n = "Bar", A = V, P = T(0.012, 0.5), S = T(0.009, 0.5), B = S(64, 150, 255), T = 1, Z = 9 });
  local cu, nu = Ju({ p = Yu, n = "Transparent", A = G, P = w, S = T(0.965, 0.88), B = p, Z = 2, fu(M, "RedGradient") }), lu({ p = Yu, n = "Label", A = G, P = w, S = Nu.LSize or T(0.94, 0.72), x = Nu.Text, W = Nu.wrap == true, Z = 6 }, true);
  yu(qu, Nu.h or 1.035, 0.96);
  return qu, tu, nu, Yu, cu;
end;
  local function Nu(qu, tu, Yu, cu, nu, su) local Eu = Ju({ p = qu, n = "Switch", A = f(tu, 0.5), P = T(Yu, 0.5), S = T(cu, nu), B = S(70, 75, 86), Z = su, eu(0.1) });
  local qu = au("UIGradient", { p = Eu, n = "OFF", Color = ColorSequence.new(W), R = 90, Transparency = NumberSequence.new(0.35) });
  local tu = fu(x, "ON");
  tu.Parent = Eu;
  local Yu = Ju({ p = Eu, n = "Hold", A = G, S = T(0.72, 0.72), B = S(235, 238, 245), Z = su + 2, eu(0.12), du(), Ju({ n = "Color", A = h, P = y, S = T(1, 0.9), B = p, Z = su + 3 }) });
    return Eu, function(cu, nu) qu.Enabled = not cu;
    tu.Enabled = cu;
    local qu = T(cu and 0.72 or 0.28, 0.5);
      if nu == false then
      Yu.Position = qu;
      else
      Gu(Yu, { Position = qu }, 0.12);
    end;
  end;
end;
u.N = au;
u.tw = Gu;
  local function qu(tu) return type(tu) == "table" and table.clone(tu) or tu;
end;
    local function tu(Yu, cu, nu, su) local function Eu(ou) D(cu, ou and 0.42 or 0.6, 0.16);
    Gu(nu, { Size = T(ou and 1 or 0, 0.11) }, 0.2, F);
  end;
    zu(Yu.Focused, function() Eu(true);
  end);
    zu(Yu.FocusLost, function() Eu(false);
      if su then
      su();
    end;
  end);
end;
  local function Yu(cu) local nu, su = pcall(readfile, cu);
  return nu and su or nil;
end;
  local function cu(nu, su) pcall(writefile, nu, su);
end;
  local function nu(su) if isfolder then
    if not(isfolder(su)) then
    pcall(makefolder, su);
  end;
end;
end;
  local function su(Eu) if not(Eu) then
  return;
end;
local ou, Qu = pcall(g.JSONDecode, g, Eu);
return ou and Qu or nil;
end;
  local function Eu(ou) local Qu, Uu = pcall(g.JSONEncode, g, ou);
  return Qu and Uu or nil;
end;
u.dec = su;
u.enc = Eu;
u.rd = Yu;
u.wr = cu;
local ou, Qu, Uu = 1000, 3, 12;
  local function Au(Hu) if Hu <= 0 then
  return 0;
end;
local xu = 10 ^(C(math.log10(Hu)) - 2);
return C(Hu / xu + 0.5) * xu;
end;
  local function Hu(xu) xu = v(tonumber(xu) or 0, 0, ou);
  return xu <= 0 and 0 or Au(10 ^(Qu +(Uu - Qu) * xu / ou));
end;
  local function Au(xu) xu = tonumber(xu) or 0;
    if xu <= 0 then
    return 0;
  end;
  return v(C((math.log10(xu) - Qu) /(Uu - Qu) * ou * 100 + 0.5) / 100, 0, ou);
end;
  local function Qu(Uu) local xu, Ru = string.format, Uu >= 100 and "%.0f" or Uu >= 10 and "%.1f";
  local Mu = xu(Ru or "%.2f", Uu);
  return if Mu:find(".", 1, true) then
  Mu:gsub("0+$", ""):gsub("%.$", "")
  else
  Mu;
end;
  local function Uu(xu) local Ru = Hu(xu);
    if Ru <= 0 then
    return "Off";
    elseif Ru < 1000000 then
    return Qu(Ru / 1000) .. " K/s";
    elseif Ru < 1000000000 then
    return Qu(Ru / 1000000) .. " M/s";
  end;
  return Qu(Ru / 1000000000) .. " B/s";
end;
  local function xu(Ru) local Mu = Hu(Ru);
    if Mu <= 0 then
    return "0";
    elseif Mu < 1000000 then
    return Qu(Mu / 1000) .. "k";
  end;
  return(string.format("%.3f", Mu / 1000000):gsub("0+$", ""):gsub("%.$", ""));
end;
local Qu = { k = 1000, m = 1000000, b = 1000000000, t = 1000000000000 };
  local function Ru(Mu) Mu = c(Mu or ""):gsub("[%s,/]", ""):lower():gsub("s$", "");
    if Mu == "" then
    return 0;
    elseif Mu == "off" then
    return 0;
  end;
  local Ou, Bu = Mu:match("^([%d%.]+)([kmbt]?)$");
  Ou = tonumber(Ou);
  return Ou and Au(Ou *(Qu[Bu] or 1000000)) or nil;
end;
u.s2v = Hu;
  local function Qu(Au, Mu) local Ou, Bu, _u, Zu = C(Au.R * 255 + 0.5), C(Au.G * 255 + 0.5), C(Au.B * 255 + 0.5), c(Mu):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
  return("<font color=\"rgb(%d,%d,%d)\">%s</font>"):format(Ou, Bu, _u, Zu);
end;
local Au, Mu, Ou = { }, { }, { };
Au.__index = Au;
Mu.__index = Mu;
Ou.__index = Ou;
local Bu, _u, Zu = 1, 1, { };
  local function Pu(Fu) Zu[#Zu + 1] = Fu;
  Fu();
end;
  local function Fu(bu) local ru = au("ScreenGui", bu);
  ru.Name, ru.ResetOnSpawn, ru.IgnoreGuiInset, ru.ZIndexBehavior = g:GenerateGUID(false):gsub("-", ""):sub(1, 12), false, true, J.ZIndexBehavior.Sibling;
  ru:SetAttribute("ChilliRB", true);
  return ru;
end;
  local function g() local bu = workspace.CurrentCamera;
  local ru = bu and bu.ViewportSize or k;
  return(ru.X < 1 or ru.Y < 1) and k or ru;
end;
local k;
  local function bu() if k then
    if k.closeDD then
    k.closeDD();
  end;
end;
end;
  u.Window = function(ru) local Im = setmetatable({ Tabs = { }, Opts = { }, ByPath = { }, St = { }, open = false, cols = { }, rest = T(0.5, 0.475) }, Au);
  k = Im;
  local Lm = gethui and gethui() or j("CoreGui");
  Im.par = Lm;
    for j, j in ipairs(Lm:GetChildren()) do
      if j:IsA("ScreenGui") then
        if j:GetAttribute("ChilliRB") then
        j:Destroy();
        elseif j:GetAttribute("ChilliLibraryOwned") or j.Name == "Settings" or j.Name == "ChilliQuickBar" then
          if j:GetAttribute("ChilliScriptOwner") ~= "Joiner" then
          j:Destroy();
        end;
      end;
    end;
  end;
  Im.dirP = "ChilliLibrary/Games/" .. ru.Game;
  nu("ChilliLibrary");
  nu("ChilliLibrary/Games");
  nu(Im.dirP);
  nu(Im.dirP .. "/configs");
  local j, nu = g(), f();
  local um = f();
    pcall(function() nu, um = X:GetGuiInset();
  end);
  local X, jm = N(j.X - nu.X - um.X, 1), N(j.Y - nu.Y - um.Y, 1);
  local nu, um = 0.45 * X, 0.55 * jm;
    if nu / um > 1.34 then
    nu = um * 1.34;
    else
    um = nu / 1.34;
  end;
    if O then
    j = q(1.3, X * 0.98 / N(nu, 1), jm * 0.98 / N(um, 1));
    nu, um = nu * j, um * j;
    else
  end;
  Im.base = T(nu / X, um / jm);
  Im.size = Im.base;
  local j = Fu({ DisplayOrder = 6, Enabled = false });
  Im.gui = j;
  local nu = Ju({ p = j, n = "Frame", A = G, P = a(0.5, 0, 1.55, 0), S = Im.size, B = S(24, 26, 32), T = 0.02, eu(0.022, S(56, 61, 72)) });
  Im.main = nu;
  local um = Ju({ p = nu, n = "Top", A = h, P = y, S = T(1, 0.125), B = S(30, 33, 40), eu(0.06, S(56, 61, 72)) });
  X = Ju({ p = um, n = "Color", A = h, P = y, S = T(1, 0.88), B = p, fu(U({ 0, S(38, 42, 51) }, { 1, S(28, 30, 37) })) });
  Ju({ p = X, n = "Transparent", A = G, P = w, S = T(0.988, 0.87), B = W, T = 0.9 });
  local Dm = lu({ p = X, n = "Label", A = G, x = ru.Title, W = true, X = B, Z = 6 }, E);
  Im.tl, Im.t0 = Dm, ru.Title;
  local mark = Ju({ p = X, n = "Mark", A = V, P = T(0.028, 0.5), S = T(0.030, 0.5), B = S(64, 150, 255), Z = 8, fu(x, "MarkGradient") });
  lu({ p = mark, n = "Glyph", A = G, P = w, S = T(0.74, 0.82), x = "T", W = true, Z = 9 }, E);
  local mm = Tu({ p = um, n = "Close", A = G, O = 1, Z = 99, du() });
  ru = Ju({ p = Ju({ p = mm, n = "Main", A = G, P = w, S = i, B = S(58, 62, 72), eu(0.09, S(56, 61, 72)) }), n = "Color", A = h, P = y, S = T(1, 0.9), B = p, fu(U({ 0, S(74, 79, 92) }, { 1, S(52, 56, 66) })) });
  Ju({ p = ru, n = "Transparent", A = G, P = w, S = T(0.96, 0.88), B = W, T = 0.9 });
  lu({ p = ru, n = "Label", A = G, P = w, S = T(1.14, 0.98), x = "X", W = true, Z = 6 }, Q);
    do
    local Q, ru;
      local function zm() local gm = 0.06637302041053772 / Bu;
      return a(gm, 0, 0.6588137149810791, 0);
    end;
      local function gm(Xm, Jm) local Sm = zm();
        if ru then
        ru:Cancel();
      end;
      ru = Gu(mm, { Size = a(Sm.X.Scale * Xm, 0, Sm.Y.Scale * Xm, 0) }, Jm);
    end;
      zu(mm.MouseEnter, function() Q = true;
      gm(1.04, 0.12);
    end);
      zu(mm.MouseLeave, function() Q = false;
      gm(1, 0.12);
    end);
      zu(mm.MouseButton1Down, function() gm(0.96, 0.06);
    end);
      zu(mm.MouseButton1Up, function() gm(Q and 1.04 or 1, 0.09);
    end);
  end;
    Cu(mm, function() Im:Show(false);
  end);
  X = { { "SideButtons", 1, - 1 }, { "SideButtonsRight", 0, 1 } };
    for Q, ru in ipairs(X) do
    jm = Ju({ p = nu, n = ru[1], A = f(ru[2], 0.5), T = 1, Z = 99 });
    Im.cols[Q] = { f = jm, e = ru[3], ly = au("UIListLayout", { p = jm, n = "TabLayout", H = _, Y = n }), pd = au("UIPadding", { p = jm, n = "TabPadding" }) };
  end;
  local Q, ru, jm = Tu({ p = nu, n = "ResizeGrip", A = f(1, 1), Selectable = false, Z = 120, du() }), { }, { { 0.5, 0.9 }, { 0.68, 0.54 }, { 0.84, 0.22 } };
    for zm, zm in ipairs(jm) do
    ru[#ru + 1] = Ju({ p = Q, n = "GripBar", A = G, P = T(zm[1], zm[1]), S = T(zm[2], 0.13), R = - 45, B = p, T = 0.35, Z = 121 });
  end;
  local jm, zm, gm;
      local function Xm(Jm) for Sm, Sm in ipairs(ru) do
      D(Sm, Jm and 0.05 or 0.35, 0.1);
    end;
  end;
    zu(Q.MouseEnter, function() Xm(true);
  end);
    zu(Q.MouseLeave, function() if not(jm) then
    Xm(false);
  end;
end);
  hu({ Q }, function(ru) local Jm, Sm;
  Jm, Sm, jm = Ku(ru), nu.AbsoluteSize, true;
  zm, gm = Jm, Sm;
  Xm(true);
  end, function(ru) local Jm = Ku(ru) - zm;
  Im:Resize(gm.X + Jm.X * 2, gm.Y + Jm.Y * 2);
  end, function() jm = false;
  Xm(false);
end);
  do
  local ru, jm;
    Im.dragStop = hu({ um }, function(zm) local gm = Ku(zm);
      if Im.open then
        if Im.anim then
        return false;
        elseif ku(um, gm) then
          if ku(mm, gm) then
          return false;
        end;
        else
        return false;
      end;
      else
      return false;
    end;
    local zm, Xm, Jm = j.AbsoluteSize, nu.Position;
    Jm, ru = f(Xm.X.Scale + Xm.X.Offset / zm.X, Xm.Y.Scale + Xm.Y.Offset / zm.Y), gm;
    jm = Jm;
    end, function(zm) local gm, Xm = j.AbsoluteSize, Ku(zm) - ru;
    local ru, zm = nu.AbsoluteSize.X / gm.X, nu.AbsoluteSize.Y / gm.Y;
    local Jm, Sm, am, Tm = ru * 0.5, 0.998 - ru * 0.5, zm * 0.5, 0.98 + zm * 0.5;
    nu.Position = T(v(jm.X + Xm.X / gm.X, q(Jm, Sm), N(Jm, Sm)), v(jm.Y + Xm.Y / gm.Y, q(am, Tm), N(am, Tm)));
    Im.rest = nu.Position;
  end);
end;
local ru = Ju({ p = nu, n = "SearchBar", A = h, P = T(0.5, 1.022), S = T(1, 0.0749), B = S(48, 52, 61), T = 0.04, Z = 6, eu(0.05, S(56, 61, 72)) });
lu({ p = ru, n = "Caption", A = V, P = T(0.02, 0.5), S = T(0.13, 0.5), x = "Search", X = B, Z = 7 });
X = Ju({ p = ru, n = "Field", A = K, P = T(0.982, 0.5), S = T(0.82, 0.6), B = W, T = 1, Z = 7 });
local jm, zm = Ju({ p = X, n = "Underline", A = f(0.5, 1), P = T(0.5, 1), S = T(0, 0.11), B = p, Z = 9 }), au("TextBox", { p = X, n = "Input", A = V, P = T(0.025, 0.5), S = T(0.9, 0.62), PH = "Filter features...", PC3 = Xu, X = B, Z = 8 });
pu(zm);
local gm, Xm = Tu({ p = X, n = "Clear", A = K, P = T(0.985, 0.5), S = T(0.075, 0.74), V = false, Z = 9, du(true) }), { 45, - 45 };
  for Jm, Jm in ipairs(Xm) do
  Ju({ p = gm, n = "Arm", A = G, P = w, S = T(0.82, 0.2), R = Jm, B = S(64, 150, 255), Z = 10 });
end;
yu(gm, 1.12, 0.9);
  Cu(gm, function() if zm:IsFocused() then
  zm:ReleaseFocus();
end;
zm.Text = "";
end);
tu(zm, X, jm);
  gu(zm, "Text", function() gm.Visible = zm.Text ~= "";
    if not(Im.sbQuiet) then
      if Im.Cur then
      Im.Cur.q = zm.Text;
      Im:Search(zm.Text);
    end;
  end;
end);
Im.sbox = zm;
local X;
  local function jm() local zm, gm = 0.0749 / _u, 0.022 / _u;
  ru.Size = T(1, zm);
  local Xm = nu.AbsoluteSize.Y;
  local Jm = nu.AbsolutePosition.Y + Xm +(zm + gm) * Xm <= j.AbsoluteSize.Y;
    if Jm == X then
    return;
  end;
  X = Jm;
    if Jm then
    ru.AnchorPoint, ru.Position = h, T(0.5, 1 + gm);
    else
    ru.AnchorPoint, ru.Position = f(0.5, 1), T(0.5, - gm);
  end;
end;
gu(nu, "AbsolutePosition", jm);
gu(nu, "AbsoluteSize", jm);
  Pu(function() um.Size = a(1, 0, 0.125 / _u, 0);
  Dm.Position, Dm.Size = a(0.5687711238861084 / Bu, 0, 0.5, 0), a(0.8620089292526245 / Bu, 0, 0.7499999403953552, 0);
  mm.Position, mm.Size = a(1 - 0.04500001668930054 / Bu, 0, 0.4339999854564667, 0), a(0.06637302041053772 / Bu, 0, 0.6588137149810791, 0);
  Q.Position, Q.Size = T(1 - 0.002 / Bu, 1 - 0.005 / _u), T(0.05 / Bu, 0.05 / _u);
  local Q, nu = ipairs, Im.cols;
    for ru, ru in Q(nu) do
    ru.f.Position = a(ru.e < 0 and - 0.025 / Bu or 1 + 0.025 / Bu, 0, 0.558, 0);
    ru.f.Size = a(0.2612044513 / Bu, 0, 1, 0);
    ru.pd.PaddingTop = d(0.067 / _u, 0);
  end;
  X = nil;
  jm();
  Im:Reflow();
end);
j.Parent = Lm;
Im:Mgr();
return Im;
end;
  Au.Resize = function(j, X, Q) local nu = j.gui.AbsoluteSize;
    if nu.X <= 0 then
    return;
    elseif nu.Y <= 0 then
    return;
  end;
  j.size = T(v(X / nu.X, 0.2, 0.98), v(Q / nu.Y, 0.22, 0.98));
  j.main.Size = j.size;
  X, Q = N(1, j.size.X.Scale / j.base.X.Scale), N(1, j.size.Y.Scale / j.base.Y.Scale);
    if t(X - Bu) < 1.0E-4 then
      if t(Q - _u) < 1.0E-4 then
      return;
    end;
  end;
  Bu, _u = X, Q;
    for j, j in ipairs(Zu) do
    wu(j);
  end;
end;
  Au.Scale = function(j, X) local Q = j.gui.AbsoluteSize;
  j:Resize(j.base.X.Scale * Q.X * X, j.base.Y.Scale * Q.Y * X);
end;
  Au.Show = function(j, X) X = if X == nil then
  not j.open
  else
  X;
    if j.open == X then
    return;
  end;
  j.open = X;
  local Q, nu, Zu = j.main, j.rest, j.wt ~= nil;
    if j.wt then
    j.wt:Cancel();
  end;
  j.anim = true;
    if X then
      if not(Zu) then
      Q.Position = a(nu.X.Scale, nu.X.Offset, nu.Y.Scale + 0.245, nu.Y.Offset);
    end;
    Q.Size = j.size;
    j.wt = Gu(Q, { Position = nu }, 0.34, P);
    else
    bu();
    j.dragStop();
    Q.Size = j.size;
    j.wt = Gu(Q, { Position = a(nu.X.Scale, nu.X.Offset, 1.55, 0) }, 0.26, P, J.EasingDirection.In);
  end;
  local X = j.wt;
    local function Q(P) if j.wt == X then
    j.wt = nil;
      if P == J.PlaybackState.Completed then
      j.anim = false;
    end;
  end;
end;
X.Completed:Connect(Q);
end;
  Au.Reflow = function(j) local X, Q = ipairs, j.cols;
    for P, nu in X(Q) do
    local X = { };
      for Q, Q in ipairs(j.Tabs) do
        if Q.ci == P then
        X[#X + 1] = Q;
      end;
    end;
    P = #X;
      if P > 0 then
      local j = 0.1769230769230769;
      local Q = q(0.13, 0.895 * _u /(P +(P - 1) * j)) / _u;
      nu.ly.Padding = d(Q * j, 0);
        for j, P in ipairs(X) do
        P.btn.LayoutOrder, P.btn.Size = j, a(1, 0, Q, 0);
      end;
    end;
  end;
end;
  Au.Tab = function(j, X, Q, P) local nu = j;
  local j = setmetatable({ W = nu, Name = X, Disp = P or X, Sections = { }, q = "", ci = Q == "Right" and 2 or 1 }, Mu);
  j.btn, j.base = vu({ p = nu.cols[j.ci].f, n = P or X, S = a(1, 0, 0.13, 0), O = #nu.Tabs + 1, Text = P or X });
  local Q = au("ScrollingFrame", { p = nu.main, n = X .. "Page", a = true, A = G, T = 1, C = true, Z = 5, CanvasSize = e(0, 0), ScrollBarImageColor3 = p, ScrollingDirection = J.ScrollingDirection.Y, VerticalScrollBarInset = J.ScrollBarInset.None, V = false });
  j.page = Q;
  j.ly = au("UIListLayout", { p = Q, n = "ContentLayout", H = _, Y = n, G = d(0, 2) });
  au("UIPadding", { p = Q, n = "ContentPadding", PaddingLeft = d(0.014000000432133675, 0), PaddingRight = d(0.014000000432133675, 0) });
  local X = - 1;
    j.canvas = function() local P = Y(j.ly.AbsoluteContentSize.Y);
    local Zu = P > 0 and Y(P + N(8, Q.AbsoluteSize.Y * 0.06 / _u)) or 0;
      if t(Zu - X) >= 1 then
      X = Zu;
      Q.CanvasSize = e(0, Zu);
    end;
    P = N(0, Zu - Q.AbsoluteSize.Y);
      if Q.CanvasPosition.Y > P then
      Q.CanvasPosition = f(Q.CanvasPosition.X, P);
    end;
  end;
  gu(j.ly, "AbsoluteContentSize", j.canvas);
    gu(Q, "AbsoluteSize", function() Q.ScrollBarThickness = N(2, C(Q.AbsoluteSize.X * 0.006 / Bu + 0.5));
    j.canvas();
  end);
    Pu(function() local X, P = 0.1454 / _u, 1 - 0.01500005 / _u;
    Q.Position, Q.Size = a(0.5000000596046448, 0,(X + P) / 2, 0), a(0.9900000095367432, 0, P - X, 0);
  end);
    Cu(j.btn, function() nu:Select(j);
  end);
  nu.Tabs[#nu.Tabs + 1] = j;
  nu:Reflow();
    if not(nu.Cur) then
    nu:Select(j);
  end;
  return j;
end;
  Au.Select = function(j, X) if type(X) == "string" then
  local Q, P = ipairs, j.Tabs;
    for nu, nu in Q(P) do
      if nu.Name == X then
      X = nu;
      else
    end;
  end;
  else
end;
  if type(X) ~= "table" then
  return;
end;
bu();
  for Q, Q in ipairs(j.Tabs) do
  Q.page.Visible = Q == X;
  local P, nu = Q.base, { };
  nu.BackgroundColor3 = Q == X and S(64, 150, 255) or S(38, 41, 48);
  local bar = P:FindFirstChild("Bar");
    if bar then
    bar.BackgroundTransparency = Q == X and 0 or 1;
  end;
  Gu(P, nu, 0.14);
end;
j.Cur = X;
j.sbQuiet = true;
j.sbox.Text = X.q;
j.sbQuiet = false;
    task.defer(function() for j, j in ipairs(X.Sections) do
    j:Fit();
  end;
  X.canvas();
end);
wu(X.onOpen);
end;
local j = 0.97;
  local function X(Q) return a(j, 0, 0, Q);
end;
local Q, P, nu, _u, Zu, ru = 0.22, 0.09999999633202186, 0.67569, 0.3388905, 0.5388904999999999, 0.6192006943127453;
  Mu.Section = function(Mu, Im, Lm, um) local jm, Dm = Mu.W, Mu;
  local mm = setmetatable({ W = jm, t = Mu, Name = Im, Disp = um or Im, open = Lm ~= false, rows = { }, n = 0 }, Ou);
  mm.f = Ju({ p = Mu.page, n = Im .. "Section", T = 1, S = Su(0), AutomaticSize = J.AutomaticSize.Y, O = #Mu.Sections + 1, Z = 3, au("UIListLayout", { n = "SectionLayout", H = _, Y = n, G = d(0, 2) }) });
  local jm = lu({ p = mm.f, n = um or Im, A = G, O = 1, S = a(0.97, 0, 0, 36), x = um or Im, W = true, Z = 4 }, true);
  Ju({ p = mm.f, n = "Rule", A = h, P = T(0.485, 0.5), S = T(0.94, 0.006), B = S(56, 61, 72), T = 0.55, O = 2, Z = 4 });
  local zm = Ju({ p = jm, n = "ArrowClip", A = G, P = T(0.4, 0.5), S = e(1, 1), T = 1, C = true, Z = 6 });
  local gm, Xm = Ju({ p = zm, n = "Arrow", A = G, P = w, S = e(1, 1), T = 1, Z = 6 }), ipairs;
  Lm = { { Q + P * 2, nu + P * 2, H }, { Q, nu, A } };
    for Q, P in Xm(Lm) do
    Im, um = ipairs, { { _u, 45 }, { 1 - _u, - 45 } };
      for nu, nu in Im(um) do
      Ju({ p = gm, n = "Arm", A = G, P = T(nu[1], Zu), R = nu[2], S = T(P[2], P[1]), B = p, Z = 5 + Q, fu(P[3]) });
    end;
  end;
    local function Q() local P, nu = jm.AbsoluteSize.X, jm.AbsoluteSize.Y;
      if P <= 0 then
      return;
      elseif nu <= 0 then
      return;
    end;
    local _u, Zu = nu * 0.65, nu * 0.15;
    nu = _u * ru;
    zm.Size = e(_u * 1.35, _u * 1.35);
    zm.Position = a(0, N((P - q(jm.TextBounds.X, P)) / 2 - Zu - nu, nu), 0.5, 0);
    gm.Size = e(_u, _u);
  end;
    local function P() local nu, _u, Zu = Dm.page, zm.AbsolutePosition.Y, zm.AbsolutePosition.Y + zm.AbsoluteSize.Y;
    zm.Visible = _u >= nu.AbsolutePosition.Y and Zu <= nu.AbsolutePosition.Y + nu.AbsoluteSize.Y;
  end;
  gu(jm, "TextBounds", Q);
  gu(jm, "AbsoluteSize", Q);
  gu(jm, "AbsolutePosition", P);
  gu(Dm.page, "CanvasPosition", P);
    Cu(Tu({ p = jm, n = "SectionButton", S = i, Z = 8 }), function() mm:Expand(not mm.open);
  end);
  mm.hd = jm;
  mm.ar = gm;
  mm.g = Ju({ p = mm.f, n = "CollapsibleContent", T = 1, C = true, O = 2, S = Su(0), Z = 3 });
  mm.b = Ju({ p = mm.g, n = "Content", T = 1, S = Su(0), AutomaticSize = J.AutomaticSize.Y, Z = 3, au("UIListLayout", { n = "OptionLayout", H = _, Y = n }) });
    gu(mm.b, "AbsoluteSize", function() if not(mm.tw) then
    mm.g.Size = a(1, 0, 0, mm.open and mm.b.AbsoluteSize.Y or 0);
  end;
    if t(mm.b.AbsoluteSize.X -(mm.lw or 0)) > 0.5 then
    mm.lw = mm.b.AbsoluteSize.X;
    mm:Fit();
  end;
end);
  Pu(function() mm:Fit();
end);
Mu.Sections[#Mu.Sections + 1] = mm;
mm:Expand(mm.open, false);
  task.defer(function() mm:Fit();
  Q();
  P();
end);
return mm;
end;
  Ou.Fit = function(Q) local P = Q.f.AbsoluteSize.X;
  P = if P <= 0 then
  Q.t.page.AbsoluteSize.X
  else
  P;
    if P > 0 then
    Q.hd.Size = a(0.97, 0, 0, N(1, C(P / Bu * 0.97 / 16 + 0.5)));
  end;
    for P, P in ipairs(Q.rows) do
      if P.fit then
      P.fit();
    end;
  end;
end;
  Ou.Expand = function(Q, P, nu) bu();
  Q.open = P;
    if Q.tw then
    Q.tw:Cancel();
    Q.tw = nil;
  end;
  local Mu = Q.g;
  local _u = P and Q.b.AbsoluteSize.Y or 0;
  Mu.ClipsDescendants = true;
    if P then
    Mu.Visible = true;
  end;
    if nu == false then
    Mu.Size, Mu.Visible, Mu.ClipsDescendants, Q.ar.Rotation = Su(_u), P, not P, P and 0 or - 90;
    return;
  end;
  local nu, Zu = Q.ar, { };
  Zu.Rotation = P and 0 or - 90;
  Gu(nu, Zu, 0.24);
  local P = Gu(Mu, { Size = Su(_u) }, 0.28, F);
  Q.tw = P;
    local function nu() if Q.tw == P then
    Q.tw = nil;
    Mu.Visible, Mu.ClipsDescendants = Q.open, not Q.open;
    Mu.Size = a(1, 0, 0, Q.open and Q.b.AbsoluteSize.Y or 0);
  end;
end;
P.Completed:Connect(nu);
end;
  local function Q(P, nu, Mu) P.nt = Wu(lu({ p = P.m, n = "Note", A = V, P = T(0.025, 0.755), S = T(nu, 0.3), x = Mu, X = B, V = Mu ~= "", Z = 5 }));
end;
  local function P(Wu, nu, Mu) Wu.lb.Position, Wu.lb.Size = T(0.025, Mu and 0.34 or 0.5), T(nu, Mu and 0.432 or 0.64);
  Wu.ratio = Mu and 7.5 or 10;
end;
  Ou.Row = function(Wu, nu, Mu, _u, Zu) Wu.n = Wu.n + 1;
  local ru = { name = nu, sub = Mu };
  ru.ratio = Zu or 10;
  ru.hw = Mu and 0.9 or 1;
  local Im = Ju({ p = Wu.b, n = nu .. "CollapsibleContent", T = 1, C = true, O = Wu.n, S = a(ru.hw, 0, 0, 1), Z = 3 });
  local Lm = Ju({ p = Im, n = nu, A = h, P = y, S = X(1), T = 1, Z = 3 });
  Mu = nil;
    if _u then
    ru.head = Ju({ p = Lm, n = "Head", A = h, P = y, S = Su(1), T = 1, Z = 3 });
    Mu = ru.head;
    else
    Mu = Lm;
  end;
    if not(Zu) then
    ru.m = Ju({ p = Mu, n = "Main", A = G, P = w, S = T(1, 0.85), B = S(38, 41, 48), T = 0.04, Z = 3, eu(0.07, S(56, 61, 72)) });
    ru.lb = lu({ p = ru.m, n = "Label", A = V, P = T(0.025, 0.5), S = T(0.65, 0.64), x = nu, W = true, X = B, Z = 5 });
  end;
  ru.h = Im;
  ru.r = Lm;
    ru.fit = function() local nu = Wu.b.AbsoluteSize.X;
    nu = if nu <= 0 then
    Wu.t.page.AbsoluteSize.X
    else
    nu;
      if nu <= 0 then
      return;
    end;
      if ru.dd then
      return ru.dd();
    end;
      if not(ru.ratio) then
      return;
    end;
    Lm.Size = a(j, 0, 0, N(1, C(nu * j / Bu / ru.ratio *(ru.lines or 1) + 0.5)));
  end;
    gu(Lm, "AbsoluteSize", function() if ru.shown ~= false then
      if not(ru.ht) then
      Im.Size = a(ru.hw, 0, 0, Lm.AbsoluteSize.Y);
    end;
  end;
end);
  ru.apply = function(nu) local Mu = ru.hide;
  local _u, Zu = not Mu;
    if Mu then
    Zu = _u;
    else
    local _u = ru.when;
    local um = not _u;
      if _u then
      local _u, jm = ru.wf and ru.wf(ru.when.Value);
        if _u then
        jm = _u;
        else
        local _u = ru.wf;
        jm = if _u then
        not _u
        else
        ru.when.Value == true;
      end;
      Zu = jm and ru.when.row.shown ~= false;
      else
      Zu = um;
    end;
  end;
    if ru.q ~= nil then
    ru.qv = Zu;
    Im.Visible = ru.q and Zu;
    return;
  end;
    if ru.shown == Zu then
    return;
  end;
  ru.shown = Zu;
    if not(Zu) then
      if ru.close then
      ru.close();
    end;
  end;
    if ru.ht then
    ru.ht:Cancel();
    ru.ht = nil;
  end;
  Mu = a(ru.hw, 0, 0, Zu and Lm.AbsoluteSize.Y or 0);
    if Zu then
    Im.Visible = true;
  end;
    if nu == false then
    Im.Size = Mu;
    Im.Visible = Zu;
    else
    local _u = Gu(Im, { Size = Mu }, 0.28, F);
    ru.ht = _u;
      local function Mu() if ru.ht == _u then
      ru.ht = nil;
      Im.Visible = ru.shown;
        if ru.shown then
        Im.Size = a(ru.hw, 0, 0, Lm.AbsoluteSize.Y);
      end;
    end;
  end;
  _u.Completed:Connect(Mu);
end;
  if ru.o and ru.o.kids then
    for Mu, Mu in ipairs(ru.o.kids) do
    Mu.apply(nu);
  end;
end;
end;
Wu.rows[#Wu.rows + 1] = ru;
task.defer(ru.fit);
return ru;
end;
  Ou.Reg = function(Wu, nu, Mu, _u) local Zu = Wu.W;
  Mu.Name, Mu.Type, Mu.row, Mu.Tab, Mu.Sec = nu.name, _u, nu, Wu.t.Name, Wu.Name;
  Mu.Section = Wu;
  Mu.Path = Wu.t.Name .. " > " .. Wu.Name .. " > " .. nu.name;
  Mu.ls = { };
  nu.o = Mu;
    if not(Wu.noReg) then
    Zu.Opts[#Zu.Opts + 1] = Mu;
    Zu.ByPath[Mu.Path] = Mu;
  end;
  local Wu = Mu.Set;
    Mu.Set = function(_u, ru, Im) Wu(_u, ru, Im);
      for Wu, Wu in ipairs(_u.ls) do
      wu(Wu, _u.Value);
    end;
      if _u.kids then
        for Wu, Wu in ipairs(_u.kids) do
        Wu.apply();
      end;
    end;
      if not(_u.Skip) then
        if not(Zu.busy) then
        Zu:Dirty();
      end;
    end;
    wu(Zu.qRefresh, _u);
  end;
    Mu.Visible = function(Wu, Wu) nu.hide = not Wu;
    nu.apply();
  end;
    Mu.When = function(Wu, _u, Zu) nu.when = _u;
    nu.wf = Zu;
    _u.kids = _u.kids or { };
    table.insert(_u.kids, nu);
      if not(nu.sub) then
      nu.hw = 0.96;
      nu.h.Size = a(0.96, 0, 0, nu.h.Size.Y.Offset);
    end;
    nu.apply(false);
    return Wu;
  end;
    Mu.Note = function(Wu, Wu) if nu.setNote then
    nu.setNote(Wu);
    elseif nu.nt then
    nu.nt.Text = c(Wu or "");
  end;
end;
  Mu.Title = function(Wu, _u) nu.lb.Text = c(_u);
  Wu.Disp = c(_u);
end;
  if Mu.Def == nil then
  Mu.Def = qu(Mu.Value);
end;
nu.apply(false);
return Mu;
end;
  Ou.Toggle = function(Wu, nu, Mu, _u, Zu, ru) local Im = Wu:Row(nu, ru);
  P(Im, Zu and 0.62 or 0.72, Zu ~= nil);
    if Zu then
    Q(Im, 0.799, Zu);
  end;
  local nu, ru = Nu(Im.m, 0.5, 0.915, 0.142, Zu and 0.5625 or 0.75, 3);
  local Zu = { };
  Zu.Value = Mu == true;
    Zu.Set = function(Mu, Lm, um) Lm = Lm == true;
    Mu = Lm ~= Zu.Value;
    Zu.Value = Lm;
    ru(Lm);
      if um then
      elseif Mu then
      wu(_u, Lm);
      elseif um == false then
      wu(_u, Lm);
    end;
  end;
    Cu(Tu({ p = nu, n = "Button", A = G, P = w, S = i, Z = 99 }), function() Zu:Set(not Zu.Value);
  end);
  ru(Zu.Value, false);
  Wu:Reg(Im, Zu, "toggle");
    if Zu.Value then
    wu(_u, true);
  end;
  return Zu;
end;
  local function Wu(nu) nu = tonumber(nu);
    if not(nu) then
    return 0;
  end;
    for Mu = 0, 6, 1 do
    local _u = 10 ^ Mu;
      if t(nu * _u - math.round(nu * _u)) < 1.0E-6 then
      return Mu;
    end;
  end;
  return 6;
end;
  Ou.Slider = function(nu, Mu, _u, Zu, ru, Im, Lm, um, jm, Dm) local mm, zm = Lm == "log";
    if mm then
    um, Lm = 0.01, nil;
    _u, Zu, zm = 0, ou, Lm;
    else
    zm = Lm;
  end;
  local ou = nu:Row(Mu, Dm);
  local Mu = N(Wu(um), Wu(_u), Wu(Zu), Wu(ru));
  local Wu = mm or Mu > 0;
  local Lm = Wu and v(N(1, Mu), 1, 6) or 0;
    local function Mu(Dm) Dm = tonumber(Dm) or 0;
      if not(Wu) then
      return math.round(Dm);
    end;
    local gm = 10 ^ Lm;
    return math.round(Dm * gm) / gm;
  end;
  _u, Zu = Mu(_u), Mu(Zu);
  local Dm = Wu and N(10 ^(- Lm), Mu(t(tonumber(um) or 10 ^(- Lm)))) or N(1, math.round(t(tonumber(um) or 1)));
  local um, gm = ou.m, c(jm or "");
  Q(ou, 0.48, gm);
  local jm = au("TextBox", { p = um, n = "Value", A = V, P = T(0.525, 0.5), S = T(0.095, 0.56), B = W, T = 0.6, Z = 5, au("UIPadding", { n = "ValuePadding" }) });
  pu(jm);
  eu(0.1).Parent = jm;
  local Xm = Ju({ p = um, n = "Slider", a = true, A = G, P = T(0.8075, 0.5), S = T(0.345, 0.45), B = W, T = 0.6, Z = 3, eu(0.1) });
  local um = Ju({ p = Xm, n = "Bar", a = true, A = V, P = T(0, 0.5), S = T(0.5, 1), B = p, Z = 4, fu(x, "AccentGradient") });
  local Jm, Sm = Ju({ p = Xm, n = "Hold", a = true, A = G, P = w, S = T(0.115, 1.2), B = S(89, 89, 89), T = 1, Z = 5, eu(0.09, S(39, 39, 39)), Ju({ n = "Color", A = h, P = y, S = i, B = p, Z = 6 }) }), { Value = _u, Unit = zm, Min = _u, Max = Zu };
    local function am(Tm) if mm then
    return Uu(Tm);
  end;
  return Wu and string.format("%." .. Lm .. "f", Tm) or c(math.round(Tm));
end;
  local function Uu(Tm) local em, fm = #Tm:gsub("<.->", ""), zm ~= nil;
  Tm = v((fm and 0.125 or 0.095) + N(0, em -(fm and 7 or 5)) * 0.0095, fm and 0.125 or 0.095, fm and 0.195 or 0.175);
  local dm, pm = 0.62 - Tm, gm ~= "";
  em = pm and 0.75 or 1;
  jm.Position, jm.Size, Xm.Size = T(dm, 0.5), T(Tm, 0.56 * em), T(0.345, 0.45 * em);
  P(ou, q(fm and 0.43 or 0.45, N(0.28, dm - 0.045)), pm);
  ou.nt.Size = T(N(0.2, dm - 0.045), 0.3);
end;
  local function gm() local Tm = v(Sm.Max > Sm.Min and(Sm.Value - Sm.Min) /(Sm.Max - Sm.Min) or 0, 0.0575, 0.9425);
  um.Size, Jm.Position = T(Tm, 1), T(Tm, 0.5);
    if jm:IsFocused() then
    return;
  end;
  local Tm = Qu(p, am(Sm.Value)) ..(zm and Qu(l, zm) or "");
  jm.RichText = true;
  jm.Text = Tm;
  Uu(Tm);
end;
  Sm.Set = function(Qu, zm, Tm) zm = v(tonumber(zm) or Sm.Value, Sm.Min, Sm.Max);
  zm = if zm > Sm.Min then
    if zm < Sm.Max then
    v(Mu(Sm.Min + C((zm - Sm.Min) / Dm + 0.5) * Dm), Sm.Min, Sm.Max)
    else
    zm
    else
    zm;
    Qu = zm ~= Sm.Value;
    Sm.Value = zm;
    gm();
      if Tm then
      elseif Qu then
      wu(Im, mm and Hu(zm) or zm);
    end;
  end;
    Sm.Places = function(Qu) return Wu, Lm;
  end;
    local function Wu(Qu) Sm:Set(Sm.Min +(Sm.Max - Sm.Min) * v((Qu.Position.X - Xm.AbsolutePosition.X) / N(Xm.AbsoluteSize.X, 1), 0, 1));
  end;
  hu({ Xm, um, Jm }, Wu, Wu);
    zu(jm.Focused, function() D(jm, 0.42, 0.16);
    jm.RichText, jm.Text = false, mm and xu(Sm.Value) or am(Sm.Value);
    Uu(jm.Text);
      task.defer(function() if jm:IsFocused() then
      jm.SelectionStart, jm.CursorPosition = 1, #jm.Text + 1;
    end;
  end);
end);
  gu(jm, "Text", function() if jm:IsFocused() then
  Uu(jm.Text);
end;
end);
  zu(jm.FocusLost, function() D(jm, 0.6, 0.16);
  local Wu = mm and Ru(jm.Text) or tonumber((jm.Text:gsub(",", "."):gsub("[^%d%.%-]", "")));
    if Wu then
    Sm:Set(Wu);
  end;
  gm();
end);
Sm.Value = v(tonumber(ru) or _u, _u, Zu);
gm();
ou.vb = jm;
ou.tr = Xm;
nu:Reg(ou, Sm, "slider");
return Sm;
end;
  local function Wu(nu, ou, Qu, Uu, Hu, xu) local Ru, Mu = nu.main, Hu();
  local Hu = Ju({ p = Ru, n = "Picker", A = f(0.5, 1), P = T(0.5, 2), S = T(0.985, 0.865), B = S(17, 17, 21), T = 0, Z = 150, C = true, eu(0.006) });
  Gu(Hu, { Position = T(0.5, 0.99) }, 0.3, F);
  local _u, Zu = Ru.AbsoluteSize.Y * 0.865, Ru.AbsoluteSize.X * 0.985;
  local ru, Im, Lm = _u / 100, S(255, 214, 90), S(70, 70, 78);
    local function um(jm, Dm) au("UITextSizeConstraint", { p = jm, MaxTextSize = C(Dm) });
    return jm;
  end;
  um(lu({ p = Hu, n = "Title", A = V, P = a(0, ru * 3, 0, ru * 5.5), S = a(0.6, 0, 0, ru * 7), x = Qu, Z = 152 }, o), ru * 6).TextXAlignment = B;
  local jm = um(lu({ p = Hu, n = "Count", A = K, P = a(1, - ru * 13, 0, ru * 5.5), S = a(0.3, 0, 0, ru * 4.5), x = "", Z = 152 }), ru * 4);
  jm.TextXAlignment = J.TextXAlignment.Right;
  jm.TextColor3 = Xu;
  local Dm, mm, zm, gm, Xm = vu({ p = Hu, n = "Close", P = a(1, - ru * 6, 0, ru * 5.5), S = e(ru * 7, ru * 7), Text = "X", Z = 153 }), ru * 11, Uu and ru * 12 or ru * 2;
    if #Mu >= 5 then
    gm = pu(au("TextBox", { p = Ju({ p = Hu, n = "Search", P = e(ru * 3, mm), S = a(1, - ru * 6, 0, ru * 7), B = W, T = 0.45, Z = 152, eu(0.04) }), n = "Input", A = G, P = w, S = T(0.95, 0.62), PH = "Search...", PC3 = Xu, Z = 153 }));
    gm.TextXAlignment = B;
    mm, Xm = mm + ru * 9, gm;
    else
    Xm = gm;
  end;
  local gm, Jm, Sm, am = au("ScrollingFrame", { p = Hu, n = "Rows", P = e(ru * 3, mm), S = a(1, - ru * 4.5, 0, _u - mm - zm), T = 1, Z = 151, ScrollBarThickness = C(ru * 0.9), ScrollBarImageColor3 = p, CanvasSize = e(0, 0), AutomaticCanvasSize = J.AutomaticSize.Y, ScrollingDirection = J.ScrollingDirection.Y }), Zu > ru * 120 and 2 or 1, ru * 14, ru * 1.8;
  au("UIGridLayout", { p = gm, CellSize = a(1 / Jm, - am *(Jm - 1) / Jm - ru * 1.5 / Jm, 0, Sm), CellPadding = e(am, am), SortOrder = n });
  au("UIPadding", { p = gm, PaddingTop = d(0, 2), PaddingLeft = d(0, 2), PaddingBottom = d(0, ru) });
  local _u, mm = { }, false;
      local function Tm(em) for fm, dm in next, _u, nil do
      local pm = xu(fm);
        if pm ~= dm.on then
        dm.on = pm;
        fm = pm and 0.78 or 0;
          if em then
          Gu(dm.fill, { Size = T(fm, fm) }, 0.12);
          local xu, em = dm.s, { };
          em.Color = pm and l or Lm;
          Gu(xu, em, 0.12);
          xu, em = dm.acc, { };
          em.Size = T(pm and 0.012 or 0, 1);
          Gu(xu, em, 0.12);
            if pm then
            dm.is.Scale = 0.85;
            Gu(dm.is, { Scale = 1 }, 0.25, J.EasingStyle.Back);
          end;
          else
          dm.fill.Size, dm.s.Color, dm.acc.Size = T(fm, fm), pm and l or Lm, T(pm and 0.012 or 0, 1);
        end;
      end;
    end;
    jm.Text = Uu and #ou.Value .. " / " .. #Mu .. " selected" or "";
  end;
    local function xu() if mm then
    return;
  end;
  mm = true;
    if nu.closeDD == xu then
    nu.closeDD = nil;
  end;
  Gu(Hu, { Position = T(0.5, 2) }, 0.22, F);
    task.delay(0.23, function() Hu:Destroy();
  end);
end;
nu.closeDD = xu;
  for jm, mm in ipairs(Mu) do
  local em = Tu({ p = gm, n = "Row", O = jm, B = S(32, 32, 38), T = 0, Z = 152 });
  Ru, jm = { b = em, s = au("UIStroke", { p = em, Thickness = math.max(1, ru * 0.25), Color = Lm, ApplyStrokeMode = r }), acc = Ju({ p = em, n = "Accent", S = T(0, 1), B = p, Z = 153, fu(x) }) }, au("ImageLabel", { p = em, n = "Icon", A = V, P = a(0, ru * 1.6, 0.5, 0), S = e(Sm * 0.82, Sm * 0.82), T = 1, Z = 153 });
  jm.Image, jm.ScaleType = ou.Icons[mm] or "", J.ScaleType.Fit;
  Ru.is = au("UIScale", { p = jm });
  zm, jm = c(mm):match("^(.-)%s*(%b())$");
  zm = zm and zm ~= "" and zm or c(mm);
  am, Jm = ou.Notes and ou.Notes[mm] or jm and jm:sub(2, - 2), ru * 2.6 + Sm * 0.82;
  local Lm = um(lu({ p = em, n = "Label", A = V, P = a(0, Jm, am and 0.34 or 0.5, 0), S = a(1, - Jm - Sm * 0.75, am and 0.42 or 0.5, 0), x = zm, Z = 153 }), ru * 4.4);
  Lm.TextXAlignment = B;
    pcall(function() local jm = nu.OptStyle and nu.OptStyle(mm, Qu);
      if jm then
        if jm.col then
        Lm.TextColor3 = jm.col;
      end;
    end;
  end);
    if am then
    Zu = um(lu({ p = em, n = "Price", A = V, P = a(0, Jm, 0.74, 0), S = a(1, - Jm - Sm * 0.75, 0.3, 0), x = am, Z = 153 }), ru * 3.3);
    Zu.TextXAlignment = B;
    Zu.TextColor3 = Im;
  end;
  Ru.fill = Ju({ p = Ju({ p = em, n = "Tick", A = K, P = a(1, - ru * 2, 0.5, 0), S = e(Sm * 0.42, Sm * 0.42), B = W, T = 0.3, Z = 153, eu(0.12) }), n = "Fill", A = G, P = w, S = T(0, 0), B = p, Z = 154, fu(x, "AccentGradient") });
    zu(em.MouseEnter, function() Gu(em, { BackgroundColor3 = S(44, 44, 52) }, 0.1);
  end);
    zu(em.MouseLeave, function() Gu(em, { BackgroundColor3 = S(32, 32, 38) }, 0.1);
  end);
    Cu(em, function() if Uu then
    local nu = table.clone(ou.Value);
    local Qu = table.find(nu, mm);
      if Qu then
      table.remove(nu, Qu);
      else
      nu[#nu + 1] = mm;
    end;
    ou:Set(nu);
    Tm(true);
    else
    ou:Set(mm);
    Tm(true);
    task.delay(0.12, xu);
  end;
end);
_u[mm] = Ru;
end;
  if Xm then
    gu(Xm, "Text", function() local nu =(Xm.Text:match("^%s*(.-)%s*$") or ""):lower();
      for Qu, Ru in next, _u, nil do
      Ru.b.Visible = nu == "" or Qu:lower():find(nu, 1, true) ~= nil;
    end;
  end);
end;
  if Uu then
    um, Zu = ru * 24, { { "All", function() ou:Set(table.clone(Mu));
    Tm(true);
  end
    }, { "None", function() ou:Set({ });
    Tm(true);
  end
  }, { "Done", xu } };
    for nu, ou in ipairs(Zu) do
    Cu(vu({ p = Hu, n = ou[1], P = a(1, - ru * 3 - um / 2 -(3 - nu) *(um + ru * 2), 1, - ru * 6), S = e(um, ru * 8), Text = ou[1], Z = 153 }), ou[2]);
  end;
end;
Cu(Dm, xu);
Tm(false);
end;
  Ou.Dropdown = function(nu, ou, Qu, Uu, Hu, xu, Ru, Mu, _u) local Zu = nu.W;
  local ru = nu:Row(ou, Mu, true);
  local Im = Tu({ p = ru.m, n = "Dropdown", A = G, P = T(0.845, 0.5), S = T(0.28, 0.62), B = S(48, 52, 61), T = 0.04, Z = 6, eu(0.1, S(56, 61, 72)) });
  yu(Im, 1.025, 0.975);
  local Lm = c(Ru or "");
  Q(ru, 0.66, Lm);
  P(ru, 0.65, Lm ~= "");
    if Lm ~= "" then
    Im.Size = T(0.28, 0.465);
  end;
  local um = lu({ p = Im, n = "Value", A = G, P = T(0.405, 0.5), S = T(0.7, 0.58), W = true, Z = 7 });
  Ju({ p = Im, n = "Divider", A = G, P = T(0.8, 0.5), S = T(0.014, 0.66), B = W, T = 0.3, Z = 7 });
  local jm = iu(Im, l, T(0.888, 0.5), T(0.16, 0.56), 7);
  local Dm, mm, zm, gm, Xm, Jm, Sm, am, Tm, em, fm = Ju({ p = ru.r, n = "Menu", A = h, P = a(0.5, 0, 0, 0), S = Su(0), T = 1, C = true, V = false, Z = 6 }), { Multi = xu, Options = Qu, Empty = "None" }, false, { }, "";
  local dm, pm, Wm, lm = 0, 0, 0, 0;
    local function Gm() local Vm = { };
      for Km, hm in ipairs(type(mm.Options) == "function" and mm.Options() or mm.Options) do
      Vm[Km] = c(hm);
    end;
    return Vm;
  end;
    local function Vm(Km) if xu then
    return table.find(mm.Value, Km) ~= nil;
  end;
  return mm.Value == Km;
end;
  local function Km() return xu and #mm.Value or(mm.Value ~= nil and 1 or 0);
end;
  local function hm(wm) if xu then
  local ym = #mm.Value;
  um.Text = ym == 0 and mm.Empty or ym == 1 and c(mm.Value[1]) or ym .. " selected";
  else
  um.Text = c(mm.Value or "");
end;
local um = gm;
  for ym, ym in next, um, nil do
  ym.paint(wm);
end;
  if Tm then
  wm = Km();
  em.Text = xu and wm > 0 and _u[2] .. " (" .. wm .. ")" or _u[2];
  um = wm > 0 and 0 or 0.45;
  em.TextTransparency = um;
  em:FindFirstChildOfClass("UIStroke").Transparency = um;
    for wm, wm in ipairs(fm) do
    wm.BackgroundTransparency = um;
  end;
end;
end;
  local function um() local wm, ym, im = { }, ipairs, I[118](Gm());
    for km, Cm in ym(I:Vy(im)) do
    km = gm[Cm];
      if km then
      km.b.Visible = Xm == "" or Cm:lower():find(Xm, 1, true) ~= nil;
        if km.b.Visible then
        wm[#wm + 1] = km;
      end;
    end;
  end;
    if mm.empty then
    mm.empty.Visible = #wm == 0;
  end;
  return wm;
end;
  local function wm(ym) local im = dm;
  local km, Cm, vm, Nm = a(1, 0, 0, im +(zm and Wm + pm or 0)), lm * 2, zm;
    if vm then
    im = pm;
    Nm = im + lm * 2;
    else
    Nm = vm;
  end;
  im = a(1, Cm, 0, Nm or 0);
    if ru.rt then
    ru.rt:Cancel();
    ru.mt:Cancel();
  end;
    if zm then
    Dm.Visible = true;
  end;
    if ym then
    ru.rt, ru.mt = Gu(ru.r, { Size = X(km.Y.Offset) }, 0.26, F), Gu(Dm, { Size = im }, 0.26, F);
      if not(zm) then
        ru.mt.Completed:Connect(function(ym) if ym == J.PlaybackState.Completed then
          if not(zm) then
          Dm.Visible = false;
        end;
      end;
    end);
  end;
  else
  Cm, Nm, vm = ru.r, X(km.Y.Offset), zm;
  Cm.Size = Nm;
  Dm.Size = im;
  Dm.Visible = vm;
end;
end;
  local function X(ym) local im = ru.r.AbsoluteSize.X;
    if im <= 0 then
    return;
  end;
  local km = im / Bu;
  local Cm = km / 10;
  dm = Lm ~= "" and km / 7.5 or Cm;
  km = Cm * 0.62;
  local Lm, vm = km * 0.12, Cm * 0.15;
  lm, Wm = Lm, vm;
  ru.head.Size = Su(dm);
  Cm = dm;
  Dm.Position = a(0.5, 0, 0, Cm - dm * 0.075 + Wm - lm);
    if zm then
    elseif ym then
    else
    return wm(false);
  end;
  vm = gm;
    for dm, dm in next, vm, nil do
    dm.aw = km * 0.17;
  end;
  vm, Lm = 0, 0;
    if am then
    vm = km * 0.8 + Wm;
    am.Position, am.Size = e(lm, lm), e(im, km * 0.8);
    else
  end;
    if Jm then
    Lm = km + Wm;
    local dm, Nm, qm, tm = Jm, Jm, e(lm, lm + vm), e(im, km);
    dm.Position = qm;
    Nm.Size = tm;
    else
  end;
  local dm, Nm = lm + vm + Lm, um();
    if #Nm == 0 then
      if mm.empty then
      mm.empty.Position, mm.empty.Size = e(lm, dm), e(im, km);
    end;
    pm = vm + Lm + km;
    else
    Cm = v(q(4, C((im + Wm) /(km * 2.2 + Wm))), 1, #Nm);
    local um, qm = Y(#Nm / Cm),(im -(Cm - 1) * Wm) / Cm;
    pm = vm + Lm + um * km + N(um - 1, 0) * Wm;
      for Lm, um in ipairs(Nm) do
      local vm, tm =(Lm - 1) // Cm,(Lm - 1) % Cm;
      local Ym, cm, nm, sm = q(Cm, #Nm - vm * Cm), um.b, um.b, lm;
      um, Lm = e(sm +(im -(Ym * qm +(Ym - 1) * Wm)) / 2 + tm *(qm + Wm), dm + vm *(km + Wm)), e(qm, km);
      cm.Position = um;
      nm.Size = Lm;
    end;
  end;
    if Tm then
    Cm = lm;
    Tm.Position, Tm.Size = e(Cm + im / 2, lm + pm + Wm + km / 2), e(q(im, N(km * 3.6, im * 0.42)), km);
    Nm = pm;
    pm = Nm +(Wm + km);
  end;
  hm(false);
  wm(ym);
end;
  ru.dd = function() X(false);
end;
local Lm = 0;
  gu(ru.r, "AbsoluteSize", function() local um = ru.r.AbsoluteSize.X;
    if t(um - Lm) >= 0.5 then
    Lm = um;
    X(false);
  end;
end);
  local function Lm() local um = gm;
    for dm, dm in next, um, nil do
    dm.b:Destroy();
  end;
  gm = { };
  um = Gm();
    if #um >= 5 then
      if not(Jm) then
      Jm = Ju({ p = Dm, n = "Search", B = W, T = 0.6, Z = 7, eu(0.07) });
      Sm = pu(au("TextBox", { p = Jm, n = "Input", A = G, P = w, S = T(0.94, 0.56), PH = "Search...", PC3 = Xu, Z = 9 }));
        gu(Sm, "Text", function() Xm =(Sm.Text:match("^%s*(.-)%s*$") or ""):lower();
        X(true);
      end);
    end;
  end;
    if not(mm.empty) then
    mm.empty = lu({ p = Dm, n = "Empty", x = "No match", t = 0.4, V = false, Z = 9 });
  end;
    for Jm, dm in ipairs(um) do
    local um = Tu({ p = Dm, n = "Option" .. Jm, O = Jm, B = W, T = 0.45, Z = 7, eu(0.07) });
    local pm, Wm, lm, wm = { b = um, aw = 0 }, false;
      if xu then
      wm = Ju({ p = Ju({ p = um, n = "Tick", A = V, P = T(0.055, 0.5), S = T(0.16, 0.44), B = W, T = 0.3, Z = 8, eu(0.12), du(1, true) }), n = "Fill", A = G, P = w, S = T(0, 0), B = p, Z = 9, fu(x, "AccentGradient") });
      else
      lm = Ju({ p = um, n = "Accent", A = V, P = T(0, 0.5), S = T(0, 1), B = p, Z = 8, fu(x, "AccentGradient") });
    end;
    local x = lu({ p = um, n = "Label", A = G, P = T(xu and 0.56 or 0.5, 0.5), S = T(xu and 0.62 or 0.78, 0.56), x = dm, W = true, Z = 9 });
      local du, ym = pcall(function() return Zu.OptStyle and Zu.OptStyle(dm, mm.Title or mm.Name);
    end);
      if du then
        if ym then
          if ym.grad then
          x.TextColor3, x.FontFace = Color3.new(1, 1, 1), Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold);
            if not(x.TextScaled) then
            x.TextSize = x.TextSize + 3;
          end;
          ym.grad:Clone().Parent = x;
          Jm = x:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke");
          Jm.Color = Color3.new(0, 0, 0);
          Jm.Transparency = 0;
          Jm.Parent = x;
            if not(x.TextScaled) then
            Jm.Thickness = 1.8;
          end;
          else
          local du = ym.img;
        end;
      end;
    end;
      pm.paint = function(du) local Jm = Vm(dm);
      local ym, im = Jm and 0.85 or 0, Jm and 0.2 or(Wm and 0.3 or 0.45);
      local km = wm and T(ym, ym) or a(0, Jm and pm.aw or 0, 1, 0);
        if du then
        D(um, im, 0.12);
        Gu(lm or wm, { Size = km }, 0.12);
        else
        um.BackgroundTransparency,(lm or wm).Size = im, km;
      end;
      x.TextTransparency = Jm and 0 or 0.15;
    end;
      zu(um.MouseEnter, function() Wm = true;
      pm.paint(true);
    end);
      zu(um.MouseLeave, function() Wm = false;
      pm.paint(true);
    end);
      Cu(um, function() if xu then
      local x = table.clone(mm.Value);
      local du = table.find(x, dm);
        if du then
        table.remove(x, du);
        else
        x[#x + 1] = dm;
      end;
        if _u then
        mm.Value = x;
        hm(true);
        else
        mm:Set(x);
      end;
      elseif _u then
      mm.Value = dm;
      hm(true);
      else
      mm:Set(dm);
      Zu.closeDD();
    end;
  end);
  gm[dm] = pm;
end;
end;
  if _u then
  am = lu({ p = Dm, n = "Hint", x = _u[1], W = true, t = 0.28, Z = 9 });
  Qu, Mu, Ru = nil;
  Tm, Qu, em, Mu, Ru = vu({ p = Dm, n = "Apply", S = e(0, 0), Z = 9, full = true, Text = _u[2], LSize = T(0.88, 0.56), wrap = true, h = 1.03 });
  fm = { Mu, Ru };
    Cu(Tm, function() if Km() == 0 then
      if xu then
      return;
    end;
  end;
  Zu.closeDD();
  wu(Hu, mm.Value);
end);
  else
end;
  local function x(du) if zm == du then
  return;
end;
  if du then
  bu();
  Lm();
  Xm = "";
    if Sm then
    Sm.Text = "";
  end;
    function Zu.closeDD() x(false);
  end;
  else
    if Sm then
    Sm:ReleaseFocus();
  end;
  Zu.closeDD = nil;
end;
zm = du;
Gu(jm, { Rotation = du and 180 or 0 }, 0.22);
D(Im, du and 0.42 or 0.6, 0.16);
X(true);
end;
  ru.close = function() x(false);
end;
  Cu(Im, function() if mm.Icons then
  bu();
  return Wu(Zu, mm, ou, xu, Gm, Vm);
end;
x(not zm);
end);
  mm.Set = function(x, du, Wu) x = mm.Value;
    if xu then
    local ou, Ru = { }, { };
      for Mu, Mu in ipairs(Gm()) do
      Ru[Mu] = true;
    end;
      for Mu, Zu in next, type(du) == "table" and du or du ~= nil and { du } or { }, nil do
      local Im = type(Mu) == "string" and Zu == true and Mu or c(Zu);
        if Ru[Im] or type(mm.Options) == "function" then
          if not(table.find(ou, Im)) then
          ou[#ou + 1] = Im;
        end;
      end;
    end;
    mm.Value = ou;
    else
    local ou, Ru = Gm(), du ~= nil and c(du) or nil;
    mm.Value = Ru and(table.find(ou, Ru) or type(mm.Options) == "function") and Ru or mm.Value or mm.Def or ou[1];
  end;
  hm(false);
  if(if Wu then
  not Wu
  else
  not _u) and(xu and Eu(x) ~= Eu(mm.Value) or(if xu then
  not xu
  else
    x ~= mm.Value)) then
    wu(Hu, mm.Value);
  end;
end;
  mm.Refresh = function(x, x) mm.Options = x;
    if zm then
    Lm();
    X(false);
  end;
end;
  if xu then
  Qu = { };
    for X, X in ipairs(type(Uu) == "table" and Uu or { }) do
    Qu[#Qu + 1] = c(X);
  end;
  mm.Value = Qu;
  else
  mm.Value = Uu ~= nil and c(Uu) or Gm()[1];
end;
hm(false);
nu:Reg(ru, mm, xu and "multidropdown" or "dropdown");
return mm;
end;
  Ou.Input = function(X, x, du, Wu, nu, ou) local Qu = X:Row(x, ou);
  ou = Ju({ p = Qu.m, n = "Field", A = G, P = T(0.845, 0.5), S = T(0.28, 0.62), B = S(48, 52, 61), T = 0.04, Z = 4, eu(0.1, S(56, 61, 72)) });
  local Uu, Hu = Ju({ p = ou, n = "Underline", A = f(0.5, 1), P = T(0.5, 1), S = T(0, 0.11), B = p, Z = 6 }), pu(au("TextBox", { p = ou, n = "Input", A = G, P = w, S = T(0.9, 0.56), PH = du or "Type...", PC3 = Xu, Z = 5 }));
  x = c(nu or "");
  Q(Qu, 0.66, x);
  P(Qu, 0.65, x ~= "");
    if x ~= "" then
    ou.Size = T(0.28, 0.465);
  end;
  local x = { Value = "" };
    x.Set = function(du, nu, xu) nu = c(nu or ""):match("^%s*(.-)%s*$");
    du = nu ~= x.Value;
    x.Value = nu;
    Hu.Text = nu;
      if xu then
      elseif du then
      wu(Wu, nu);
    end;
  end;
    tu(Hu, ou, Uu, function() x:Set(Hu.Text);
  end);
  Qu.fd = ou;
  X:Reg(Qu, x, "input");
  return x;
end;
  Ou.Button = function(X, x, du, Wu, nu, ou, Qu) local Uu, Hu = X:Row(x, Qu), du or "Click";
  local x = ou or "Clicked!";
  local du, ou, ou = vu({ p = Uu.m, n = "Action", P = T(0.8846889218690012, 0.5), S = T(0.20062215626239777, nu and 0.51 or 0.68), Z = 6, Text = Hu, LSize = T(0.9, 0.62), wrap = true });
    if nu then
    P(Uu, 0.62, true);
    Q(Uu, 0.7393778, nu);
  end;
  local nu, Qu = { Skip = true }, false;
    nu.Set = function(xu)
  end;
    nu.Press = function(xu) local xu = du:FindFirstChildOfClass("UIScale");
    Gu(xu, { Scale = 0.96 }, 0.055);
      task.delay(0.07, function() if xu.Parent then
      Gu(xu, { Scale = 1 }, 0.09);
    end;
  end);
    if not(Qu) then
      if x ~= "" then
      Qu = true;
      ou.Text = x;
        task.delay(0.9, function() ou.Text = Hu;
        Qu = false;
      end);
    end;
  end;
  wu(Wu);
end;
  Cu(du, function() nu:Press();
end);
X:Reg(Uu, nu, "button");
return nu;
end;
  Ou.Text = function(X, x, du, Wu) local nu = X:Row(x, Wu);
  nu.lb.Size = T(0.94, 0.64);
  Q(nu, 0.94, "");
    nu.setNote = function(Q) local Wu = Q ~= "";
    nu.nt.Text, nu.nt.Visible = Q, Wu;
    P(nu, 0.94, Wu);
    nu.fit();
  end;
  local Q = { };
  Q.Value = du or x;
  Q.Skip = true;
    Q.Set = function(x, P) P = c(P or "");
      if P == Q.Value then
        if nu.lb.Text == P then
        return;
      end;
    end;
    Q.Value, nu.lb.Text = P, P;
    x = select(2, P:gsub("\10", "")) + 1;
      if x ~=(nu.lines or 1) then
      nu.lines = x;
      nu.lb.Size = T(0.94, x > 1 and 0.9 or 0.64);
      nu.fit();
    end;
  end;
  Q:Set(Q.Value);
  X:Reg(nu, Q, "text");
  return Q;
end;
local X = { Toggle = { 3, 5 }, Slider = { 5, 9 }, Dropdown = { 4, 7 }, Input = { 3, 5 }, Button = { 3, 6 }, Text = { nil, 3 } };
  for Q in next, X, nil do
  local x = Ou[Q];
    Ou[Q] = function(P, ...) local du = x(P, ...);
    du.mk, du.args = Q, table.pack(...);
    return du;
  end;
end;
  Ou.Label = function(Q, x, P, du) local Wu = Q:Text(x, P or x, du);
  Wu.Type = "label";
  return Wu;
end;
Iu, s = setmetatable, { __mode = "k" };
local Q = Iu({ }, s);
  local function s(x, P) if not(x) then
  return;
end;
local Iu = Q[x];
  if Iu then
    if x.Text ~= Iu.p then
    Q[x] = nil;
    Iu = nil;
    else
  end;
  else
end;
  if Iu then
  else
    if P == "" then
    return;
    elseif x.RichText then
    return;
  end;
  Iu = { t = x.Text };
  Q[x] = Iu;
end;
local du, Wu;
  if P ~= "" then
  du, Wu = Iu.t:lower():find(P, 1, true);
  else
end;
  if not(du) then
  x.RichText, x.Text = false, Iu.t;
  Q[x] = nil;
  return;
end;
  local function Q(P) return(P:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"));
end;
x.RichText = true;
x.Text = Q(Iu.t:sub(1, du - 1)) .. "<font color=\"rgb(58,255,55)\">" .. Q(Iu.t:sub(du, Wu)) .. "</font>" .. Q(Iu.t:sub(Wu + 1));
Iu.p = x.Text;
end;
  local function Q(x) local P = c(x.Disp or x.Name);
    if P:lower():sub(- 4) == " tab" then
    return P;
    elseif P:lower() == "tab" then
    return P;
  end;
  return P .. " Tab";
end;
  Au.Search = function(x, P) local Iu = x.Cur;
    if not(Iu) then
    return;
  end;
  local du = P:match("^%s*(.-)%s*$"):lower();
    for Wu, nu in ipairs(Iu.Sections) do
      if not(nu.res) then
      P = du == "" or nu.Disp:lower():find(du, 1, true) ~= nil;
      Wu = if nu.extra then
      nu.extra(du) == true or P
      else
      P;
      s(nu.hd, du);
        for ou, Qu in ipairs(nu.rows) do
        ou = Qu.o;
          if ou or Qu.canvas then
          local Uu = du == "" or P or c(ou and(ou.Disp or ou.Name) or Qu.name):lower():find(du, 1, true) ~= nil;
            if du == "" then
              if Qu.q ~= nil then
              Qu.q = nil;
              Qu.shown = nil;
              Qu.apply(false);
            end;
            else
              if Qu.q == nil then
              Qu.qv = Qu.shown ~= false;
            end;
            Qu.q = Uu;
            Qu.h.Visible = Uu and Qu.qv;
          end;
            if Qu.lb then
            s(Qu.lb, du);
          end;
          Wu = if Uu then
          true
          else
          Wu;
          else
        end;
      end;
        if du == "" then
        nu.f.Visible = true;
          if nu.pre ~= nil then
          nu:Expand(nu.pre, false);
          nu.pre = nil;
        end;
        else
          if nu.pre == nil then
          nu.pre = nu.open;
        end;
        nu.f.Visible = Wu;
          if Wu then
            if not(nu.open) then
            nu:Expand(true, false);
          end;
        end;
      end;
    end;
  end;
  x:Cross(Iu, du);
  task.defer(Iu.canvas);
end;
  Au.Cross = function(x, P, Iu) local du = P.res;
    if Iu == "" then
      if du then
      du.f.Visible = false;
    end;
    return;
  end;
  local Wu, nu = { }, 0;
    for ou, Qu in ipairs(x.Tabs) do
      if Qu ~= P then
        if Qu.btn.Visible then
        ou = nu;
          for Uu, Hu in ipairs(Qu.Sections) do
            if Hu.res then
            else
            local xu, Ru = { }, Hu.Disp:lower():find(Iu, 1, true) ~= nil;
              for Mu, Mu in ipairs(Hu.rows) do
              Uu = Mu.o;
                if Uu then
                  if Uu.mk then
                    if ou < 30 then
                      if Ru then
                      xu[#xu + 1] = Uu;
                      ou += 1;
                      else
                        if c(Uu.Disp or Uu.Name):lower():find(Iu, 1, true) then
                        xu[#xu + 1] = Uu;
                        ou += 1;
                        else
                      end;
                    end;
                    else
                  end;
                  else
                end;
                else
              end;
            end;
              if #xu > 0 then
              Wu[#Wu + 1] = { t = Qu, s = Hu, l = xu };
            end;
          end;
        end;
        nu = ou;
        else
      end;
      else
    end;
  end;
    if nu == 0 then
      if du then
      du.f.Visible = false;
    end;
    return;
  end;
    if du then
    else
    du = P:Section("__ChilliSearchResults", true, "Other Tabs");
    du.res = true;
    du.noReg = true;
    du.hdr = { };
    du.mir = { };
    du.f.LayoutOrder = 1000000;
    P.res = du;
  end;
  local nu, ou, Qu = { }, { }, 0;
    for Uu, Hu in ipairs(Wu) do
    P = Hu.t.Name .. "\0" .. Hu.s.Name;
    local Wu = du.hdr[P];
      if not Wu then
      Iu = du:Row("ResultGroup", nil, nil, 22);
      local xu = Iu.r;
      xu.BackgroundColor3 = W;
      xu.BackgroundTransparency = 0.58;
      local Ru = eu(0.045, l, false, 0.62);
      Ru.Parent = xu;
      Uu = lu({ p = xu, n = "Label", A = V, P = T(0.025, 0.5), S = T(0.73, 0.8), TextTruncate = J.TextTruncate.AtEnd, X = B, Z = 5 });
      Uu.TextColor3 = l;
      Ju({ p = xu, n = "Line", A = K, P = T(0.79, 0.5), S = T(0.055, 0.08), B = p, T = 0.75, Z = 4 });
      lu({ p = xu, n = "OpenHint", A = K, P = T(0.975, 0.5), S = T(0.16, 0.72), x = "OPEN  >", X = Z, Z = 5 }).TextColor3 = l;
      local Mu = Tu({ p = xu, n = "OpenTab", S = i, Z = 6 });
        zu(Mu.MouseEnter, function() D(xu, 0.38, 0.12);
        Gu(Ru, { Transparency = 0.22 }, 0.12);
      end);
        zu(Mu.MouseLeave, function() D(xu, 0.58, 0.12);
        Gu(Ru, { Transparency = 0.62 }, 0.12);
      end);
      Wu = { x = Iu, lb = Uu };
        Cu(Mu, function() if Wu.go then
        x:Goto(Wu.go);
      end;
    end);
    du.hdr[P] = Wu;
    else
  end;
  Qu += 1;
  Wu.x.h.LayoutOrder, Wu.x.h.Visible, Wu.go = Qu, true, Hu.l[1];
  Wu.lb.Text = "GO TO  " .. Q(Hu.t) .. "  >  " .. Hu.s.Disp;
  nu[P] = true;
  local P, Iu = ipairs, Hu.l;
    for Wu, Uu in P(Iu) do
    local P = du.mir[Uu.Path];
      if not P then
      local Iu, xu, Ru = table.clone(Uu.args), X[Uu.mk], false;
        if xu[1] then
          Iu[xu[1]] = Uu.Type == "button" and function() Uu:Press();
        end
        or nil;
      end;
      Iu[xu[2]] = nil;
      Iu[1] = Uu.Disp or Uu.Name;
      Wu, Hu = pcall(du[Uu.mk], du, table.unpack(Iu, 1, N(Iu.n, xu[2])));
        if Wu and Hu then
        P = Hu;
        P.mirrorOf = Uu;
        P.Skip = true;
          if Uu.Type ~= "button" and Uu.Type ~= "text" then
            P.ls[#P.ls + 1] = function(X) if not(Ru) then
            Uu:Set(qu(X));
          end;
        end;
          Uu.ls[#Uu.ls + 1] = function(X) if P.row.h.Parent then
          Ru = true;
          P:Set(qu(X), true);
          Ru = false;
        end;
      end;
      Ru = true;
      P:Set(qu(Uu.Value), true);
      Ru = false;
      else
        if Uu.Type == "text" then
          Uu.ls[#Uu.ls + 1] = function(X) P:Set(X);
        end;
      end;
    end;
    du.mir[Uu.Path] = P;
    else
  end;
  else
end;
  if P then
  Qu += 1;
  P.row.h.LayoutOrder = Qu;
  P.row.h.Visible = true;
  ou[Uu.Path] = true;
  else
end;
end;
end;
  for X, P in next, du.hdr, nil do
    if not(nu[X]) then
    P.x.h.Visible = false;
  end;
end;
  for X, P in next, du.mir, nil do
    if not(ou[X]) then
    P.row.h.Visible = false;
  end;
end;
du.f.Visible = true;
  if not(du.open) then
  du:Expand(true, false);
end;
wu(x.qChips);
end;
  Au.Goto = function(X, x) local P = x.Section;
  local Iu = x.Section.t;
  X.nav =(X.nav or 0) + 1;
  local du = X.nav;
  X:Select(Iu);
    if not(P.open) then
    P:Expand(true);
  end;
    task.spawn(function() if P.tw then
      pcall(function() P.tw.Completed:Wait();
    end);
    else
    z.Heartbeat:Wait();
  end;
  z.Heartbeat:Wait();
    if du ~= X.nav then
    return;
    elseif X.Cur ~= Iu then
    return;
  end;
  Iu.canvas();
  z.Heartbeat:Wait();
  local Wu, nu = Iu.page, x.row.h;
  nu = if nu.Visible then
  nu
  else
  P.hd;
  local x = Wu.CanvasPosition;
  local P = v(nu.AbsolutePosition.Y - Wu.AbsolutePosition.Y + x.Y - Wu.AbsoluteSize.Y * 0.28, 0, N(0, Wu.AbsoluteCanvasSize.Y - Wu.AbsoluteSize.Y));
  local Iu = Gu(Wu, { CanvasPosition = f(x.X, P) }, 0.46, F);
    pcall(function() Iu.Completed:Wait();
  end);
    if du ~= X.nav then
    return;
    elseif nu.Parent then
      if not(nu.Visible) then
      return;
    end;
    else
    return;
  end;
  P = nu:FindFirstChild("ChilliSearchNavigationHighlight");
    if P then
    P:Destroy();
  end;
  local X = eu(0.065, l, false, 1);
  X.Name = "ChilliSearchNavigationHighlight";
  X.Parent = nu;
  Gu(X, { Transparency = 0.04 }, 0.16);
    task.delay(0.5, function() if X.Parent then
      local x, P = Gu(X, { Transparency = 1 }, 0.28), function() X:Destroy();
    end;
    x.Completed:Connect(P);
  end;
end);
end);
end;
local X, x = true;
local P, Iu = { }, 0;
  local function du(Wu, nu) if Wu.d then
  return;
end;
Wu.d = true;
local ou = table.find(P, Wu);
  if ou then
  table.remove(P, ou);
end;
  if Wu.t then
  pcall(task.cancel, Wu.t);
end;
  if nu then
  Wu.slot:Destroy();
  return;
end;
Gu(Wu.card, { Position = T(2.1, 0.5) }, 0.22, F, J.EasingDirection.In);
  task.delay(0.08, function() if Wu.slot.Parent then
  Gu(Wu.slot, { Size = T(1, 0) }, 0.22, F, J.EasingDirection.In);
end;
end);
  task.delay(0.32, function() Wu.slot:Destroy();
end);
end;
  local function Wu(nu, ou, Qu) if X then
    if k then
      if k.gui then
        if not(k.gui.Parent) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
  if not(x and x.Parent) then
  x = Ju({ p = k.gui, n = "ChilliNotifyHolder", A = f(1, 1), P = T(0.988, 0.975), S = T(0.163, 0.74), T = 1, Z = 100, au("UIListLayout", { n = "Layout", H = J.HorizontalAlignment.Right, VerticalAlignment = J.VerticalAlignment.Bottom, Y = n, G = d(0.015, 0) }) });
end;
  while #P >= 6 do
  du(P[1], true);
end;
Iu += 1;
Qu = N(0, tonumber(Qu) or 3);
local k = Ju({ p = x, n = "NotificationSlot", O = Iu, S = T(1, 0), T = 1, Z = 100 });
local x = Ju({ p = k, n = "ChilliNotify", A = K, P = T(2.1, 0.5), S = i, B = W, T = 0.35, C = true, Z = 101, eu(0.045), Ju({ n = "Accent", S = T(0.026, 1), B = p, Z = 102, fu(R, "RedGradient") }) });
lu({ p = x, n = "Title", P = T(0.07, 0.14), S = T(0.88, 0.28), x = c(nu or "Notification"), X = B, Z = 103 }, true);
lu({ p = x, n = "Body", P = T(0.07, 0.48), S = T(0.86, 0.3), x = c(ou or ""), W = true, X = B, y = J.TextYAlignment.Top, t = 0.28, Z = 103 });
local Iu, nu = Ju({ p = Ju({ p = x, n = "Track", A = f(0.5, 1), P = T(0.5, 1), S = T(1, 0.055), B = W, T = 0.45, V = Qu > 0, Z = 102 }), n = "Fill", A = V, P = T(0, 0.5), S = i, B = S(64, 150, 255), Z = 103 }), { slot = k, card = x };
P[#P + 1] = nu;
Gu(k, { Size = T(1, 0.115) }, 0.3, F);
Gu(x, { Position = T(1, 0.5) }, 0.3, F);
  if Qu > 0 then
  Gu(Iu, { Size = T(0, 1) }, Qu, J.EasingStyle.Linear);
    nu.t = task.delay(Qu, function() nu.t = nil;
    du(nu);
  end);
end;
end;
    u.Notify = function(k, x, Iu) u.q(function() Wu(k, x, Iu);
  end);
end;
  local function k(x) X = x;
    if not(x) then
      for X = #P, 1, - 1 do
      du(P[X], true);
    end;
  end;
end;
  Au.State = function(X, x, P) local Iu = X.St[x];
    if Iu then
    return Iu;
  end;
  local Iu, du = { Name = x, Value = P, Def = P, ls = { } }, X;
    Iu.Set = function(P, P) Iu.Value = P;
    du:Dirty();
      for du, du in ipairs(Iu.ls) do
      wu(du, P);
    end;
  end;
    Iu.Get = function(P) return Iu.Value;
  end;
  X.St[x] = Iu;
  return Iu;
end;
local X = "Default";
  local function x(P, Iu) return P.dirP .. "/configs/" .. Iu .. ".json";
end;
  Au.Collect = function(P) local Iu, du = { }, { };
    for Wu, nu in ipairs(P.Opts) do
    Wu = nu.NoSave;
    local ou, Qu = not Wu;
      if Wu then
      Qu = ou;
      else
      local Wu = nu.Type == "text" or nu.Type == "label";
        if Wu then
        Qu = Wu;
        else
        local Wu = nu.Skip;
        Qu = if Wu then
        not Wu
        else
        nu.Type ~= "button";
      end;
    end;
      if Qu then
      Iu[nu.Tab] = Iu[nu.Tab] or { };
      Iu[nu.Tab][nu.Sec] = Iu[nu.Tab][nu.Sec] or { };
      Iu[nu.Tab][nu.Sec][nu.Name] = { Type = nu.Type, Value = nu.Value, Unit = nu.Unit };
    end;
  end;
    for Wu, nu in next, P.St, nil do
    du[Wu] = { Value = nu.Value };
  end;
  return { Version = 2, Profile = P.Active, SavedAt = os.time(), States = du, Values = Iu };
end;
  Au.Save = function(P, Iu, du) if P.ready then
  elseif du then
  else
  return false;
end;
Iu = Iu or P.Active;
local Wu = Eu(du or P:Collect());
  if not(Wu) then
  return false, "encode failed";
end;
cu(x(P, Iu), Wu);
cu(x(P, Iu) .. ".bak", Wu);
return true;
end;
  Au.Dirty = function(P) if P.AutoSave then
    if P.busy then
    return;
    elseif not(P.ready) then
    return;
  end;
  else
  return;
end;
P.saveN =(P.saveN or 0) + 1;
local Iu = P.saveN;
  task.delay(0.35, function() if P.saveN == Iu then
    if P.AutoSave then
    P:Save();
  end;
end;
end);
end;
    local function P(Iu, du, Wu) for nu, ou in next, Iu, nil do
    nu = type(ou) == "table" and ou[du];
      if type(nu) == "table" then
        if nu[Wu] ~= nil then
        return nu[Wu];
      end;
    end;
  end;
end;
  Au.Apply = function(Iu, du) if type(du) ~= "table" then
  return false;
end;
Iu.busy = true;
local Wu = type(du.Values) == "table" and du.Values or { };
  if Iu.pre then
  wu(Iu.pre, Wu);
end;
  for nu, ou in ipairs(Iu.Opts) do
    if not(ou.Skip) then
      if ou.Type ~= "button" then
        if ou.Type ~= "text" then
        nu = Wu[ou.Tab] and Wu[ou.Tab][ou.Sec] and Wu[ou.Tab][ou.Sec][ou.Name] or P(Wu, ou.Sec, ou.Name);
        local P = if type(nu) == "table" then
        nu.Value
        else
        nil;
        P = if P == nil then
        qu(ou.Def)
        else
        P;
          if P ~= nil then
          pcall(ou.Set, ou, P);
        end;
      end;
    end;
  end;
end;
  for P, nu in next, type(du.States) == "table" and du.States or { }, nil do
  Wu = Iu.St[P];
    if Wu and type(nu) == "table" and nu.Value ~= nil then
    Wu.Value = nu.Value;
      for du, du in ipairs(Wu.ls) do
      wu(du, nu.Value);
    end;
    elseif type(nu) == "table" then
    Iu:State(P, nu.Value);
  end;
end;
Iu.busy = false;
return true;
end;
    Au.Find = function(P, Iu) for du, du in ipairs(P:List()) do
      if du:lower() == c(Iu):lower() then
      return du;
    end;
  end;
end;
  Au.Load = function(P, Iu) local du = P:Find(Iu);
    if not(du) then
    return false, "Config does not exist: " .. c(Iu);
  end;
    local function Wu(nu) return type(nu) == "table" and(type(nu.Values) == "table" or type(nu.States) == "table");
  end;
  Iu = su(Yu(x(P, du)));
    if Wu(Iu) then
    else
    Iu = su(Yu(x(P, du) .. ".bak"));
      if Wu(Iu) then
      cu(x(P, du), Eu(Iu) or "");
    end;
  end;
    if not(Wu(Iu)) then
    return false, "Config file is empty or invalid.";
  end;
  P.Active = du;
  P:Apply(Iu);
    if P.AutoSave then
      if P.ready then
      P:Save();
    end;
  end;
  wu(P.cfgNotes);
  return true;
end;
  Au.List = function(P) local Iu, du, Wu, nu = {[X:lower()] = X }, { }, pcall(listfiles, P.dirP .. "/configs");
    for P, ou in ipairs(Wu and nu or { }) do
    P = c(ou):gsub("\\", "/"):match("([^/]+)%.json$");
      if P then
        if P ~= "" then
        Iu[P:lower()] = P;
      end;
    end;
  end;
    for P, Wu in next, Iu, nil do
      if P ~= X:lower() then
      du[#du + 1] = Wu;
    end;
  end;
    table.sort(du, function(P, Iu) return P:lower() < Iu:lower();
  end);
  table.insert(du, 1, X);
  return du;
end;
  Au.Mgr = function(P, Iu) local du = P.dirP .. "/config_state.json";
    if Iu then
    cu(du, Eu({ Version = 2, AutoLoad = P.AutoLoad, AutoSave = P.AutoSave, StartupConfig = P.Startup }) or "{}");
    return;
  end;
  local Wu, nu = Yu("ChilliLibrary/config_state.json"), Yu(du);
  if(if nu then
  not nu
  else
    Wu) and Wu ~= "" then
    local nu, ou = pcall(listfiles, "ChilliLibrary/configs");
      for Qu, Uu in ipairs(nu and ou or { }) do
      Iu = c(Uu):gsub("\\", "/"):match("([^/]+)$");
      Qu = Iu and Iu:sub(- 5) == ".json" and Yu(Uu);
        if Qu then
        cu(P.dirP .. "/configs/" .. Iu, Qu);
      end;
    end;
    cu(du, Wu);
  end;
  Wu = su(Yu(du)) or { };
  P.AutoLoad, P.AutoSave, P.Startup = Wu.AutoLoad ~= false, Wu.AutoSave ~= false, c(Wu.StartupConfig or X);
  P.Active = P.Startup;
end;
  Au.Default = function(X) X.busy = true;
    for P, P in ipairs(X.Opts) do
      if not(P.Skip) then
        if P.Def ~= nil then
          if P.Tab ~= "Config" then
          pcall(P.Set, P, qu(P.Def));
        end;
      end;
    end;
  end;
    for P, P in next, X.St, nil do
      if P.Def ~= nil then
      P:Set(qu(P.Def));
    end;
  end;
  X.busy = false;
  X:Dirty();
end;
  Au.Float = function(X) local P = X;
  local Iu = Fu({ DisplayOrder = 59 });
  P.fgui = Iu;
  local du = Ju({ p = Iu, A = V, P = a(0, 16, 0.3, 0), S = e(56, 56), T = 1 });
  local Wu = au("UIScale", { p = du });
  X = au("ImageButton", { p = du, A = G, P = w, S = i, T = 1, Image = L[1]("logo"), ScaleType = J.ScaleType.Fit, au("UICorner", { CornerRadius = d(0.28, 0) }) });
  local qu = au("UIScale", { p = X });
    local function cu() Wu.Scale = v(g().X * 0.035 / 56, 0.7, 1.4);
  end;
  cu();
    if workspace.CurrentCamera then
    gu(workspace.CurrentCamera, "ViewportSize", cu);
  end;
  local Wu, cu, nu, ou, Qu;
    local function Uu(Hu, xu) if Wu == "mouse" then
    return Hu.UserInputType ==(xu and ju or uu);
  end;
  xu = Wu;
  return Hu == xu;
end;
  local function uu() Gu(qu, { Scale = 1 }, 0.14, J.EasingStyle.Back);
end;
  zu(X.InputBegan, function(ju) if Vu(ju) then
    if ju.UserInputState ~= Lu then
    return;
    elseif Wu then
    return;
  end;
  else
  return;
end;
local Lu, Vu, Hu = ju.UserInputType == Du and ju or "mouse", Ku(ju), du.Position;
Wu, cu, nu, ou, Qu = Lu, Vu, Hu, false, false;
Gu(qu, { Scale = 0.9 }, 0.08);
end);
  zu(m.InputChanged, function(Lu) if Wu then
    if not(Uu(Lu, true)) then
    return;
  end;
  else
  return;
end;
local ju = Ku(Lu) - cu;
  if not(ou) then
    if ju.Magnitude < 8 then
    return;
  end;
  ou, Qu = true, true;
  uu();
end;
local Lu, Du = Iu.AbsoluteSize, du.AbsoluteSize;
local Vu, qu = nu.X.Offset + nu.X.Scale * Lu.X + ju.X, nu.Y.Offset + nu.Y.Scale * Lu.Y + ju.Y;
du.Position = e(v(Vu, 0, N(0, Lu.X - Du.X)), v(qu, Du.Y * 0.5, N(Du.Y * 0.5, Lu.Y - Du.Y * 0.5)));
end);
  zu(m.InputEnded, function(Lu) if Wu then
    if Uu(Lu, false) then
    Wu, ou = nil, false;
    uu();
  end;
end;
end);
  zu(X.Activated, function() if Qu then
  Qu = false;
  return;
end;
P:Show(not P.open);
end);
Iu.Parent = P.par;
end;
local X, P = { Zero = "0", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift", RightShift = "RShift", LeftAlt = "LAlt", RightAlt = "RAlt", Return = "Enter", Space = "Space", Backspace = "Back" }, { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" };
  for Iu, Lu in ipairs(P) do
  X["Keypad" .. Lu] = "Num" .. Iu - 1;
end;
  local function P(Iu) return Iu and(X[Iu] or c(Iu)) or nil;
end;
local X, Iu = { toggle = true, button = true, slider = true, input = true }, { toggle = true, button = true };
  local function Lu(uu) return X[uu.Type] and uu.Quick ~= false and not uu.mirrorOf;
end;
  local function X(uu) return type(uu) == "table" and table.clone(uu) or { };
end;
  Au.Quick = function(uu) local ju = uu;
  local Du = ju.QuickDefaults;
  local du = ju:State("Quick Pinned Features", X(Du.pins));
  local Wu = ju:State("Quick Pin Groups", X(Du.groups));
  local Vu = ju:State("Quick Keybinds", X(Du.keys));
  local qu = ju:State("Quick Panel Position", { });
  local cu = ju:State("Quick Panel Collapsed", { });
  local nu = ju:State("Quick Open Key", "LeftControl");
  ju:State("Quick LeftCenter Hidden", Du.hud == true);
    local function ou() return type(Vu.Value) == "table" and Vu.Value or { };
  end;
    local function Qu() return type(du.Value) == "table" and du.Value or { };
  end;
    local function Uu(Hu) return v(C(tonumber(type(Wu.Value) == "table" and Wu.Value[Hu]) or 1), 1, 5);
  end;
    local function Hu(xu) return table.find(Qu(), xu) ~= nil;
  end;
  local xu = Fu({ p = ju.par, DisplayOrder = 5, Enabled = false });
  ju.qgui = xu;
  local Ru, Mu =(O and 150 or 120) / 100, { true, true, true, true, true };
    local function _u(Zu) local Fu = 0.078 * Ru * 0.97;
    return v(Zu, 0, N(0, 0.998 - Fu));
  end;
    local function Zu(Fu) local ru, Im =(O and { 0.023, 0.023, 0.42 } or { 0.023, 0.303, 0.7 })[Fu], 0.078 * Ru;
      if Fu == 2 then
        if O then
        return 1 - Im * 0.97 + Im * 0.03 - Im * 0.1 - Im * 0.97, ru;
      end;
    end;
      if Fu <= 3 then
      return 1, ru;
    end;
      if Fu == 4 then
      return 0.11, 0.5;
    end;
      if O then
      return 0.11 + Im * 0.97 + Im * 0.1 - Im * 0.03, 0.5;
    end;
    return 0.11, 0.74;
  end;
    local function Fu(ru) local Im, Lm = Zu(ru);
    local Zu = type(qu.Value) == "table" and qu.Value[c(ru)];
      if type(Zu) == "table" then
      Im, Lm = tonumber(Zu.X or Zu[1]) or Im, tonumber(Zu.Y or Zu[2]) or Lm;
      else
    end;
    return _u(Im), v(Lm, 0, 0.98);
  end;
  local Zu, ru = { }, { };
    local function Im(Lm) return type(cu.Value) == "table" and cu.Value[c(Lm)] == true;
  end;
      local function Lm() for um, jm in ipairs(ru) do
      jm.col = Im(um);
    end;
  end;
    for um = 1, 5, 1 do
    local jm = Ju({ p = xu, n = "QuickBar" .. um, T = 1, S = T(0.078, 0.032), V = false, Z = 2 });
    local Dm = Tu({ p = jm, n = "Handle", a = true, A = h, P = y, S = T(0.94, 1), B = W, T = 0.35, Z = 3, eu(0.06), Ju({ n = "HeaderAccent", A = f(0.5, 1), P = T(0.5, 1), S = T(1, 0.07), B = p, T = 0.08, Z = 4 }) });
    lu({ p = Dm, n = "Title", A = V, P = T(0.07, 0.5), S = T(0.62, 0.55), x = "Quick Bar " .. um, X = B, Z = 4 }, true);
    local mm = Ju({ p = jm, n = "Body", A = h, P = T(0.5, 1), S = T(1.32, 0), T = 1, C = true, Z = 2, au("UIPadding", { n = "BodyPadding", PaddingLeft = d(0.03, 0), PaddingRight = d(0.03, 0) }) });
    local zm, gm = au("UIListLayout", { p = mm, n = "BodyLayout", H = _, Y = n }), Tu({ p = Dm, n = "Collapse", a = true, A = K, P = T(0.955, 0.5), S = T(0.17, 0.6), Z = 4 });
    local _ = iu(gm, p, w, T(0.85, 0.85), 4);
    local Xm = { pn = jm, hd = Dm, body = mm, bl = zm, car = _, items = { }, cons = { }, frac = 0 };
    Xm.col = Im(um);
      local function Im() Xm.col = not Xm.col;
      local zm = X(cu.Value);
      zm[c(um)] = Xm.col;
      cu:Set(zm);
        if Xm.tw then
        Xm.tw:Cancel();
      end;
      Xm.tw = Gu(mm, { Size = T(1.32, Xm.col and 0 or Xm.frac) }, 0.26, F);
      Gu(_, { Rotation = Xm.col and 180 or 0 }, 0.26, F);
    end;
    Cu(gm, Im);
    local _, mm, zm;
      hu({ Dm }, function(Jm) local Sm = Ku(Jm);
        if ku(Dm, Sm) then
          if ku(gm, Sm) then
          return false;
        end;
        else
        return false;
      end;
      Jm = nil;
      Jm, _ = f(jm.Position.X.Scale, jm.Position.Y.Scale), Sm;
      mm, zm = Jm, false;
      end, function(ku) local Dm = xu.AbsoluteSize;
        if Dm.X <= 0 then
        return;
      end;
      local gm = Ku(ku) - _;
        if not(zm) then
          if gm.Magnitude < 6 then
          return;
        end;
      end;
      zm = true;
      jm.Position = T(_u(mm.X + gm.X / Dm.X), v(mm.Y + gm.Y / Dm.Y, 0, 0.98));
      end, function() if zm then
      local _ = X(qu.Value);
        for Ku, ku in next, _, nil do
          if type(ku) ~= "table" then
          _[Ku] = nil;
        end;
      end;
      _[c(um)] = { X = jm.Position.X.Scale, Y = jm.Position.Y.Scale };
      qu:Set(_);
      else
      Im();
    end;
  end);
  ru[um] = Xm;
end;
  local function _(Ku, ku, _u, Im) local um = au(Im and "TextButton" or "Frame", { p = Ku.body, n = "Item" .. ku, a = Im == true, O = ku, S = T(0.7121, _u), B = W, T = 0.4, Z = 3, eu(0.05) });
  Ku.items[#Ku.items + 1] = um;
  return um;
end;
  local function Ku(ku, _u) if _u then
  lu({ p = ku, n = "BarKeyChip", A = V, P = T(0.025, 0.485), S = T(0.153, 0.612), x = "[" .. _u .. "]", X = B, Z = 6 }).TextColor3 = S(190, 190, 190);
end;
end;
local ku, _u = setmetatable, { __mode = "k" };
local Im = ku({ }, _u);
  local function um(jm, Dm, mm) Im[Dm] = Im[Dm] or { };
  Im[Dm][mm] = true;
    jm.cons[#jm.cons + 1] = { Disconnect = function() if Im[Dm] then
    Im[Dm][mm] = nil;
  end;
end
};
end;
  local function jm(Dm, mm, zm, gm, Xm) local Jm = mm.Type;
    if Jm == "toggle" then
    local Sm = _(Dm, gm, Xm, true);
    lu({ p = Sm, n = "Label", A = V, P = T(zm and 0.19 or 0.03, 0.5), S = T(zm and 0.52 or 0.68, 0.72), x = mm.Disp or mm.Name, Z = 4 });
    Ku(Sm, zm);
    local am, am = Nu(Sm, 1, 0.955, 0.23, 0.56, 6);
    am(mm.Value == true, false);
      um(Dm, mm, function() am(mm.Value == true);
    end);
      Cu(Sm, function() mm:Set(not mm.Value);
    end);
    Zu[mm.Path] = Sm;
    elseif Jm == "button" then
    local Sm, am, am = vu({ p = Dm.body, n = "Item" .. gm, O = gm, S = T(0.7121, Xm), Z = 3, Text = mm.Disp or mm.Name });
    am.Position, am.Size = T(zm and 0.58 or 0.5, 0.5), T(zm and 0.78 or 0.94, 0.68);
    Ku(Sm, zm);
    Dm.items[#Dm.items + 1] = Sm;
      Cu(Sm, function() mm:Press();
    end);
    Zu[mm.Path] = Sm;
    elseif Jm == "slider" then
    local Ku = _(Dm, gm, Xm);
    lu({ p = Ku, n = "Label", A = V, P = T(0.035, 0.255), S = T(0.67, 0.34), x = mm.Disp or mm.Name, X = B, y = J.TextYAlignment.Center, Z = 4 });
    local vu = mm.row.vb:Clone();
    local zm = mm.row.tr:Clone();
    vu.AnchorPoint, vu.Position, vu.Size = G, T(0.84, 0.255), T(0.25, 0.34);
    vu.ZIndex = 5;
    vu.Parent = Ku;
    zm.Position, zm.Size = T(0.5, 0.735), T(0.92, 0.24);
    zm.ZIndex = 4;
    zm.Parent = Ku;
    local Ku = zm.Bar;
    local Sm = zm.Hold;
      local function am() Sm.Size = e(N(1, zm.AbsoluteSize.Y * 1.38), N(1, zm.AbsoluteSize.Y * 1.38));
    end;
    am();
    Dm.cons[#Dm.cons + 1] = gu(zm, "AbsoluteSize", am);
    local am, Tm = mm:Places();
      local function em() local fm = v(mm.Max > mm.Min and v((mm.Value - mm.Min) /(mm.Max - mm.Min), 0, 1) or 0, 0.0575, 0.9425);
      Ku.Size, Sm.Position = T(fm, 1), T(fm, 0.5);
        if not(vu:IsFocused()) then
        vu.RichText, vu.Text = false, am and string.format("%." .. Tm .. "f", mm.Value) or c(math.round(mm.Value));
      end;
    end;
    em();
    um(Dm, mm, em);
      zu(vu.FocusLost, function() local am = tonumber(vu.Text);
        if am then
        mm:Set(am);
      end;
      em();
    end);
      local function vu(am) mm:Set(mm.Min +(mm.Max - mm.Min) * v((am.Position.X - zm.AbsolutePosition.X) / N(zm.AbsoluteSize.X, 1), 0, 1));
      em();
    end;
    local am, am, Tm = hu({ zm, Ku, Sm }, vu, vu);
    Dm.cons[#Dm.cons + 1] = am;
    Dm.cons[#Dm.cons + 1] = Tm;
    elseif Jm == "input" then
    local Ku = _(Dm, gm, Xm);
    lu({ p = Ku, n = "Label", A = V, P = T(0.035, 0.5), S = T(0.43, 0.7), x = mm.Disp or mm.Name, X = B, Z = 4 });
    local _ = mm.row.fd:Clone();
    _.AnchorPoint, _.Position, _.Size = G, T(0.72, 0.5), T(0.48, 0.62);
    _.ZIndex = 4;
    _.Parent = Ku;
    local hu = _.Input;
    Ku = _.Underline;
    hu.Text = c(mm.Value or "");
      tu(hu, _, Ku, function() mm:Set(hu.Text);
      hu.Text = c(mm.Value or "");
    end);
      um(Dm, mm, function() if not(hu:IsFocused()) then
      hu.Text = c(mm.Value or "");
    end;
  end);
end;
end;
  local function _() table.clear(Zu);
  local Ku, hu = ou(), { };
    for vu = 1, 5, 1 do
    hu[vu] = { };
  end;
    for vu, tu in ipairs(Qu()) do
    vu = ju.ByPath[tu];
      if vu then
        if Lu(vu) then
        local Qu, um, Dm = table.insert, hu[Uu(tu)], { o = vu };
        Dm.k = m.KeyboardEnabled and P(Ku[tu]) or nil;
        Qu(um, Dm);
      end;
    end;
  end;
    for vu, tu in ipairs(ru) do
      for Qu, Qu in ipairs(tu.cons) do
      Qu:Disconnect();
    end;
      for Qu, Qu in ipairs(tu.items) do
      Qu:Destroy();
    end;
    table.clear(tu.cons);
    table.clear(tu.items);
    local Qu, um = hu[vu], Mu[vu];
    if if um then
    #Qu == 0
    else
      not um then
      tu.pn.Visible = false;
      else
      local hu, um, Dm = 0.032 * Ru, 0.022 * Ru, 0.005 * Ru;
      Ku =(#Qu - 1) * Dm + #Qu * hu;
      local mm = um + Dm + Ku;
      tu.frac = Ku / mm;
        if tu.tw then
        tu.tw:Cancel();
        tu.tw = nil;
      end;
      tu.pn.Size = T(0.078 * Ru, mm);
      tu.hd.Size = T(0.94, um / mm);
      tu.body.Position, tu.body.Size = T(0.5,(um + Dm) / mm), T(1.32, tu.col and 0 or tu.frac);
      tu.bl.Padding = d(Dm / Ku, 0);
      tu.car.Rotation = tu.col and 180 or 0;
        for um, Dm in ipairs(Qu) do
        jm(tu, Dm.o, Dm.k, um, hu / Ku);
      end;
      tu.pn.Position = T(Fu(vu));
      tu.pn.Visible = true;
    end;
  end;
end;
  ju.qRefresh = function(Ku) local hu = Im[Ku];
    if hu then
      for Ku in next, hu, nil do
      wu(Ku);
    end;
  end;
end;
  local function Ku(hu) local vu = Zu[hu];
  local hu = vu and(vu:FindFirstChildOfClass("UIScale") or au("UIScale", { p = vu }));
    if not hu then
    return;
  end;
  Gu(hu, { Scale = 0.94 }, 0.055);
    task.delay(0.07, function() if hu.Parent then
    Gu(hu, { Scale = 1 }, 0.09);
  end;
end);
end;
ku, uu = ju:Tab("Quick", "Right", "Quick & Keys"), ju:Tab("Settings", "Right");
ju.setTab = uu;
_u = uu:Section("Interface", true);
  ju.sizeOpt = _u:Slider("UI Size", 60, 160, 100, function(hu) ju:Scale(hu / 100);
end, "%", 1, "Scales the main window; the corner grip does the same by hand");
ju.sizeOpt.Quick = false;
local hu, vu = ku:Section("Pin Pad", true, "Quick Access"), ku:Section("Pin & Key List", true, "Quick Bar & Keybinds");
  local function tu() du:Set(X(Du.pins));
  Wu:Set(X(Du.groups));
  qu:Set({ });
end;
uu = vu:Button("Reset Pins", "Reset", tu, "Restore default items, bars and positions", "Done!");
uu:Title("Reset Quick Access");
uu.Quick = false;
  vu:Button("Reset Keybinds", "Reset", function() Vu:Set(X(Du.keys));
end, "Restore the defaults set in code", "Done!").Quick = false;
local Du = hu:Toggle("Enable Keybinds", true, nil, "Turn off to disable every feature hotkey");
  uu = hu:Toggle("Show Pin Pads", true, function(tu) xu.Enabled = tu;
end, "Floating quick bars; drag a header to move one");
uu:Title("Show Quick Bars");
  local tu, Qu = hu:Dropdown("Visible Quick Bars", { "Quick Bar 1", "Quick Bar 2", "Quick Bar 3", "Quick Bar 4", "Quick Bar 5" }, { "Quick Bar 1", "Quick Bar 2", "Quick Bar 3", "Quick Bar 4", "Quick Bar 5" }, function(Zu) Mu = { };
    for Im, um in ipairs(Zu) do
    Im = tonumber(c(um):match("(%d+)$"));
      if Im then
      Mu[Im] = true;
    end;
  end;
  _();
  end, true, nil, uu), hu:Slider("Pad Size", 60, 200, O and 150 or 120, function(O) Ru = O / 100;
  _();
end, "%", 1);
Qu:Title("Quick Bar Size");
hu = { Du, uu, tu, Qu };
  for O, O in ipairs(hu) do
  O.Quick = false;
end;
xu.Enabled = uu.Value;
local O = ju:State("Notifications", true);
local uu = ju:State("Open On Launch", true);
  local hu = _u:Toggle("Notifications", true, function(tu) O:Set(tu);
end, "Show notification cards; turning this off hides every notify");
  local tu = _u:Toggle("Open On Launch", true, function(Qu) uu:Set(Qu);
end, "Open the UI automatically when the script starts");
hu.Skip = true;
tu.Skip = true;
hu.Quick = false;
tu.Quick = false;
  O.ls[#O.ls + 1] = function(O) hu:Set(O ~= false, true);
  k(O ~= false);
end;
  uu.ls[#uu.ls + 1] = function(k) tu:Set(k ~= false, true);
end;
local k;
  k = _u:Button("UI Toggle Key", "Rebind", function() ju.cap = "__OPEN__";
  k:Note("Press any key...");
end, "Current: " .. c(P(nu.Value)), "");
k.Quick = false;
  local function O() k:Note("Current: " .. c(P(nu.Value)));
end;
nu.ls[#nu.ls + 1] = O;
  if not(m.KeyboardEnabled) then
  Du:Visible(false);
  k:Visible(false);
end;
local k, uu = { }, false;
  local function hu(tu) local Qu = Tu({ p = tu, n = "QuickAccessToggle", A = K, P = T(0.985, 0.5), S = T(0.115, 0.74), Z = 6 });
  local tu, tu = Nu(Qu, 0.5, 0.5, 0.95, 0.78, 6);
  return Qu, tu;
end;
local Nu;
    local function tu() for Qu, Qu in ipairs(k) do
      if Qu.pt then
      Qu.pt();
    end;
  end;
end;
  local function Qu(xu, Ru) local Mu = xu.Path;
  local _u, Zu = m.KeyboardEnabled and Iu[xu.Type], vu:Row("QuickRow", nil);
  Zu.lb.Text = xu.Disp or xu.Name;
  Zu.lb.Size = T(_u and 0.47 or 0.63, 0.64);
  local Im = Zu.m;
  local um = Tu({ p = Im, n = "BarPicker", A = K, P = T(0.858, 0.5), S = T(0.062, 0.55), B = W, T = 0.5, Z = 6, eu(0.1) });
  pu(um);
  yu(um, 1.04, 0.96);
  local jm = iu(um, p, T(0.99, 0.01), T(0.44, 0.44), 8, 0.22);
  jm.AnchorPoint = f(1, 0);
  local iu, Dm;
    if _u then
    iu = Tu({ p = Im, n = "KeyChip", A = K, P = T(0.775, 0.5), S = T(0.125, 0.5), B = W, T = 0.35, Z = 6, eu(0.1) });
    pu(iu);
    yu(iu, 1.04, 0.96);
    Dm = iu;
    else
    Dm = iu;
  end;
  local iu, mm = hu(Im);
  local hu, zm = Ju({ p = Zu.r, n = "BarMenu", A = K, P = T(0.985, 0.755), S = T(0.4, 0), T = 1, V = false, Z = 5, au("UIListLayout", { n = "MenuLayout", FillDirection = J.FillDirection.Horizontal, H = J.HorizontalAlignment.Right, VerticalAlignment = J.VerticalAlignment.Center, Y = n, G = d(0.024, 0) }) }), { };
    for n = 1, 5, 1 do
    _u = Tu({ p = hu, n = "Bar" .. n, O = n, S = T(0.176, 1), x = c(n), B = W, T = 0.4, Z = 6, eu(0.09) });
    pu(_u);
    yu(_u, 1.06, 0.94);
    zm[n] = _u;
  end;
    local function n() local _u = Hu(Mu);
    mm(_u, false);
    um.Text, um.TextTransparency = c(Uu(Mu)), _u and 0 or 0.5;
      for Hu, _u in ipairs(zm) do
      _u.BackgroundTransparency, _u.TextTransparency = Hu == Uu(Mu) and 0.15 or 0.4, Hu == Uu(Mu) and 0 or 0.2;
    end;
      if Dm then
      Dm.Text = ju.cap == Mu and "?" or P(ou()[Mu]) or "-";
    end;
  end;
  local Uu, Hu, _u = au("NumberValue", { p = Zu.r, n = "BarMenuAlpha" }), false;
    local function mm(gm) local Xm = 10 + - 3.8 * gm;
    local Jm = 10 / Xm;
    Zu.ratio = Xm;
    Im.Size, Im.Position = T(1, 0.85 / Jm), T(0.5, 0.5 / Jm);
    Xm = 0.925 / Jm;
    Jm = N(0, 1 - Xm);
    hu.Size, hu.Position, hu.Visible = T(0.4, Jm * 0.66), T(0.985, Xm + Jm * 0.5), gm > 0.01;
    jm.Rotation = 180 * gm;
    Zu.fit();
  end;
  zu(Uu.Changed, mm);
    local function hu(Im) if Hu == Im then
    return;
  end;
  Hu = Im;
    if Im then
    bu();
      if Nu then
      Nu();
    end;
      function Nu() hu(false);
    end;
    ju.closeDD = Nu;
    else
      if ju.closeDD == Nu then
      ju.closeDD = nil;
    end;
    Nu = nil;
  end;
    if _u then
    _u:Cancel();
  end;
  _u = Gu(Uu, { Value = Im and 1 or 0 }, 0.26, F);
end;
  for F, Gu in ipairs(zm) do
    Cu(Gu, function() local Gu = X(Wu.Value);
    Gu[Mu] = F;
    Wu:Set(Gu);
    hu(false);
    n();
  end);
end;
  Cu(um, function() hu(not Hu);
end);
  Cu(iu, function() local F = X(du.Value);
  local Gu = table.find(F, Mu);
    if Gu then
    table.remove(F, Gu);
    else
    F[#F + 1] = Mu;
  end;
  du:Set(F);
  n();
end);
  if Dm then
    Cu(Dm, function() ju.cap = Mu;
    tu();
  end);
end;
Zu.pt, Zu.s = n,((xu.Disp or xu.Name) .. " " .. Ru):lower();
n();
return Zu;
end;
  local function n(F) local Gu = vu:Row("QuickGroup", nil, nil, 22);
  local hu = lu({ p = Gu.r, n = "Label", A = V, P = T(0.025, 0.5), S = T(0.6, 0.8), x = F, X = B, Z = 5 });
  hu.TextColor3 = l;
  Ju({ p = Gu.r, n = "Line", A = K, P = T(0.985, 0.5), S = T(0.34, 0.08), B = p, T = 0.75, Z = 4 });
  Gu.lb2 = hu;
  Gu.hdr = true;
  return Gu;
end;
  local function F() if uu then
  return;
end;
uu = true;
local uu, Gu;
  for hu, iu in ipairs(ju.Tabs) do
    for Nu, Uu in ipairs(iu.Sections) do
      for iu, Hu in ipairs(Uu.rows) do
      hu = Hu.o;
        if hu then
          if Uu.noReg then
          else
            if Lu(hu) then
            Hu, iu = Q(hu.Section.t) .. "  >  " .. hu.Section.Disp;
              if Hu ~= uu then
              iu = n(Hu);
              k[#k + 1] = iu;
              uu = Hu;
              else
              iu = Gu;
            end;
            Nu = Qu(hu, Hu);
            Nu.hx = iu;
            k[#k + 1] = Nu;
            Gu = iu;
            else
          end;
        end;
        else
      end;
    end;
  end;
end;
end;
ku.onOpen = F;
  vu.extra = function(n) local Q, F = { }, false;
    for Lu, uu in ipairs(k) do
      if uu.hdr then
      else
      Lu = n == "" or uu.s:find(n, 1, true) ~= nil;
      uu.h.Visible = Lu;
      s(uu.lb, n);
        if Lu then
        Q[uu.hx] = true;
        F = true;
        else
      end;
    end;
  end;
    for Lu, Lu in ipairs(k) do
      if Lu.hdr then
      Lu.h.Visible = n == "" or Q[Lu] == true;
      s(Lu.lb2, n);
    end;
  end;
  return F;
end;
  local function k() local n = ou();
    for s, Q in ipairs(ju.Opts) do
    local F = Q.mirrorOf or Q;
    s = Q.row;
      if Iu[F.Type] and s and s.m and Q.Quick ~= false and F.Quick ~= false then
      local Q, Lu = m.KeyboardEnabled and P(n[F.Path]) or nil, s.m:FindFirstChild("OptionKeyChip");
        if Q then
        local n, P = F.Type == "button" and 0.772 or 0.822, s.nt and s.nt.Visible;
          if not Lu then
          Lu = Tu({ p = s.m, n = "OptionKeyChip", a = true, A = K, B = W, T = 0.35, Z = 7, eu(0.1) });
          pu(Lu);
          yu(Lu, 1.06, 0.94);
            Cu(Lu, function() ju.cap = F.Path;
            Lu.Text = "?";
          end);
          else
        end;
        Lu.Position, Lu.Size = T(n, 0.5), T(0.082, P and 0.315 or 0.42);
        Lu.Text = Q;
        P = n - 0.082 - 0.015;
        s.lbS = s.lbS or s.lb.Size;
        s.lb.Size = a(q(s.lbS.X.Scale, N(0.12, P - s.lb.Position.X.Scale)), 0, s.lbS.Y.Scale, 0);
          if s.nt then
          s.ntS = s.ntS or s.nt.Size;
          s.nt.Size = a(q(s.ntS.X.Scale, N(0.12, P - s.nt.Position.X.Scale)), 0, s.ntS.Y.Scale, 0);
        end;
        else
          if Lu then
          Lu:Destroy();
        end;
          if s.lbS then
          s.lb.Size = s.lbS;
          s.lbS = nil;
        end;
          if s.ntS then
            if s.nt then
            s.nt.Size = s.ntS;
            s.ntS = nil;
          end;
        end;
      end;
    end;
  end;
end;
ju.qChips = k;
  zu(m.InputBegan, function(K, n) if K.UserInputType ~= J.UserInputType.Keyboard then
  return;
  elseif m:GetFocusedTextBox() then
  return;
end;
  if ju.cap then
  local m = ju.cap;
  ju.cap = nil;
    if m == "__OPEN__" then
      if K.KeyCode ~= J.KeyCode.Escape then
      nu:Set(K.KeyCode.Name);
      else
      O();
    end;
    else
    local s = X(Vu.Value);
    s[m] = K.KeyCode ~= J.KeyCode.Escape and K.KeyCode.Name or nil;
    Vu:Set(s);
    tu();
  end;
  return;
end;
  if n then
  return;
end;
  if K.KeyCode.Name == c(nu.Value) then
  n = not ju.open;
  return ju:Show(n);
end;
  if not(Du.Value) then
  return;
end;
local m, X, s = next, ou();
  for Q, P in m, X, s do
    if P == K.KeyCode.Name then
    n = ju.ByPath[Q];
      if n then
        if Iu[n.Type] then
          if n.Type == "toggle" then
          n:Set(not n.Value);
          else
          n:Press();
        end;
        Ku(Q);
      end;
    end;
  end;
end;
end);
  du.ls[#du.ls + 1] = function() _();
  tu();
end;
  Wu.ls[#Wu.ls + 1] = function() _();
  tu();
end;
  Vu.ls[#Vu.ls + 1] = function() _();
  k();
  tu();
end;
    qu.ls[#qu.ls + 1] = function() for m, X in ipairs(ru) do
    X.pn.Position = T(Fu(m));
  end;
end;
cu.ls[#cu.ls + 1] = Lm;
  ju.qSync = function() Lm();
  _();
  k();
  tu();
  O();
end;
return ku;
end;
  Au.ConfigTab = function(m) local X = m;
  m = X.setTab:Section("Defaults", true);
    m:Button("Reset to Defaults", "Reset", function() X:Default();
  end, "Reset every feature to its built-in default", "Done!").Quick = false;
      m:Button("Turn Off All Toggles", "Turn Off", function() for K, K in ipairs(X.Opts) do
        if K.Type == "toggle" then
          if K.Value then
            if K.Tab ~= "Settings" then
              if K.Tab ~= "Config" then
                if K.Tab ~= "Quick" then
                K:Set(false);
              end;
            end;
          end;
        end;
      end;
    end;
  end, "Switch off every enabled toggle in the feature tabs", "Done!");
  local K, k = X:Tab("Config", "Right"), X:List();
  local n, s = K:Section("Config", true), "This config loads next time; use Load Config to load now";
  local Q = n:Text("Startup Config", "Startup Config: " .. X.Startup);
  Q.NoSave = true;
    local O = n:Toggle("Auto Save Config", X.AutoSave, function(_) if not(X.ready) then
    return;
  end;
  X.AutoSave = _;
  X:Mgr(true);
    if _ then
    X:Save();
  end;
end, "Auto save: " .. X.Active);
  local _ = n:Toggle("Auto Load Config", X.AutoLoad, function(P) if not(X.ready) then
  return;
end;
X.AutoLoad = P;
X:Mgr(true);
  if P then
  X:Load(X.Startup);
end;
end, "Auto load: " .. X.Startup);
O.Skip = true;
_.Skip = true;
n = K:Section("Profiles", true);
local P = n:Input("New Config Name", "New config name...");
P.Skip = true;
local F, Iu = { };
  local function Lu() Q:Set("Startup Config: " .. X.Startup);
  Q:Note(X.Startup:lower() ~= X.Active:lower() and s or "");
  O:Note("Auto save: " .. X.Active);
  _:Note("Auto load: " .. X.Startup);
    if Iu then
    Iu:Note("Save: " .. X.Active);
  end;
end;
X.cfgNotes = Lu;
    local function s() for Q, Q in ipairs(F) do
    Q:Refresh(X:List());
  end;
  Lu();
end;
    local function Q(O) for _ = 2, #F, 1 do
    F[_]:Set(O, true);
  end;
end;
  local function O(_) _ = _:match("^%s*(.-)%s*$");
    if _ == "" then
    return;
    elseif #_ > 48 then
    return;
    elseif _:find("[<>:\"/\\|%?%*%c]") then
    return;
    elseif _:find("[%. ]$") then
    return;
  end;
  local uu = _:upper():gsub("%..*$", "");
    if uu == "CON" then
    return;
    elseif uu == "PRN" then
    return;
    elseif uu == "AUX" then
    return;
    elseif uu == "NUL" then
    return;
    elseif uu == "CLOCK$" then
    return;
    elseif uu:match("^COM%d$") then
    return;
    elseif uu:match("^LPT%d$") then
    return;
  end;
  return _;
end;
  n:Button("Create New Config", "Create New", function() local _, uu = P.Value;
    if _:match("^%s*$") then
    local ju = 1;
    uu = "Default " .. ju;
      while X:Find(uu) do
      ju += 1;
      uu = "Default " .. ju;
    end;
    else
    uu = O(_);
      if uu then
        if X:Find(uu) then
        return;
      end;
      else
      return;
    end;
  end;
  _ = I[118](X:Collect());
    if X:Save(uu, I:Vy(_)) then
    P:Set("", true);
    s();
    Q(uu);
  end;
end, "New config copies current settings", "");
  local _, P = function(uu) local ju = false;
    for Du, du in ipairs(uu) do
    Du = X:Find(du);
      if Du then
        if Du:lower() ~= "default" then
        pcall(delfile, X.dirP .. "/configs/" .. Du .. ".json");
        pcall(delfile, X.dirP .. "/configs/" .. Du .. ".json.bak");
        ju = if Du:lower() == X.Active:lower() then
        true
        else
        ju;
          if Du:lower() == X.Startup:lower() then
          X.Startup = "Default";
        end;
        else
      end;
      else
    end;
  end;
    if ju then
      if not(X:Load("Default")) then
      X.Active = "Default";
      X:Save("Default", X:Collect());
    end;
  end;
  X:Mgr(true);
  s();
  F[1]:Set({ }, true);
end, { "Tick the configs to remove, then press Delete", "Delete" };
F[2] = n:Dropdown("Delete Config", k, { }, _, true, nil, nil, P);
  F[3] = n:Dropdown("Set Startup Config", k, X.Startup, function(P) local uu = X:Find(P);
    if not(uu) then
    return s();
  end;
  X.Startup = uu;
  X:Mgr(true);
  Lu();
end, false, nil, nil, { "Pick a config to auto load next time, then press Set", "Set Startup" });
  F[4] = n:Dropdown("Load Config", k, X.Active, function(P) X:Load(P);
end, false, nil, nil, { "Pick a config, then press Load to apply it now", "Load" });
  Iu = n:Button("Save Config", "Save", function() X:Save();
end, "Save: " .. X.Active, "");
_ = K:Section("Import / Export", true);
  F[5] = _:Dropdown("Export Config", k, X:Find(X.Active) or "Default", function(k) k = X:Find(k) or X:Find(X.Active) or "Default";
  local n = su(Yu(x(X, k)));
    if type(n) ~= "table" then
    return u.Notify("Export Failed", "Selected config does not exist.");
  end;
  n.Profile = k;
  local P = Eu({ Format = "ChilliLibraryConfig", ExportVersion = 1, Name = k, Config = n });
    if P and pcall(setclipboard, P) then
    u.Notify("Config Exported", k .. " was copied to the clipboard.");
    else
    u.Notify("Export Failed", "Clipboard is not available in this executor.");
  end;
end, false, nil, nil, { "Pick a config, then press Export to copy its text", "Export" });
local k = _:Input("Import Config Text", "Paste exported config JSON...");
k.Skip = true;
  _:Button("Import Config", "Import", function() local n = k.Value:match("^%s*(.-)%s*$");
  local _ = #n < 1048576 and su(n);
    if type(_) ~= "table" or _.Format ~= "ChilliLibraryConfig" or type(_.Config) ~= "table" then
    return u.Notify("Import Failed", "Paste exported config JSON first.");
  end;
  n = O(c(_.Name or "Imported"):sub(1, 40)) or "Imported";
  local O, P = n, 1;
    while X:Find(O) do
    P += 1;
    O = n .. " " .. P;
  end;
  _.Config.Profile = O;
  X:Save(O, _.Config);
  k:Set("", true);
  s();
  Q(O);
  u.Notify("Config Imported", "Imported: " .. O .. ". Open Load Config to apply, or Set Startup Config for Auto Load.", 5);
end, "Creates a config only; use Load Config or Set Startup after", "").Quick = false;
m = F;
F = { };
I:ly(F, 0, m[2], m[3], m[4], m[5]);
  for I, I in ipairs(F) do
  I.Skip = true;
end;
Lu();
return K;
end;
  Au.Finish = function(I) local m = I;
  m.ready = true;
    wu(function() if not(isfile and isfile(x(m, "Default"))) then
    m:Save("Default", m:Collect());
  end;
  local I = m.Startup;
    if not(m:Find(I)) then
    m.Startup = "Default";
  end;
  m.Active = m.Startup;
end);
  if m.AutoLoad then
      wu(function() for I = 1, 6, 1 do
      I = m.Startup;
        if m:Load(I) then
        break;
      end;
      task.wait(0.4);
    end;
  end);
end;
m.busy = false;
wu(m.qSync);
wu(m.cfgNotes);
  wu(function() if m.sizeOpt.Value ~= 100 then
  m:Scale(m.sizeOpt.Value / 100);
end;
end);
  wu(function() m:Select(m.Tabs[1]);
end);
m.gui.Enabled = true;
    task.spawn(function() for I = 1, 5, 1 do
    z.Heartbeat:Wait();
  end;
  local I = m.St["Open On Launch"];
    if I then
      if I.Value ~= false then
      m:Show(true);
    end;
    else
    m:Show(true);
  end;
end);
end;
    Au.Destroy = function(I) for m, m in ipairs(mu) do
    pcall(m.Disconnect, m);
  end;
  table.clear(mu);
  local m, X = ipairs, { I.gui, I.qgui, I.fgui, I.dlg };
    for I, I in m(X) do
      if I then
      pcall(I.Destroy, I);
    end;
  end;
end;
  Au.Dialog = function(I, m) local X = I;
  local K = U({ 0, S(92, 94, 106) }, { 0.057, S(70, 71, 82) }, { 1, S(38, 39, 46) });
    if X.dlg then
    X.dlg:Destroy();
  end;
    local function k(n, s, Q) return au("UIStroke", { p = n, ApplyStrokeMode = Q and b or r, Color = W, LineJoinMode = J.LineJoinMode.Round, Thickness = s });
  end;
    local function n(s, Q) return au("UIGradient", { p = s, Color = Q, R = 90 });
  end;
    local function s(Q, x, O, _, P, F, Iu, Lu, uu) local ju = au("TextLabel", { p = Q, P = e(O, _), S = e(P, F), FontFace = E, TextColor3 = p, TextSize = x, X = B, Text = Iu or "", Z = 12 });
      for Q, O in next, uu or { }, nil do
      ju[Q] = O;
    end;
    P = k(ju, N(1, x *(Lu and 0.065 or 0.08)), true);
      if Lu then
      n(P, H);
      n(ju, A);
    end;
    return ju;
  end;
  local Q = au("ScreenGui", { p = X.par, DisplayOrder = 2000000000, IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = J.ZIndexBehavior.Sibling });
  X.dlg = Q;
  Q:SetAttribute("ChilliRB", true);
  Tu({ p = Q, B = W, T = 0.45, Modal = true, S = i, Z = 1 });
  local i = Ju({ p = Q, a = true, A = G, B = W, T = 0.18, P = w, S = e(430, 316), Z = 10 });
  local A = au("UIScale", { p = i });
    local function H() local x = g();
    A.Scale = q(v(q(x.X / 1280, x.Y / 720), 0.72, 1.35), x.X * 0.96 / 430, x.Y * 0.94 / i.Size.Y.Offset);
  end;
  H();
    if workspace.CurrentCamera then
    local g = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(H);
      local function A() g:Disconnect();
    end;
    Q.Destroying:Connect(A);
  end;
  k(i, 2);
  I = Ju({ p = i, B = p, P = e(22, 22), S = e(5, 26), Z = 12 });
  n(I, R);
  k(I, 1.4);
  s(i, 21, 38, 20, 370, 30, m.Title, true);
  Ju({ p = i, B = p, T = 0.82, P = e(22, 58), S = e(386, 1), Z = 12 });
  n(s(i, 17, 22, 68, 386, 24, m.Warn, false, { TextColor3 = S(245, 165, 36) }), ColorSequence.new(S(250, 190, 90), S(245, 165, 36)));
  H, I = m.Body, { TextWrapped = true };
  I.TextYAlignment, I.LineHeight, I.TextTransparency = J.TextYAlignment.Top, 1.14, 0.12;
  s(i, 15, 22, 98, 386, 74, H, false, I);
  s(i, 14, 22, 176, 386, 46, m.Tip, false, { TextWrapped = true, TextYAlignment = J.TextYAlignment.Top, LineHeight = 1.12, TextColor3 = S(255, 176, 120), RichText = true });
    local function g(A) Q:Destroy();
      if X.dlg == Q then
      X.dlg = nil;
    end;
    wu(A);
  end;
    local function X(Q, A, x, O, _, P, F) local Iu = Tu({ p = i, a = true, T = 1, P = e(Q, A), S = e(x, O), Z = 14 });
    O = Ju({ p = Iu, A = G, B = P and S(30, 33, 40) or S(24, 26, 32), P = w, S = T(1, 0.92), Z = 12 });
    k(O, 1.6);
    x = Ju({ p = O, A = h, B = p, P = y, S = T(1, 0.9), Z = 12 });
    n(x, P and R or K);
    n(Ju({ p = x, A = G, B = p, P = w, S = T(0.965, 0.88), Z = 13 }), P and M or K);
    return Iu, s(Iu, F or 17, 0, 0, 0, 0, _, true, { AnchorPoint = G, Position = w, Size = T(0.9, 0.6), TextWrapped = true, TextXAlignment = J.TextXAlignment.Center, ZIndex = 15 });
  end;
  H, I = ipairs, { { 22, m.Cancel or "Cancel", m.no }, { 224, m.Accept or "OK", m.ok } };
    for m, K in H(I) do
    local I, h = K[1], K[2];
      local y, i = X(I, 244, 184, 46, h, m == 2), function() g(K[3]);
    end;
    y.MouseButton1Click:Connect(i);
  end;
end;
  Au.TopPick = function(I, m, g, X, K) local h = I;
  local y = I.main.Top;
  local i = y.Close:Clone();
  I = i:FindFirstChildOfClass("UIAspectRatioConstraint");
    if I then
    I:Destroy();
  end;
  i.Name, i.AnchorPoint, i.Position, i.Size = "Pick", f(1, 0.5), a(1 - 0.0882 / Bu, 0, 0.434, 0), a(0.205 / Bu, 0, 0.6588137149810791, 0);
  i.Parent = y;
  y = i.Main.Color;
  local I = y.Label;
  I.AnchorPoint, I.Position, I.Size = V, T(0.3, 0.5), T(0.64, 0.78);
  I.Text = m;
  au("ImageLabel", { p = y, n = "Icon", BackgroundTransparency = 1, AnchorPoint = V, Position = T(0.07, 0.5), Size = T(0.7, 0.7), SizeConstraint = J.SizeConstraint.RelativeYY, Image = L[1]("search"), ScaleType = J.ScaleType.Fit, ZIndex = 7 });
  local L;
    local function m() if L then
    L:Destroy();
    L = nil;
  end;
end;
  Cu(i, function() if L then
  return m();
end;
local y, k, n, s = h.main, i.AbsolutePosition, i.AbsoluteSize, #g > 6 and 2 or 1;
local h, i = n.Y * 0.8, n.X * 1.15 * s +(s - 1) * 4;
L = Ju({ p = y, n = "PickMenu", A = f(1, 0), B = W, T = 0.2, Z = 200, P = e(k.X - y.AbsolutePosition.X + n.X, k.Y - y.AbsolutePosition.Y + n.Y + 8), S = e(i + 8, math.ceil(#g / s) *(h + 4) + 4), eu(0.03) });
au("UIGridLayout", { p = L, CellSize = a(1 / s, -(s - 1) * 2, 0, h), CellPadding = a(0, 4, 0, 4), SortOrder = J.SortOrder.LayoutOrder });
au("UIPadding", { p = L, PaddingTop = d(0, 4), PaddingBottom = d(0, 4), PaddingLeft = d(0, 4), PaddingRight = d(0, 4) });
  for y, k in ipairs(g) do
  i = k == X;
  n = Tu({ p = L, n = "Item", LayoutOrder = y, B = i and p or S(24, 25, 30), T = i and 0 or 0.25, S = a(1, 0, 0, h), Z = 201, eu(0.05) });
    if i then
    fu(U({ 0, S(250, 190, 90) }, { 1, S(245, 165, 36) })).Parent = n;
  end;
  lu({ p = n, A = V, P = T(0.07, 0.5), S = T(0.86, 0.62), x = k, W = true, X = B, Z = 202 }, o);
    Cu(n, function() X = k;
    m();
    wu(K, k);
  end);
end;
end);
  return function(L) I.Text = L;
end;
end;
local I, L = Font.new("rbxasset://fonts/families/RobotoMono.json", J.FontWeight.Bold), { };
L.Center = J.TextXAlignment.Center;
L.Right = Z;
local m = { };
m.__index = m;
  local function g(X) return X == "code" and I or X or E;
end;
  local function I(X, V) if type(X) == "string" then
  return Color3.fromHex(X);
end;
return X or V;
end;
  local function X(V, K) return v(V or K, 0, 1);
end;
  local function V(K, h, y) local i, k = typeof(h), K:FindFirstChild("ChilliCanvasGradient");
    if i == "Instance" and h:IsA("UIGradient") then
      if k then
      k:Destroy();
    end;
    k = h:Clone();
    k.Name = "ChilliCanvasGradient";
    k.Parent = K;
    else
      if i == "ColorSequence" then
      k = k or au("UIGradient", { n = "ChilliCanvasGradient", p = K });
      k.Color = h;
      else
      return;
    end;
  end;
    if y ~= nil then
    k.Rotation = y;
  end;
end;
  local function K(h, y) local i = h:FindFirstChildOfClass("UICorner");
    if y <= 0 then
      if i then
      i:Destroy();
    end;
    return;
  end;
  (i or au("UICorner", { p = h })).CornerRadius = d(0, C(y + 0.5));
end;
  local function d(h, y, i, k, v, n, s) if not(s) then
    if y.StrokeColor == nil then
      if y.StrokeThickness == nil then
      return;
    end;
  end;
end;
local s, E = h:FindFirstChildOfClass("UIStroke"),(y.StrokeThickness or k) * v;
  if E <= 0 then
    if s then
    s:Destroy();
  end;
  return;
end;
s = s or au("UIStroke", { LineJoinMode = J.LineJoinMode.Round, p = h });
s.ApplyStrokeMode, s.Color, s.Thickness, s.Transparency = n, I(y.StrokeColor, i), N(0.01, E), X(y.StrokeTransparency, 0);
end;
  local function h(y, i) return C(y * i + 0.5);
end;
  local function y(i, k, v) local n = k.Width;
  i.Size, i.Position = a(n and 0 or 1, n and h(n, v) or 0, 0, h(k.Height or 1, v)), e(h(k.X or 0, v), h(k.Y or 0, v));
end;
  local function i(k, v, n) y(v, n, k.u);
    if n.Visible ~= nil then
    v.Visible = n.Visible ~= false;
  end;
  local s = I(n.Background);
    if s then
    v.BackgroundColor3, v.BackgroundTransparency = s, X(n.BackgroundTransparency, 0);
    elseif n.BackgroundTransparency ~= nil then
    v.BackgroundTransparency = X(n.BackgroundTransparency, 1);
  end;
    if n.Corner ~= nil then
    K(v, n.Corner * k.u);
  end;
end;
  local function k(v, n) v.pa[#v.pa + 1] = n;
  v.dirty = true;
end;
  local function v(n, s, E) E = if type(E) == "table" then
  E.Get()
  else
  E;
  n.pp[#n.pp + 1] = { s, E or n.root };
  n.dirty = true;
end;
  local function n(s, E, o, Q) v(s, E, o.Parent);
    local U = { Spec = o, Apply = Q, Get = function() return E;
  end
  };
      U.Set = function(E) for Q, A in next, E, nil do
      o[Q] = A;
    end;
    k(s, U);
    return U;
  end;
  s.el[#s.el + 1] = U;
  k(s, U);
  return U;
end;
  local function k(s, E, o, Q) E.Text, E.FontFace, E.TextSize, E.TextColor3 = c(o.Text or ""), g(o.Font), N(6, C(s.ts *(o.Scale or 1) + 0.5)), I(o.Color, Q);
end;
  m.Frame = function(g, s) local E = Ju({ n = s.Name or "Panel", B = W, T = 1, Z = 6 });
    return n(g, E, s, function() i(g, E, s);
    d(E, s, W, 0.06, g.u, r);
    V(E, s.Gradient, s.GradientRotation);
  end);
end;
  m.Text = function(g, s) local E = au("TextLabel", { n = s.Name or "Text", RichText = true, Z = s.ZIndex or 7 });
    return n(g, E, s, function() k(g, E, s, g.sty.TextColor);
    E.TextWrapped, E.LineHeight, E.TextStrokeTransparency, E.TextXAlignment, E.TextYAlignment = s.Wrap ~= false, g.lh, X(s.TextStrokeTransparency, g.sty.TextStrokeTransparency), L[s.Align] or B, s.VAlign == "center" and J.TextYAlignment.Center or J.TextYAlignment.Top;
    V(E, s.Gradient, s.GradientRotation);
    d(E, s, W, 0.1, E.TextSize, b);
    i(g, E, s);
  end);
end;
  m.Button = function(L, g) local V, s, E = Tu({ n = "Button", B = I(g.Background, W), RichText = true, Z = 8 }), false, false;
    local function o() local Q = X(g.BackgroundTransparency, 0.35);
    local U = E and X(g.PressTransparency, Q - 0.18) or s and X(g.HoverTransparency, Q - 0.12);
    V.BackgroundTransparency = U or Q;
  end;
    local Q = n(L, V, g, function() k(L, V, g, p);
    d(V, g, W, 0.05, L.u, r, true);
    K(V,(g.Corner or 0.3) * L.u);
    y(V, g, L.u);
    o();
  end);
    zu(V.MouseEnter, function() s = true;
    o();
  end);
    zu(V.MouseLeave, function() s, E = false, false;
    o();
  end);
    zu(V.MouseButton1Down, function() E = true;
    o();
  end);
    zu(V.MouseButton1Up, function() E = false;
    o();
  end);
    zu(V.Activated, function() pcall(g.Callback, Q);
  end);
  return Q;
end;
  m.Image = function(L, g) local V = au("ImageLabel", { n = "Image", B = W, T = 1, ScaleType = J.ScaleType.Fit, Z = g.ZIndex or 7 });
    return n(L, V, g, function() V.Image = c(g.Image or "");
    i(L, V, g);
    d(V, g, p, 0.08, L.u, r);
    K(V,(g.Corner or 0.3) * L.u);
  end);
end;
  m.Bar = function(L, g) local d = Ju({ n = "Bar", C = true, Z = 7 });
  local V = Ju({ p = d, n = "Fill", S = T(0, 1), Z = 8 });
    return n(L, d, g, function() i(L, d, g);
    V.BackgroundColor3, V.Size = I(g.FillColor, l), T(X(g.Alpha, 0), 1);
    local I =(g.Corner or 0.16) * L.u;
    K(d, I);
    K(V, I);
  end);
end;
  m.Root = function(I) return I.root;
end;
  m.Dock = function(I) return I.dock;
end;
  m.Unit = function(I) return I.u;
end;
  m.Width = function(I) return I.w;
end;
  m.TextSize = function(I) return I.ts;
end;
  m.Query = function(I) return I.query;
end;
  m.SetDock = function(I, L, g) I.du, I.dg = N(0, L), g.Gap;
  I.dirty = true;
    if g.Divider ~= nil then
    I.dr = g.Divider ~= false;
  end;
end;
  m.SetContentLines = function(I, L) I.ch = Y(L * I.u);
  I.dirty = true;
end;
  m.OnResize = function(I, L) I.rh[#I.rh + 1] = L;
end;
m.Attach = v;
    local function I(L) for g = #L.pp, 1, - 1 do
    local X = L.pp[g];
      if X[1].Parent == nil then
        if X[2].Parent ~= nil then
        X[1].Parent = X[2];
      end;
    end;
      if X[1].Parent ~= nil then
      table.remove(L.pp, g);
    end;
  end;
end;
  local function L(g) local X = game;
    if not(g:IsDescendantOf(X)) then
    return false;
  end;
    while g do
      if g:IsA("GuiObject") then
        if not(g.Visible) then
        return false;
      end;
    end;
      if g:IsA("LayerCollector") then
      return g.Enabled;
    end;
    g = g.Parent;
  end;
  return false;
end;
  Ou.Surface = function(g, X) local d = X.Style;
  local l = X.ShowTitle ~= false;
  local V = X.Search == true;
  local K = g:Row(X.Name);
  K.canvas = true;
  K.ratio = nil;
  local g = K.r;
  local y = K.m;
  local i = K.lb;
  local k = y:FindFirstChildOfClass("UIStroke");
  y.ClipsDescendants, y.BackgroundTransparency, k.Transparency, i.AnchorPoint = true, d.BackgroundTransparency, d.StrokeTransparency or 0, f(0, 0);
  i.Visible = l;
    pcall(function() k.StrokeSizingMode = J.StrokeSizingMode.FixedSize;
  end);
  local f = Ju({ p = y, n = "SearchField", A = G, B = W, T = 0.6, V = V, Z = 4, eu(0.1) });
  local W = pu(au("TextBox", { p = f, n = "SearchInput", A = G, P = w, S = T(0.9, 0.56), PH = X.SearchPlaceholder or "Search...", PC3 = Xu, Z = 5 }));
  local T = au("ScrollingFrame", { p = y, n = "CanvasScroll", a = true, T = 1, CanvasSize = a(), ElasticBehavior = J.ElasticBehavior.Never, ScrollBarImageColor3 = d.ScrollBarColor or p, ScrollingDirection = J.ScrollingDirection.Y, Z = 5 });
  local p = Ju({ p = y, n = "CanvasDock", T = 1, V = false, Z = 7 });
  local G = Ju({ p = y, n = "CanvasDockRule", B = S(170, 174, 184), V = false, Z = 7 });
  local S = Ju({ p = T, n = "CanvasRoot", AutomaticSize = J.AutomaticSize.Y, T = 1, S = Su(0), Z = 6 });
  local J = setmetatable({ sty = d, root = S, dock = p, el = { }, pp = { }, pa = { }, rh = { }, b = X.Build, u = 16, ts = 13, lh = d.LineHeight, w = 0, query = "", du = 0, dr = true, dirty = true }, m);
    local function m() local w, v = g.Parent, g.AbsoluteSize.X;
      if w then
        if v <= 0 then
        return;
      end;
      else
      return;
    end;
    local n = w.AbsoluteSize.X * j / Bu;
    local s, E = n / 10 * 0.85, v * 0.025;
    local o, Q = s * 0.2 *(d.Padding or 1), N(8, C(n * 0.026 * d.TextScale + 0.5));
    local U, A = Q * d.LineHeight, N(1, v - E * 2);
    J.ts = Q;
    J.u = U;
    J.w = A;
    k.Thickness = N(1, s * 0.05);
    local k, H = v * 0.28, v * 0.845;
      if V then
      f.Size, f.Position = e(k, s * 0.62), e(H, s / 2);
    end;
    w = s * 0.64;
    i.Position, i.Size = e(E,(s - w) / 2), e(N(1,(V and H - k / 2 - E or v - E) - E), w);
    k =(l or V) and s or o;
      if J.du > 0 then
      v, w, H = h(J.du, U), h(J.dg, U), J.dr and N(1, C(Q * 0.12 + 0.5)) or 0;
      p.Visible, p.Position, p.Size = true, e(E, k), e(A, v);
      G.Visible = H > 0;
        if H > 0 then
        G.Position, G.Size = e(E, k + v + w), e(A, H);
        k += v + w * 2 + H;
        else
        k += v + w;
      end;
      else
      p.Visible = false;
      G.Visible = false;
    end;
    I(J);
    w = J.b;
      if w then
      J.b = nil;
      wu(w, J, A, U);
    end;
      for p, p in ipairs(J.rh) do
      wu(p, J, A, U);
    end;
    I(J);
      for p, p in ipairs(J.el) do
      pcall(p.Apply);
    end;
    w = N(J.ch or Y(S.AbsoluteSize.Y), Y(U * d.MinLines), 1);
    Q = q(w, Y(U * C(d.MaxLines)));
    H = w > Q + 0.5;
    T.Position, T.Size, T.CanvasSize = e(E, k), e(A, Q), e(0, w);
    T.ScrollBarThickness = H and N(2, C(n * 0.006 + 0.5)) or 0;
    T.ScrollingEnabled = H;
    E = N(1, Y(k + Q + o));
    y.Size = Su(E);
    g.Size = a(j, 0, 0, E + Y(s * 0.15 / 0.85));
  end;
    K.fit = function() J.dirty = true;
  end;
  local j = - 1;
  local a = - 1;
    gu(g, "AbsoluteSize", function() if t(g.AbsoluteSize.X - j) >= 0.5 then
    j = g.AbsoluteSize.X;
    J.dirty = true;
  end;
end);
  gu(S, "AbsoluteSize", function() if t(S.AbsoluteSize.Y - a) >= 0.5 then
  a = S.AbsoluteSize.Y;
  J.dirty = true;
end;
end);
Pu(K.fit);
  gu(W, "Text", function() if J.query ~= W.Text then
  J.query = W.Text;
  J.dirty = true;
  pcall(X.OnSearch, J, J.query);
end;
end);
  zu(W.Focused, function() D(f, 0.42, 0.16);
end);
  zu(W.FocusLost, function() D(f, 0.6, 0.16);
end);
local j, D, X = 0.2, true, 0;
  zu(z.Heartbeat, function(z) if g.Parent == nil then
  return;
end;
j += z;
  if j >= 0.2 then
  j = 0;
  D = L(g);
end;
  if #J.pp > 0 then
  I(J);
  J.dirty = true;
end;
  if #J.pa > 0 then
    for I, I in ipairs(J.pa) do
    pcall(I.Apply);
  end;
  table.clear(J.pa);
  J.dirty = true;
end;
  if J.dirty then
    if D then
      if os.clock() - X >= 0.1 then
      z = os.clock();
      J.dirty = false;
      X = z;
      local I, L = pcall(m);
        if not(I) then
        J.dirty = true;
          if not(J.warned) then
          J.warned = true;
          u.errs[#u.errs + 1] = "canvas " .. c(L);
        end;
      end;
    end;
  end;
end;
end);
end;
Ou.CreateCanvas = Ou.Surface;
  Ou.CreateText = function(I, L) return I:Text(L.Name, L.Text);
end;
  Ou.CreateToggle = function(I, L) return I:Toggle(L.Name, L.Default, L.Callback, L.Note);
end;
  Ou.CreateDropdown = function(I, L) return I:Dropdown(L.Name, L.Options, L.Default, L.Callback, L.Multi, L.Note);
end;
end;
return u;
end;
end;
  end
