-- hub step 39  50_system#3  (e107_91.lua line 23874, 18466 chars)
S("50_system#3", function() local L = Xu.Performance;
    r(L, "FPS Cap", "fpsCap", 10, 1000, 240, " FPS", 1, function(j) pcall(setfpscap, D[25].no3d and math.min(j, 40) or j);
  end);
  local j, l, K = { }, setmetatable, { __mode = "k" };
  local h, w, i = l({ }, K), setmetatable, { __mode = "k" };
  local l, K, C = w({ }, i), setmetatable, { __mode = "k" };
  local N, q, Y, E, o, Q, U, H, x = K({ }, C), { }, { ParticleEmitter = "Enabled", Trail = "Enabled", Beam = "Enabled", Fire = "Enabled", Smoke = "Enabled", Sparkles = "Enabled", PointLight = "Enabled", SpotLight = "Enabled", SurfaceLight = "Enabled", Explosion = "Visible" }, { Part = 1, MeshPart = 1, UnionOperation = 1, WedgePart = 1, CornerWedgePart = 1, TrussPart = 1 }, { "LeaderboardsController", "KrakenController", "Mushrooms", "Scenery", "WorkspaceRainbowPartsController", "SubBiomesController", "PlotSignManagerController", "AssetHoverDataDisplay", "AssetBillboardController", "WallTimer", "StaffTagController" }, { "PlacedEggRenderer", "OfflineMoneyInPlotUIController", "EggHolders" }, { "Heartbeat", "RenderStepped", "Stepped", "PreRender", "PreSimulation", "PostSimulation", "PreAnimation" }, "Strong", 0;
  local K, R = Enum.Material.SmoothPlastic;
      local function B(_, Z, b) local r, ju = pcall(function() return _[Z];
    end);
      if r then
        if ju ~= b then
        j[#j + 1] = { _, Z, ju };
          pcall(function() _[Z] = b;
        end);
      end;
    end;
  end;
    local function _(Z, b, r) local ju = h[Z];
      if ju then
      else
      ju = { };
      h[Z] = ju;
    end;
      if ju[b] == nil then
      ju[b] = r;
    end;
  end;
    local function Z(b, r, ju) local Du = b[r];
      if Du ~= ju then
      _(b, r, Du);
      b[r] = ju;
    end;
  end;
      local function b(r) for ju, Du in ipairs(g:GetPlayers()) do
      ju = Du.Character;
        if ju then
          if r == ju then
          return true;
          elseif r:IsDescendantOf(ju) then
          return true;
        end;
      end;
    end;
  end;
  local r = Enum.Material.ForceField;
    local function ju(Du) local mu = Du.ClassName;
      if E[mu] then
      Z(Du, "CastShadow", false);
        if x >= 2 then
        local zu = Du.Material;
          if zu ~= K then
            if zu ~= r then
            _(Du, "Material", zu);
            Du.Material = K;
          end;
        end;
          if Du.Reflectance > 0 then
          Z(Du, "Reflectance", 0);
        end;
      end;
        if x >= 3 then
          if mu == "MeshPart" then
          Z(Du, "TextureID", "");
        end;
      end;
      elseif Y[mu] then
      Z(Du, Y[mu], false);
      elseif mu == "Animator" then
      l[Du] = true;
      else
      local K = x >= 2 and(mu == "Decal" or mu == "Texture");
        if K then
        Z(Du, "Transparency", 1);
        elseif x >= 2 and mu == "Highlight" then
        Z(Du, "Enabled", false);
        elseif x >= 3 and mu == "SpecialMesh" then
        Z(Du, "TextureId", "");
        elseif x >= 3 then
          if mu == "SurfaceAppearance" then
          Z(Du, "Parent", nil);
        end;
      end;
    end;
  end;
  local K, _ = { }, 1;
    local function Z() if R then
    return;
  end;
  local r = D[61];
    R = r.Heartbeat:Connect(function() local r = os.clock();
      while true do
      local Du = _;
      local mu = Du <= #K;
        if not(mu and os.clock() - r < 0.001) then
        break;
      end;
      mu = K[_];
      _ += 1;
        if type(mu) == "function" then
        mu();
        elseif mu.Parent and not(mu:IsA("Model") and g:GetPlayerFromCharacter(mu)) then
        local Du, zu = ipairs, I[118](mu:GetChildren());
          for gu, Su in Du(I:Vy(zu)) do
          gu = K;
          gu[#gu + 1] = Su;
        end;
          if x > 0 then
            if mu ~= workspace then
            pcall(ju, mu);
          end;
        end;
      end;
    end;
    r = _;
      if r > #K then
      K, _ = { }, 1;
      R:Disconnect();
      R = nil;
    end;
  end);
end;
  local function R(r) local Du, mu = x > 0;
    if Du then
    local zu = E[r.ClassName] or Y[r.ClassName] or r.ClassName == "Animator" or x >= 2 and(r.ClassName == "Decal" or r.ClassName == "Texture" or r.ClassName == "Highlight");
    mu = zu or x >= 3 and(r.ClassName == "SpecialMesh" or r.ClassName == "SurfaceAppearance");
    else
    mu = Du;
  end;
    if mu then
      if not(b(r)) then
      pcall(ju, r);
    end;
  end;
end;
    local function Y(E) for b, r in next, q, nil do
      if not(E and E[r]) then
      pcall(b.Enable, b);
      q[b] = nil;
    end;
  end;
    if E then
      if not(getconnections) then
      return;
    end;
    else
    return;
  end;
  local b = ipairs;
    for r, ju in b(U) do
    local U, U, b = D[61], pcall(getconnections, D[61][ju]);
      for Du, mu in ipairs(U and b or { }) do
      r = mu.Function;
      ju = r and select(2, pcall(debug.info, r, "s"));
      Du = type(ju) == "string" and ju:match("([%w_]+)$");
        if Du then
          if E[Du] then
            if not(q[mu]) then
              if pcall(mu.Disable, mu) then
              q[mu] = Du;
            end;
          end;
        end;
      end;
    end;
  end;
end;
  local function q(E, U) local b, r = workspace.CurrentCamera, D[1];
  local ju, Du = r.Character, b and b.CFrame.Position;
    for mu in next, l, nil do
    r = mu.Parent and mu:FindFirstAncestorOfClass("Model");
      if r then
      b = E and Du and not(ju and r:IsDescendantOf(ju)) and(r:GetPivot().Position - Du).Magnitude > U;
        for U, U in ipairs(mu:GetPlayingAnimationTracks()) do
          if b and not N[U] then
          N[U] = U.Speed;
          U:AdjustSpeed(0);
          elseif b then
          elseif N[U] then
          U:AdjustSpeed(N[U]);
          N[U] = nil;
        end;
      end;
      else
      l[mu] = nil;
    end;
  end;
    if not(E) then
      for E, U in next, N, nil do
      pcall(E.AdjustSpeed, E, U);
    end;
    table.clear(N);
  end;
end;
local N = Lu({ name = "Optimizer", gap = 2, info = true });
  N.on = function() local E = x;
  return E >= 2;
end;
  N.fn = function() local E = { };
    for U, U in ipairs(o) do
    E[U] = true;
  end;
    if x >= 3 then
      for o, o in ipairs(Q) do
      E[o] = true;
    end;
  end;
  E.HalloweenDimensionController = true;
  Y(E);
  q(true, x >= 3 and 60 or 120);
end;
  local function E() x = 0;
  Ju("opt", nil);
  Y(nil);
  q(false);
    for q = #j, 1, - 1 do
    local Y = j[q];
      pcall(function() Y[1][Y[2]] = Y[3];
    end);
  end;
  table.clear(j);
  table.clear(K);
  _ = 1;
    for j, q in next, h, nil do
    local Y = K;
        Y[#Y + 1] = function() for Y, o in next, q, nil do
          pcall(function() j[Y] = o;
        end);
      end;
    end;
  end;
  table.clear(h);
  table.clear(l);
  Z();
end;
  local function j() E();
  local l = D[25];
    if not(l.opt) then
    return;
  end;
  l = H == "Max" and 3 or H == "Strong" and 2;
  x = l or 1;
  local h, q, Y = settings().Rendering, z("Lighting"), workspace.Terrain;
  B(h, "QualityLevel", Enum.QualityLevel.Level01);
  B(h, "MeshPartDetailLevel", Enum.MeshPartDetailLevel.Level01);
    pcall(function() B(UserSettings():GetService("UserGameSettings"), "SavedQualityLevel", Enum.SavedQualitySetting.QualityLevel1);
  end);
  h, l = next, { GlobalShadows = false, ShadowSoftness = 0, FogEnd = 9000000000, EnvironmentDiffuseScale = 0, EnvironmentSpecularScale = 0, Brightness = math.min(q.Brightness, 2) };
    for o, Q in h, l, nil do
    B(q, o, Q);
  end;
    if x >= 3 then
    B(q, "Technology", Enum.Technology.Compatibility);
  end;
  h = { Decoration = false, WaterWaveSize = 0, WaterWaveSpeed = 0, WaterReflectance = 0, WaterTransparency = 1 };
    for l, o in next, h, nil do
    B(Y, l, o);
  end;
    for l, l in ipairs(q:GetChildren()) do
      if l:IsA("PostEffect") then
      B(l, "Enabled", false);
      elseif l:IsA("Atmosphere") then
      B(l, "Density", 0);
      B(l, "Haze", 0);
      B(l, "Glare", 0);
      elseif l:IsA("Clouds") then
      B(l, "Enabled", false);
    end;
  end;
  Ju("opt", workspace.DescendantAdded, R);
  Y = K;
  Y[#Y + 1] = workspace;
  Z();
  N.at = 0;
end;
table.insert(D[20].cleanup, E);
local l = D[20];
  l.optLeft = function() local l = #K - _;
  return l + 1;
end;
w = P(L, "Optimizer", "opt", false, j);
  L:Dropdown("Optimizer Mode", { "Balanced", "Strong", "Max" }, "Strong", function(l) H = l;
  l = D[25];
    if l.opt then
    j();
  end;
end, false, nil, w):When(w);
  local function j(l) local K = D[20];
    if K.fpsShow then
    local K = D[20];
    K.fpsShow(l);
  end;
end;
  L:Slider("FPS and Ping Size", 60, 160, 100, function(l) local K = D[20];
    if K.fpsSize then
    local K = D[20];
    K.fpsSize(l);
  end;
end, "%", 1, nil,(P(L, "Show FPS And Ping", "fpsHud", true, j)));
local j, l, K = W("Folder", { }), setmetatable, { __mode = "k" };
local h, N, q = l({ }, K), { ClientRenderedAssets = true, PlacedEggRenders = true }, D[20];
q.hidden = j;
  local function l(q) local Y = D[1];
  return tonumber(q:GetAttribute("OwnerUserId") or q.Name:match("^(%d+)_")) == Y.UserId;
end;
  local function q(Y) local E = l(Y);
  Y = nil;
    if E then
    local l = D[25];
    Y = l.hideMine;
    else
    Y = E;
  end;
  local l;
    if Y then
    l = Y;
    else
    local Y = not E;
      if E then
      l = Y;
      else
      local Y = D[25];
      l = Y.hideOthers;
    end;
  end;
  return l;
end;
  local function l(Y) if Y.Parent ~= j then
    if q(Y) then
    h[Y] = Y.Parent;
    Y.Parent = j;
  end;
end;
end;
    local function Y() for E, o in next, h, nil do
      if not(q(E)) then
      h[E] = nil;
        if o.Parent then
          if E.Parent == j then
          E.Parent = o;
        end;
      end;
    end;
  end;
  local j = D[25];
  local h, q = j.hideMine;
    if h then
    q = h;
    else
    j = D[25];
    q = j.hideOthers;
  end;
    for h in next, N, nil do
    j = workspace:FindFirstChild(h);
      for E, E in ipairs(j and j:GetChildren() or { }) do
      l(E);
    end;
      Ju("hide" .. h, j and q and j.ChildAdded, function(j) task.defer(l, j);
    end);
  end;
    Ju("hideW", q and workspace.ChildAdded, function(j) if N[j.Name] then
    task.defer(Y);
  end;
end);
end;
  table.insert(D[20].cleanup, function() local j, l = D[25], D[25];
  j.hideMine = false;
  l.hideOthers = false;
  Y();
end);
local j = W("ScreenGui", { Name = "", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = - 1000, Enabled = false, Parent = gethui and gethui() or z("CoreGui") });
local l = W("Frame", { Parent = j, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 });
  table.insert(D[20].cleanup, function() j:Destroy();
end);
local h = Lu({ name = "Render", gap = 180, at = 1 / 0 });
local N;
  w = P(L, "Disable 3D Render", "no3d", false, function(q) local Y, Y = D[61], D[61];
  pcall(D[61].Set3dRenderingEnabled, D[61], not q);
  local Y, E, o = pcall, setfpscap;
    if q then
    local Q;
    Q, o = D[25], math.min(D[25].fpsCap, 40);
    else
    o = q;
  end;
  local Q;
    if o then
    Q = o;
    else
    local o = D[25];
    Q = o.fpsCap;
  end;
  Y(E, Q);
    pcall(function() local Y = settings().Rendering;
      if q then
      N = N or Y.QualityLevel;
      Y.QualityLevel = Enum.QualityLevel.Level01;
      elseif N then
      local E = D[25];
        if not(E.opt) then
        Y.QualityLevel = N;
        N = nil;
      end;
    end;
  end);
  j.Enabled = q;
  h.at = q and os.clock() + 180 or 1 / 0;
end);
l.BackgroundColor3 = Color3.new(1, 1, 1);
  F(L, "Background Color", "no3dColor", { "White", "Black" }, "White", function(N) l.BackgroundColor3 = N == "White" and Color3.new(1, 1, 1) or Color3.new(0, 0, 0);
end, false, nil, w):When(w);
  h.on = function() local l = D[25];
  return l.no3d;
end;
  h.fn = function() local l, l = D[61], D[61];
  pcall(D[61].Set3dRenderingEnabled, D[61], true);
  task.wait(2);
  local l = D[25];
    if l.no3d then
    local l, l = D[61], D[61];
    pcall(D[61].Set3dRenderingEnabled, D[61], false);
  end;
end;
local l, h, w = z("StarterGui"), setmetatable, { __mode = "k" };
local N, q, Y = h({ }, w), setmetatable, { __mode = "k" };
local w, E, o = q({ }, Y), { }, { };
  local function q(Q) w[Q] =(w[Q] or 0) + 1;
  Q.Enabled = false;
end;
  local function Q(U) if U:IsA("LayerCollector") then
    if U == j then
    return;
    elseif N[U] ~= nil then
    return;
  end;
  else
  return;
end;
N[U] = U.Enabled;
  E[#E + 1] = U:GetPropertyChangedSignal("Enabled"):Connect(function() local j = D[25];
    if not(j.hideUI) then
    return;
  end;
    if U.Enabled then
    N[U] = true;
    q(U);
    else
    j = w[U];
      if j then
        if j > 0 then
        w[U] = w[U] - 1;
        else
        N[U] = false;
      end;
      else
      N[U] = false;
    end;
  end;
end);
  if U.Enabled then
  q(U);
end;
end;
local j = D[20];
  j.hideUI = function(j) local q = D[25];
    if q.hideUI == j then
    return;
  end;
  q = D[25];
  q.hideUI = j;
  q = D[1];
  local U = q:FindFirstChildOfClass("PlayerGui");
  Ju("hideUI", j and U and U.ChildAdded, Q);
    if j then
      for j, j in ipairs(U and U:GetChildren() or { }) do
      Q(j);
    end;
    local j, Q = ipairs, I[118](Enum.CoreGuiType:GetEnumItems());
      for U, H in j(I:Vy(Q)) do
        if H ~= Enum.CoreGuiType.All then
          if l:GetCoreGuiEnabled(H) then
          U = o;
          U[#U + 1] = H;
          pcall(l.SetCoreGuiEnabled, l, H, false);
        end;
      end;
    end;
    else
      for j, j in ipairs(E) do
      j:Disconnect();
    end;
      for j, Q in next, N, nil do
        if j.Parent then
          if Q then
          j.Enabled = true;
        end;
      end;
    end;
    q = o;
      for j, j in ipairs(q) do
      pcall(l.SetCoreGuiEnabled, l, j, true);
    end;
    table.clear(N);
    table.clear(w);
    table.clear(E);
    o = { };
  end;
end;
Y = D[25];
Y.hideUI = false;
h = D[20];
  if h.hudUI then
  C = D[20];
  C.hudUI(L);
end;
local L = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
local j = Color3.fromRGB(58, 255, 55);
local l = Color3.fromRGB(255, 214, 84);
local h = Color3.fromRGB(255, 96, 96);
local w = Color3.fromRGB(150, 150, 158);
local C = M:State("FPS and Ping Position", { });
local N, q, Y, E, o;
local Q, U, H, x, R = 1, 0, 0;
  local function B() if Y then
  local _ = workspace.CurrentCamera;
  local Z = _ and _.ViewportSize or Vector2.new(1280, 720);
  Z = if Z.X < 1 then
  Vector2.new(1280, 720)
  else
  Z;
  _ = Y;
  _.Scale = math.clamp(Z.X * 0.085 / 132, 0.7, 1.4) * Q;
end;
end;
  local function _(Z, F, b, r) local ju = { Parent = q, BackgroundTransparency = 1, Position = UDim2.fromOffset(Z, 9), Size = UDim2.fromOffset(F, 16), Text = r or "", TextColor3 = b, TextScaled = true, TextXAlignment = Enum.TextXAlignment.Left, FontFace = L };
  return W("TextLabel", ju);
end;
  local function L() if N then
  N:Destroy();
end;
N, q, Y, E, o, x, R, U = nil, nil, nil, nil, nil, nil, nil, 0;
end;
  local function Z() L();
  N = W("ScreenGui", { DisplayOrder = 58, IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling });
  local F = C.Value;
  q = W("Frame", { Parent = N, Active = true, BackgroundColor3 = Color3.fromRGB(24, 24, 28), BackgroundTransparency = 0.28, BorderSizePixel = 0, Size = UDim2.fromOffset(132, 34), Position = type(F) == "table" and type(F.XOffset) == "number" and type(F.YOffset) == "number" and UDim2.new(tonumber(F.XScale) or 0, F.XOffset, tonumber(F.YScale) or 0, F.YOffset) or UDim2.fromOffset(16, 16) });
  W("UICorner", { Parent = q, CornerRadius = UDim.new(0, 12) });
  W("UIStroke", { Parent = q, Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.9 });
  Y = W("UIScale", { Parent = q });
  B();
  E = _(12, 34, j);
  _(48, 22, w, "FPS");
  W("Frame", { Parent = q, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.85, BorderSizePixel = 0, Position = UDim2.new(0, 74, 0.5, 0), Size = UDim2.fromOffset(1, 14) });
  o = _(82, 30, j);
  _(113, 14, w, "ms");
  F = N;
  F.Parent = gethui and gethui() or z("CoreGui");
  local w, N, Y, _;
    q.InputBegan:Connect(function(F) if not(w) then
      if F.UserInputState == Enum.UserInputState.Begin then
      local b = D[20];
        if b.press(F) then
        local b, r, ju = F.UserInputType == Enum.UserInputType.Touch and F or nil, Vector2.new(F.Position.X, F.Position.Y), q.Position;
        w, N, Y, _ = true, b, r, ju;
      end;
    end;
  end;
end);
  Ju("fpsDrag", z("UserInputService").InputChanged, function(F) local b = w and q and(N and F == N or(if N then
  not N
  else
  F.UserInputType == Enum.UserInputType.MouseMovement));
    if b then
    local b, r = Vector2.new(F.Position.X, F.Position.Y) - Y, q;
    r.Position = UDim2.new(_.X.Scale, _.X.Offset + b.X, _.Y.Scale, _.Y.Offset + b.Y);
  end;
end);
  Ju("fpsEnd", z("UserInputService").InputEnded, function(Y) local _ = w and(N and Y == N or(if N then
  not N
  else
  Y.UserInputType == Enum.UserInputType.MouseButton1));
    if _ then
    w = false;
      if q then
      Y = q.Position;
      C:Set({ XScale = Y.X.Scale, XOffset = Y.X.Offset, YScale = Y.Y.Scale, YOffset = Y.Y.Offset });
    end;
  end;
end);
end;
  if workspace.CurrentCamera then
  d(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), B);
end;
table.insert(D[20].cleanup, L);
local w = D[20];
  w.fpsSize = function(w) Q = math.clamp((tonumber(w) or 100) / 100, 0.6, 1.6);
  B();
end;
local w = D[20];
  w.fpsShow = function(w) if w then
  Z();
  else
  L();
end;
end;
i = D[61];
  Ju("fpsC", i.RenderStepped, function(L) if not(E) then
  return;
end;
L = math.clamp(L, 0.001, 1);
local w, i = U <= 0 and 1 / L;
  if w then
  i = w;
  else
  local C = U;
  i = C +(1 / L - U) *(1 - math.exp(- L * 8));
end;
U = i;
  if os.clock() < H then
  return;
end;
H = os.clock() + 0.2;
i = math.floor(U + 0.5);
  if tostring(i) ~= x then
  x = tostring(i);
  local L, C, N, q = E, E, x, i >= 100 and j or i >= 50 and l or h;
  L.Text = N;
  C.TextColor3 = q;
end;
  w, i = pcall(function() return z("Stats").Network.ServerStatsItem["Data Ping"]:GetValue();
end);
local L = math.floor((w and i or 0) + 0.5);
  if tostring(L) ~= R then
  R = tostring(L);
  local w, i, C, N = o, o, R, L <= 90 and j or L <= 180 and l or h;
  w.Text = C;
  i.TextColor3 = N;
end;
end);
K = D[20];
K.fpsShow(D[25].fpsHud ~= false);
end)
