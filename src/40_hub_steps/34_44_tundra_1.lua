-- hub step 34  44_tundra#1  (e107_91.lua line 19961, 57382 chars)
S("44_tundra#1", function() local function L() local K = workspace:FindFirstChild("FrozenCrossing");
    return K and(K:FindFirstChild("Map"));
  end;
    local function K() local N = L();
    local o = N and(N:FindFirstChild("State"));
    return o and(o:GetAttribute("Phase"));
  end;
    local function N() local o = L();
    return o and(o:FindFirstChild("Markers", true));
  end;
    local o = Lu({ name = "Crossing", mover = true, gap = 0.25, pri = - 1, urgent = true, ev = function() return true;
  end
  });
  local U = Xu["Frozen Crossing"];
  local x = B("fc", U:Text("Frozen Crossing Status", "Off"));
    P(U, "Auto Frozen Crossing", "fc", false, function(R) if not(R) then
    uu(o);
  end;
end, "Flies the course checkpoint to checkpoint, reward Sleet Colossus");
  local function R() local B = D[1];
  local Z, ju = B:GetAttribute("FCInEvent") == true;
    if Z then
    B = nil;
    B, ju = D[1],(tonumber(D[1]:GetAttribute("FCFinished")) or 0) == 0;
    else
    ju = Z;
  end;
  return ju;
end;
  o.on = function() local B = D[25];
    if not(B.fc) then
    x("Off");
    return false;
  end;
    if not(L()) then
    x("Waiting for Frozen Crossing");
    return false;
  end;
    if not(R()) then
    local L, L, R = D[1],(tonumber(D[1]:GetAttribute("FCFinished")) or 0) > 0;
      if L then
      B = nil;
      B, R = D[1], "Finished #" .. tostring(D[1]:GetAttribute("FCPlace") or "?");
      else
      R = L;
    end;
    x(R or "Frozen Crossing is on, waiting to be let in");
    return false;
  end;
  return K() == "Run";
end;
  o.want = function() return N() ~= nil;
end;
  local function L(K, N, R) local B = D[15];
  local Z = B();
    if not(Z) then
    return false;
  end;
  local ju, Du, zu = Z.Position, os.clock(), D[8];
  B = zu();
    if B then
    B.PlatformStand = true;
  end;
    while R() do
    zu, B, Z = math.min((os.clock() - Du) / N, 1), D[26], D[27];
    B(Z(ju:Lerp(K, zu), K + D[28](0, 0, - 1)));
      if zu >= 1 then
      break;
    end;
    local K = D[23];
    K();
  end;
  return R();
end;
  local function K(N, R, B, Z) local ju = os.clock();
    while Z() and os.clock() - ju < R and not B() do
    local R, Z = D[26], D[27];
    R(Z(N));
    R = D[23];
    R();
  end;
  return B();
end;
  o.run = function(N, R) local B, Z = N:FindFirstChild("Checkpoints"), N:FindFirstChild("Finish");
    if B then
      if not(Z) then
      return;
    end;
    else
    return;
  end;
  local ju, Du, Du = #B:GetChildren(), D[1],(tonumber(D[1]:GetAttribute("FCCheckpoint")) or 0) + 1;
    for zu = Du, ju, 1 do
    N = B:FindFirstChild(tostring(zu));
      if N then
        if not(N:IsA("BasePart")) then
        return;
      end;
      else
      return;
    end;
    x(("Checkpoint %d / %d"):format(zu, ju));
      if not(L(N.Position, 3, R)) then
      return;
    end;
      if not(K(N.Position, 2.5, function() local ju, ju = D[1], tonumber(D[1]:GetAttribute("FCCheckpoint")) or 0;
      return ju >= zu;
      end, R)) then
      x("Checkpoint " .. zu .. " not counted, retrying");
      return;
    end;
  end;
  x("Going to the finish");
    if not(L(Z.Position, 3, R)) then
    return;
  end;
    K(Z.Position, 4, function() local L, L = D[1], tonumber(D[1]:GetAttribute("FCFinished")) or 0;
    return L > 0;
  end, R);
  N = D[8];
  B = N();
    if B then
    B.PlatformStand = false;
  end;
  x("Finished #" .. tostring(D[1]:GetAttribute("FCPlace") or "?"));
  return true;
end;
  local function L(K, N) local x = os.clock() + K;
    while os.clock() < x do
      if not(N()) then
      return false;
    end;
    K = D[23];
    K();
  end;
  return true;
end;
  local K =(function(N) local x = X;
    for R in N:gmatch("[^.]+") do
    x = x and(x:FindFirstChild(R));
  end;
  local N, R = pcall(require, x);
  return N and R or nil;
end)("Data.AbandonedLaboratory");
local N = Lu({ name = "Lab", mover = true, gap = 1, pri = 2 });
U = Xu.Tundra;
  local function x()
end;
  local function R() local B = D[67];
  local Z = B();
  return type(Z) == "table" and type(Z.AbandonedLaboratory) == "table" and Z.AbandonedLaboratory or { };
end;
  local function B() local Z = D[54];
  return Z("Build", "AbandonedLaboratory");
end;
  local function Z() local ju = D[1];
  return ju:GetAttribute("InAbandonedLab") == true;
end;
  local function ju(...) local Du, zu = { ... },(B());
    for gu, gu in ipairs(Du) do
    zu = zu and(zu:FindFirstChild(gu));
  end;
  return zu and(zu:FindFirstChildWhichIsA("ProximityPrompt", true));
end;
  local function Du(zu) local gu = zu and zu.Parent;
  return gu and(gu:IsA("Attachment") and gu.WorldPosition or gu:IsA("BasePart") and gu.Position);
end;
  N.on = function() local zu = D[25];
    if not(zu.lab) then
    x("Off");
    return false;
  end;
    if K then
      if pcall(K.Live) then
        if not(K.Live()) then
        x("The lab is not open yet");
        return false;
      end;
      else
      x("The lab is not open yet");
      return false;
    end;
    else
    x("The lab is not open yet");
    return false;
  end;
    if R().Corebreaker then
    x("Done, Cryo Drill unlocked");
    return false;
  end;
  return H() > 0 or Z();
end;
  N.want = function() return B() ~= nil;
end;
  local function K(B, zu) local gu = D[9];
  local Su, Su = gu("RF/AbandonedLaboratory/Ask", B, zu);
  return Su == true;
end;
  local function B(zu, gu, Su, Tu) local fu = Du(zu);
    if not(fu) then
    return false;
  end;
  local zu, pu, Wu = D[26], D[27], D[28];
  zu(pu(fu + Wu(0, 1, 3)));
    if not(L(0.4, Tu)) then
    return false;
  end;
    for zu = 1, 3, 1 do
      if K(gu, Su) then
      return true;
    end;
      if not(L(0.8, Tu)) then
      return false;
    end;
  end;
  return false;
end;
local K = D[20];
  K.labGate = function(K) return K == N or not Z();
end;
  N.run = function(K, zu) if not(Z()) then
  local gu = ju("TeleportFrom");
  K = Du(gu);
    if not K then
    x("Lab entrance not found");
    return;
  end;
  x("Going to the lab entrance");
  local Du = D[15];
  local Su = Du();
    if Su then
    Du = D[16];
      if Du(Su.Position) then
      local Tu = D[17];
        if not(Tu(zu, "Abandoned Lab")) then
        return;
      end;
    end;
  end;
  Du = D[15];
  Su = Du();
    if Su then
      if(Su.Position - K).Magnitude > 300 then
      Du = D[28];
      mu(K + Du(0, 3, 0), zu);
    end;
  end;
  local Du, Su, Tu = D[26], D[27], D[28];
  Du(Su(K + Tu(0, 3, 0)));
  Du = os.clock() + 8;
    while zu() and not Z() and os.clock() < Du do
      if fireproximityprompt then
        pcall(function() gu.HoldDuration = 0;
        fireproximityprompt(gu);
      end);
    end;
    L(0.6, zu);
  end;
    if not(Z()) then
    x("Could not enter the lab, trying again");
    return;
  end;
  L(1.5, zu);
end;
  if not(R().CoreTaken) then
  x("Inspecting the robot");
    if not(B(ju("Quest", "Robot"), "Robot", nil, zu)) then
    x("Robot step failed");
    return;
  end;
end;
  if not(R().CodeCracked) then
  x("Entering the computer code");
  local K = workspace:GetAttribute("AbandonedLabCode");
    if type(K) ~= "string" then
    x("Code step failed");
    return;
    elseif not(B(ju("Quest", "Computer"), "Code", K, zu)) then
    x("Code step failed");
    return;
  end;
end;
  if not(R().RecordingWatched) then
  x("Watching the recording");
      pcall(function() require(X.Controllers.Game.AbandonedLaboratoryController.Tape).Play(require(X.Client.GUI).AbandonedLaboratoryUI(), function()
    end);
  end);
    if L(9, zu) then
      if not(B(ju("Quest", "Computer"), "Recording", nil, zu)) then
      x("Recording step failed");
      return;
    end;
    else
    x("Recording step failed");
    return;
  end;
end;
  if not(R().ShelfOpened) then
  x("Searching the bookshelf");
    if not(B(ju("Quest", "Bookshelf"), "Shelf", nil, zu)) then
    x("Bookshelf step failed");
    return;
  end;
  L(2.5, zu);
end;
x("Taking the Cryo Drill");
  if not(B(ju("Quest", "Compartment", "Pedestal"), "Drill", nil, zu)) then
  x("Drill step failed");
  return;
end;
  pcall(function() local L = require(X.Client.GUI).AbandonedLaboratoryUI():FindFirstChild("TapeRecording");
    if L then
    L.Visible = false;
  end;
end);
x("Done, Cryo Drill unlocked");
return true;
end;
local L, K = pcall(require, X.Shared.Util.TundraBoss);
local x;
  if L then
  x = K;
  else
  K = nil;
  x = K;
end;
local K = Lu({ name = "Tundra", mover = true, gap = 0.5, pri = 2.5 });
local R = Lu({ name = "TundraForge", mover = true, gap = 1, pri = 2.6 });
local B, Z, ju, Du = Lu({ name = "TundraThaw", mover = true, gap = 0.5, pri = 2.5 }), { "Special Frostbound (+1 Frost Heart)", "Big Frostbound (+2-3 Arctic)", "Small Frostbound (+1-2 Arctic)" }, { Frost = { "Arctic Mutation", "Whiteout Ryu", "Frost Base Skin", "Ice Blade" }, BlackIce = { "Frostbite Mutation", "Blackglass Wyvern", "Shadow Base Skin", "Obsidian Axe" }, Aurora = { "Aurora Mutation", "Borealis Hydra", "Tide Base Skin", "Dragon Axe" } }, { Frost = "Arctic", BlackIce = "Frostbite", Aurora = "Aurora" };
  local function zu(gu) local Su, Tu = pcall(require, X.Shared.Util.TundraKit);
    for fu, pu in next, Su and ju or { }, nil do
    local Su = table.find(pu, gu);
      if Su then
      local gu, pu = pcall(Tu.ForgeItems, fu);
      return gu and pu[({ "Mutation", "Egg", "BaseSkin", "Weapon" })[Su]], fu;
    end;
  end;
end;
  local function gu(Su) local Tu = zu(Su);
  return Tu and Tu.Icon;
end;
  local function Su(Tu) local fu, pu = zu(Tu);
  return fu and("%d %s Fragments"):format(tonumber(fu.Price) or 0, Du[pu]);
end;
local Du = { Arctic = "rbxassetid://131777461113935", Frostbite = "rbxassetid://132101056152404", Aurora = "rbxassetid://82177152167933" };
  local function zu(Tu) local fu = require(X.Shared.Flags.TundraBossFlags).SnowflakeExchangeCosts:Get()[({ Arctic = "Frost", Frostbite = "BlackIce", Aurora = "Aurora" })[Tu]];
  return fu and(("%d Snowflakes = 1 Fragment"):format(fu));
end;
  local function Tu(fu, pu, Wu, lu, ...) local Gu, Vu = b(lu, gu, Su);
  return Vu(F(fu, pu, Wu, Gu, { lu[1] }, nil, true, ...));
end;
local gu, Su, fu = { "Arctic", "Frostbite", "Aurora" }, { { "Frost Hearts", "rbxassetid://113164218087736", "#9EE7FF" }, { "Snowflakes", "rbxassetid://138991301048894", "#FFFFFF" }, { "Arctic", "rbxassetid://131777461113935", "#7FD8FF" }, { "Frostbite", "rbxassetid://132101056152404", "#6C8CFF" }, { "Aurora", "rbxassetid://82177152167933", "#C59BFF" }, { "Dragons", "rbxassetid://93513326664004", "#FFE066" } }, { };
I:ly(fu, 0, Su[2], Su[3], Su[4], Su[5]);
local pu, Wu = "Off", { texts = { }, shown = { } };
  U:Surface({ Name = "Tundra Counters", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 4.4, MaxLines = 4.4, AutoHeight = true, BackgroundTransparency = 0.35, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.6 }, Build = function(lu) Wu.st = lu:Text({ X = 0.7, Y = 0.2, Width = 1, Height = 1.5, Scale = 1.35, Wrap = false, Text = pu, Color = "#FFFFFF", TextStrokeTransparency = 0.6 });
  local Gu, Vu = { }, 24;
    for Ku, hu in ipairs(fu) do
    Gu[Ku] = lu:Image({ X = 0.7, Y = 1.95, Width = 2, Height = 2, Image = hu[2], BackgroundTransparency = 1 });
    Wu.texts[hu[1]] = lu:Text({ X = 2.9, Y = 2.15, Width = 2.5, Height = 1.6, Scale = 1.35, Wrap = false, Text = "0", Color = hu[3], TextStrokeTransparency = 0.6 });
  end;
  lu:SetContentLines(4.4);
    function Wu.lay() local Ku, hu = { }, 0;
      for wu, yu in ipairs(fu) do
      Ku[wu] = 2.3 + #(Wu.shown[yu[1]] or "0") * 0.75;
      hu += Ku[wu];
    end;
    local wu, yu = math.max(0.3,(Vu - 1.4 - hu) /(#fu - 1)), 0.7;
      for hu, iu in ipairs(fu) do
      Gu[hu].Set({ X = yu });
      local fu, Gu = Wu.texts, iu[1];
      local iu, ku = fu[Gu].Set, { X = yu + 2.25 };
      ku.Width = Ku[hu] - 2.25 + 0.4;
      iu(ku);
      yu += Ku[hu] + wu;
    end;
  end;
  local fu;
    lu:OnResize(function(lu, lu, Gu) if lu ~= fu then
    fu = lu;
    Vu = lu / math.max(Gu, 1);
    Wu.lay();
  end;
end);
end
});
  local function fu(lu) pu = lu;
    O("tb", function() if Wu.st then
    Wu.st.Set({ Text = lu });
  end;
end);
end;
Su = D[20];
  Su.tbF = P(U, "Auto Farm Frostbound", "tbFarm", false, function(pu) if not(pu) then
  uu(K);
end;
end);
L = D[20];
  L.tbT = P(U, "Auto Tundra Boss", "tb", false, function(pu) if not(pu) then
  uu(K);
end;
end);
  P(U, "Auto Join Tundra Boss", "tbJoin", false, function(pu) if not(pu) then
  uu(K);
end;
end, "Joins the fight when someone in your server summons the Tundra Boss");
L = D[20];
local pu = L.wpick(U, "tbW", "TundraWeaponsOff");
P(U, "Combine Spears", "tbMix", false);
r(U, "Tween Speed", "tbSpd", 100, 700, 400, nil, 10);
P(U, "Teleport", "tbTp", false);
F(U, "Frostbound To Hit", "tbMobs", Z, Z, nil, true).Icons = {[Z[1]] = "rbxassetid://113164218087736",[Z[2]] = "rbxassetid://131777461113935",[Z[3]] = "rbxassetid://131777461113935" };
Su = P(U, "Auto Forge", "tbForge", false);
Tu(U, "Arctic Forge", "tbFgA", ju.Frost, nil, Su);
Tu(U, "Frostbite Forge", "tbFgF", ju.BlackIce, nil, Su);
Tu(U, "Aurora Forge", "tbFgU", ju.Aurora, nil, Su);
  Su, Tu, L = P(U, "Auto Snowflake Exchange", "tbSnow", false), b(gu, function(b) return Du[b];
end, zu);
L(F(U, "Snowflakes To", "tbSnowM", Tu, { "Arctic" }, nil, true, nil, Su));
P(U, "Auto Claim Dragon Pass", "tbPass", false);
  P(U, "Auto Abandoned Lab", "lab", false, function(L) if not(L) then
  uu(N);
end;
end);
  P(U, "Auto Unlock Frozen Frontier", "tbThaw", false, function(L) if not(L) then
  uu(B);
end;
end);
  U:Button("Combine With Fishing & Treadmill", "Open", function() local L = D[20];
    if L.rotOpt then
    local L = D[20];
    M:Goto(L.rotOpt);
  end;
end);
  local function L() local U = D[67];
  local b = U();
  return type(b) == "table" and type(b.TundraBoss) == "table" and b.TundraBoss or { };
end;
local U = Lu({ name = "TundraInfo", gap = 1, info = true });
  U.on = function() return au("Event");
end;
  U.fn = function() local U = L();
  local b, Du, gu = type(U.Fragments) == "table" and U.Fragments or { }, type(U.Defeats) == "table" and U.Defeats or { }, { };
  gu["Frost Hearts"] = tostring(U.FrostHearts or 0);
  gu.Snowflakes = C(U.Snowflakes or 0);
  gu.Arctic = C(b.Frost or 0);
  gu.Frostbite = C(b.BlackIce or 0);
  gu.Aurora = C(b.Aurora or 0);
  gu.Dragons = tostring((Du.Frost or 0) +(Du.BlackIce or 0) +(Du.Aurora or 0));
    O("tbCnt", function() local U;
      for b, Du in next, Wu.texts, nil do
        if Wu.shown[b] ~= gu[b] then
        Wu.shown[b] = gu[b];
        Du.Set({ Text = gu[b] });
        U = true;
        else
      end;
    end;
      if U then
        if Wu.lay then
        Wu.lay();
      end;
    end;
  end);
end;
local U = z("CollectionService");
  local function b(Du) local gu = 0;
    for au = 0, 2, 1 do
    gu = if bit32.btest(Du.Podiums or 0, bit32.lshift(1, au)) then
    gu + 1
    else
    gu;
  end;
  return gu;
end;
  local function Du() local gu = D[15];
  local au, Tu = gu(), D[1];
  return Tu:GetAttribute("TundraInFrontier") == true or au ~= nil and x ~= nil and x.InFrontier(au.Position);
end;
local gu, au, Tu, Wu = { }, 0, 0, D[39];
Su = Wu:FindFirstChild("RE/TundraBoss/Fx");
  if Su then
    d(Su.OnClientEvent, function(Wu, lu) if Wu == "Shielded" then
    au = os.clock() + 4;
    return;
  end;
    if Wu == "Hurt" then
      if type(lu) == "table" then
      local Gu = D[1];
        if lu.By == Gu.UserId then
          if lu.Spear == false then
          Tu = os.clock();
          return;
        end;
      end;
    end;
  end;
    if type(lu) ~= "table" then
    return;
    elseif lu.Id == nil then
    return;
  end;
    if Wu == "Spear" then
      if typeof(lu.At) == "Vector3" then
      local Gu, Vu = lu.Id, { at = lu.At };
      Vu.exp, gu[Gu] = tonumber(lu.ExpiresAt) or V() + 25, Vu;
      elseif Wu == "Picked" then
      gu[lu.Id] = nil;
    end;
    elseif Wu == "Picked" then
    gu[lu.Id] = nil;
  end;
end);
end;
local Wu, lu = pcall(require, X.Shared.Util.TundraDragonAttacks);
local Gu, Vu, Ku = { }, { }, 4;
  local function hu(wu) return tonumber(wu) or 0;
end;
  local function wu(yu) local iu, ku = typeof(yu) == "Vector3";
    if iu then
    local Cu = D[28];
    ku = Cu(yu.X, 0, yu.Z);
    else
    ku = iu;
  end;
  iu = nil;
    if ku then
    iu = ku;
    else
    local Cu = typeof(yu) == "CFrame";
      if Cu then
      local vu = D[28];
      iu = vu(yu.Position.X, 0, yu.Position.Z);
      else
      iu = Cu;
    end;
  end;
  ku = nil;
    if iu then
    ku = iu;
    else
    local iu = typeof(yu) == "Vector2";
      if iu then
      local Cu = D[28];
      ku = Cu(yu.X, 0, yu.Y);
      else
      ku = iu;
    end;
  end;
  return ku or nil;
end;
  local function yu(iu) local ku = typeof(iu) == "CFrame" and iu.LookVector or typeof(iu) == "Vector3" and iu or nil;
    if not(ku) then
    return nil;
  end;
  iu = D[28];
  ku = iu(ku.X, 0, ku.Z);
  return ku.Magnitude > 0.001 and ku.Unit or nil;
end;
  local function iu(ku, Cu, vu) local Nu = D[28];
  local qu = Nu(vu.X - ku.X, 0, vu.Z - ku.Z);
  ku, Nu = qu:Dot(Cu), D[28];
  vu = I[118](Nu(0, 1, 0));
  Nu = I[118](Cu:Cross(I:Vy(vu)));
  return ku, qu:Dot(I:Vy(Nu));
end;
  if Su then
    d(Su.OnClientEvent, function(ku, Cu) if type(Cu) ~= "table" then
    return;
  end;
    if(ku == "Icicle" or ku == "AttackStep") and typeof(Cu.At) == "Vector3" then
    Vu[#Vu + 1] = { at = wu(Cu.At), r = hu(Cu.Radius) > 0 and hu(Cu.Radius) or 14, t = hu(Cu.ImpactAt) > 0 and hu(Cu.ImpactAt) + 0.2 or V() + 2 };
    elseif ku == "Attack" and Cu.Seq ~= nil then
    Gu[Cu.Seq] = { n = Cu.Name, q = type(Cu.Params) == "table" and Cu.Params or { }, b = hu(Cu.StartsAt), e = hu(Cu.EndsAt) > 0 and hu(Cu.EndsAt) or hu(Cu.StartsAt) + 10 };
    elseif ku == "AttackEnd" then
      if Cu.Seq ~= nil then
      local ku = Gu[Cu.Seq];
        if ku then
        ku.e = math.min(ku.e, V() + 0.3);
      end;
    end;
  end;
end);
end;
  local ku = { GlacierGates = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), hu(Cu.Depth) > 0 and hu(Cu.Depth) or 18;
    if qu then
      if not(tu) then
      return false;
    end;
    else
    return false;
  end;
    for cu, nu in ipairs(type(Cu.Waves) == "table" and Cu.Waves or { }) do
    cu = hu(nu.EruptAt);
      if Nu > cu - 0.6 and Nu < cu +(hu(Cu.Stand) > 0 and hu(Cu.Stand) or 1.1) + 0.45 then
      local Cu, Nu = iu(qu, tu, vu);
        for vu, vu in ipairs(type(nu.Rows) == "table" and nu.Rows or { }) do
        local qu, tu, cu = hu(vu[1] or vu.Along), hu(vu[2] or vu.From), hu(vu[3] or vu.To);
          if math.abs(Cu - qu) <= Yu / 2 + Ku then
            if Nu >= math.min(tu, cu) - Ku then
              if Nu <= math.max(tu, cu) + Ku then
              return true;
            end;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, Whiteout = function(Cu, vu, Nu) local qu, tu = type(Cu.Rocks) == "table" and Cu.Rocks or { }, hu(Cu.RockRadius) > 0 and hu(Cu.RockRadius) or 15;
    if Nu > hu(Cu.DropAt) - 0.2 and Nu < hu(Cu.LandAt) + 0.3 then
      for Yu, cu in ipairs(qu) do
      Yu = wu(cu);
        if Yu then
          if(vu - Yu).Magnitude <= tu + Ku then
          return true;
        end;
      end;
    end;
  end;
    if Nu >= hu(Cu.RedAt) - 0.3 and Nu <= hu(Cu.ClearAt) + 0.2 then
    tu = wu(Cu.Mouth);
      for Nu, Yu in ipairs(qu) do
      Nu = wu(Yu);
        if tu then
          if Nu then
            if Wu then
              if lu.InShadow(tu, Nu,(hu(Cu.RockHalf) > 0 and hu(Cu.RockHalf) or 13) - Ku, hu(Cu.RockDepth) > 0 and hu(Cu.RockDepth) or 11, vu) then
              return false;
            end;
          end;
        end;
      end;
    end;
    return true;
  end;
  return false;
  end, AvalancheDive = function(Cu, vu, Nu) local qu, tu = wu(Cu.Center), hu(Cu.LandAt);
    if not(qu) then
    return false;
  end;
  local Yu =(vu - qu).Magnitude;
    if Nu > tu - 0.8 then
      if Nu < tu + 0.3 then
        if Yu <= hu(Cu.Radius) + Ku then
        return true;
      end;
    end;
  end;
  return Nu >= tu and Nu <= hu(Cu.SpinAt) + hu(Cu.SpinSeconds) + 0.2 and Yu <=(hu(Cu.CrackTo) > 0 and hu(Cu.CrackTo) or 135) + Ku;
  end, SilentHead = function(Cu, vu, Nu) local qu, tu = wu(Cu.Origin), yu(Cu.Forward);
    if qu then
      if not(tu) then
      return false;
    end;
    else
    return false;
  end;
  local Yu, cu, nu = math.clamp(math.floor(hu(Cu.Lanes) > 0 and hu(Cu.Lanes) or 5), 1, 9), hu(Cu.Width) > 0 and hu(Cu.Width) or 36, hu(Cu.Length) > 0 and hu(Cu.Length) or 300;
    for su, Eu in ipairs(type(Cu.Volleys) == "table" and Cu.Volleys or { }) do
    su = hu(Eu.FireAt);
      if Nu > su - 0.5 then
        if Nu < su +(hu(Cu.Fire) > 0 and hu(Cu.Fire) or 0.9) + 0.2 then
        local Cu, Nu = iu(qu, tu, vu);
          if Cu >= - Ku then
            if Cu <= nu + Ku then
              if math.abs(Nu) <= Yu * cu / 2 + Ku then
                if math.abs(Nu -(hu(Eu.Silent) -(Yu + 1) / 2) * cu) >= cu / 2 - Ku then
                return true;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, AuroraCrossfire = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), hu(Cu.FireAt);
    if qu then
      if tu then
        if Nu < Yu - 0.3 then
        return false;
        elseif Nu > Yu +(hu(Cu.Sweep) > 0 and hu(Cu.Sweep) or 2.8) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  Yu = iu(qu, tu, vu);
  return Yu > -((hu(Cu.Width) > 0 and hu(Cu.Width) or 18) / 2 + Ku) and Yu <(hu(Cu.Length) > 0 and hu(Cu.Length) or 320) + Ku;
  end, NorthernLights = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), type(Cu.Ribbons) == "table" and Cu.Ribbons or { };
  local yu = hu(Yu.ActiveAt);
    if qu then
      if tu then
        if Nu < yu - 0.3 then
        return false;
        elseif Nu > yu +(hu(Cu.Active) > 0 and hu(Cu.Active) or 4.2) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  yu, Nu = iu(qu, tu, vu);
  vu = hu(Yu.Spacing) *(math.max(hu(Yu.Ribbons), 1) - 1) / 2 + hu(Yu.Amp) +(hu(Cu.Width) > 0 and hu(Cu.Width) or 16) / 2 + Ku;
  return yu >= - Ku and yu <=(hu(Cu.Length) > 0 and hu(Cu.Length) or 300) + Ku and math.abs(Nu) <= vu;
  end, FrostPulse = function(yu, iu, Cu) local vu = wu(yu.Center);
    if not(vu) then
    return false;
  end;
  local Nu, qu, tu, Yu =(iu - vu).Magnitude, hu(yu.Start) > 0 and hu(yu.Start) or 18, hu(yu.Width) > 0 and hu(yu.Width) or 5, hu(yu.Reach) > 0 and hu(yu.Reach) or 260;
    for iu, cu in ipairs(type(yu.Rings) == "table" and yu.Rings or { }) do
    iu = Cu - hu(cu.StartAt);
      if iu > - 0.5 then
      vu = qu + math.max(iu, 0) *(hu(cu.Speed) > 0 and hu(cu.Speed) or 45);
        if vu <= Yu then
          if math.abs(Nu - vu) <= tu / 2 + Ku + 4 then
          return true;
        end;
      end;
    end;
  end;
  return false;
  end, ShardRain = function(yu, iu, Cu) local vu = hu(yu.Radius) > 0 and hu(yu.Radius) or 10;
    for Nu, qu in ipairs(type(yu.Waves) == "table" and yu.Waves or { }) do
    Nu = hu(qu.ImpactAt);
      if Cu > Nu - 1.4 and Cu < Nu + 0.2 then
        for yu, Cu in ipairs(type(qu.Cells) == "table" and qu.Cells or { }) do
        yu = wu(Cu);
          if yu then
            if(iu - yu).Magnitude <= vu + Ku then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, IcePrison = function(yu, iu, Cu) if Cu < hu(yu.SlamAt) - 0.3 then
  return false;
  elseif Cu > hu(yu.DetonateAt) + 0.3 then
  return false;
end;
  for vu, vu in ipairs(type(yu.Prisons) == "table" and yu.Prisons or { }) do
  Cu = wu(vu.Center);
    if Cu then
      if(iu - Cu).Magnitude <= hu(vu.Radius) + Ku then
      return true;
    end;
  end;
end;
return false;
  end, BlackIceBreath = function(yu, iu, Cu) local vu, Nu = wu(yu.Center), hu(yu.SpinAt);
    if vu then
      if Wu then
        if Cu < Nu - 0.3 then
        return false;
        elseif Cu > Nu + hu(yu.Seconds) * math.max(hu(yu.Turns), 1) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  local Wu = iu - vu;
  iu, vu = Wu.Magnitude, math.atan2(Wu.Z, Wu.X);
    if iu <(hu(yu.MouthGap) > 0 and hu(yu.MouthGap) or 30) - Ku then
    return false;
  end;
  Wu = { 0, 0.5 };
    for wu, wu in ipairs(Wu) do
    local Wu, qu = pcall(lu.BreathAngle, hu(yu.Base), hu(yu.Direction) ~= 0 and hu(yu.Direction) or 1, Nu, hu(yu.Seconds), math.max(hu(yu.Turns), 1), Cu + wu);
      if Wu then
        if type(qu) == "number" then
          if math.cos(vu - qu) > 0 then
            if iu * math.abs(math.sin(vu - qu)) <=(hu(yu.Width) > 0 and hu(yu.Width) or 9) / 2 + Ku then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
end
};
  local function Wu(lu) local hu = V();
    for wu = #Vu, 1, - 1 do
    local yu = Vu[wu];
      if hu > yu.t then
      table.remove(Vu, wu);
      elseif(lu - yu.at).Magnitude <= yu.r + Ku then
      return true;
    end;
  end;
    for Vu, Ku in next, Gu, nil do
      if hu > Ku.e + 1 then
      Gu[Vu] = nil;
      elseif hu >= Ku.b - 0.5 then
        if ku[Ku.n] then
        local Gu, Vu = pcall(ku[Ku.n], Ku.q, lu, hu);
          if Gu then
            if Vu then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
end;
  local function lu(...) l("RE/TundraBoss/Act", ...);
end;
local l = { };
local Gu = - 9;
  local function Vu() if os.clock() - Gu > 2 then
  Gu = os.clock();
  local Ku = D[9];
  local hu, hu = Ku("RF/TundraBoss/AskState");
  l = type(hu) == "table" and hu or { };
end;
local Ku = l;
return Ku;
end;
Su, zu = setmetatable, { __mode = "k" };
local l = Su({ }, zu);
  local function Ku(hu) local wu = tonumber(hu:GetAttribute("Health")) or 0;
  l[hu] = math.max(l[hu] or 0, wu);
    if l[hu] > 4 then
    return 3;
  end;
  wu = x and x.MobHitbox and x.MobHitbox.Big;
  return wu and(hu.Size - wu).Magnitude < 1 and 2 or 1;
end;
zu, Su = setmetatable, { __mode = "k" };
local l = zu({ }, Su);
  local function zu(Su) local hu = D[15];
  local wu, yu, iu, ku = hu(), Su == "TundraFrostboundSwing", { }, 4;
    if yu then
    hu = D[25];
      for Cu, vu in ipairs(hu.tbMobs or Z) do
      Cu =({ Special = 3, Big = 2, Small = 1 })[tostring(vu):match("^%a+")];
        if Cu then
        iu[Cu] = true;
        ku = math.min(ku, Cu);
        else
      end;
    end;
    else
  end;
  local Z, Cu;
    for vu, Nu in ipairs(U:GetTagged("BatAutoSwing")) do
      if Nu.Name == Su then
        if Nu:IsA("BasePart") then
          if Nu.Parent then
            if(tonumber(Nu:GetAttribute("Health")) or 1) > 0 then
              if(l[Nu] or 0) < os.clock() then
              vu, hu = wu and(Nu.Position - wu.Position).Magnitude or 0, yu and Ku(Nu) or 0;
              vu = if yu then
              vu -(iu[hu] and 3000000 or hu < ku and 1000000 or 0) - hu * 100000
              else
              vu;
                if Z then
                  if vu < Z then
                  Z, Cu = vu, Nu;
                  else
                end;
                else
                Z, Cu = vu, Nu;
              end;
              else
            end;
            else
          end;
          else
        end;
        else
      end;
      else
    end;
  end;
  return Cu;
end;
  local function U() local Z = workspace:FindFirstChild("TundraBossClient");
  local Su = Z and(Z:FindFirstChild("GemMeteor"));
  Z = Su and(Su:FindFirstChild("Swing", true));
  return Z and Z:IsA("BasePart") and Z:HasTag("BatAutoSwing") and Z or nil;
end;
  local function Z(Su) local Ku, hu, wu = ipairs, { }, D[1];
  I:ly(hu, 0, wu.Character, E());
    for wu, wu in Ku(hu) do
      for Ku, Ku in ipairs(wu and wu:GetChildren() or { }) do
        if Ku:IsA("Tool") then
          if Ku:GetAttribute("TundraItem") == Su then
          return Ku;
        end;
      end;
    end;
  end;
end;
  local function Su(Ku) local hu, wu = Z(Ku), D[8];
  Ku = wu();
    if hu then
      if Ku then
      wu = D[1];
        if hu.Parent ~= wu.Character then
        pcall(Ku.UnequipTools, Ku);
        pcall(Ku.EquipTool, Ku, hu);
      end;
    end;
  end;
  return hu;
end;
  local function Ku(hu, wu) local yu = os.clock() + hu;
    while os.clock() < yu do
      if not(wu()) then
      return false;
    end;
    hu = D[23];
    hu();
  end;
  return true;
end;
  local function hu(wu, yu) local iu = D[15];
  local ku = iu();
    if ku then
    iu = D[16];
      if iu(ku.Position) then
      local Cu = D[17];
        if not(Cu(yu, "Tundra Boss")) then
        return false;
      end;
    end;
  end;
  iu = D[15];
  ku = iu();
    if ku then
      if(ku.Position - wu).Magnitude > 300 then
      mu(wu, yu);
    end;
  end;
  local mu, iu = D[26], D[27];
  mu(iu(wu));
  return yu();
end;
local mu;
  local function wu(yu, iu) local ku = D[15];
  local Cu = ku();
    if Cu then
      if yu then
        if(yu - iu).Magnitude < 20 then
        mu = nil;
        return false;
        elseif(Cu.Position - yu).Magnitude > 2 then
        mu = nil;
        return false;
      end;
      else
      mu = nil;
      return false;
    end;
    else
    mu = nil;
    return false;
  end;
  mu = mu or os.clock();
    if os.clock() - mu < 8 then
    return false;
  end;
  mu = nil;
  fu("Stuck in place, respawning");
  yu = D[8];
  Cu = yu();
    if Cu then
    Cu.Health = 0;
  end;
  return true;
end;
  local function mu(yu, iu, ku) local Cu = D[15];
  local vu = Cu();
  local Nu, qu = vu and vu.Position, D[25];
    if qu.tbTp then
      if not(ku) then
      local tu, Yu, cu = D[26], D[27], D[28];
      tu(Yu(yu, yu + cu(0, 0, - 1)));
      cu = D[23];
      cu();
      Cu = D[23];
      Cu();
      Yu = wu(Nu, yu);
      return if Yu then
      not Yu
      else
      iu();
    end;
  end;
  ku, qu = D[25], os.clock() +(vu and(vu.Position - yu).Magnitude or 0) / math.min(D[25].tbSpd or 400, 700) + 3;
    while iu() and vu and(vu.Position - yu).Magnitude > 3 and os.clock() < qu do
    local ku, qu, tu, Yu, Yu, Yu = yu - vu.Position, D[26], D[27], D[25], D[23], D[28];
    qu(tu(vu.Position + ku.Unit * math.min(ku.Magnitude, math.min(D[25].tbSpd or 400, 700) * math.min(D[23](), 0.1)), yu + D[28](0, 0, - 1)));
    tu = D[15];
    vu =(tu());
  end;
  Cu = wu(Nu, yu);
  return if Cu then
  not Cu
  else
  iu();
end;
  local function wu(yu, iu, ku, Cu) local vu = os.clock();
    while iu() and yu.Parent and(tonumber(yu:GetAttribute("Health")) or 1) > 0 and os.clock() - vu <(Cu or 20) and not(ku and ku()) do
    local iu, iu, ku, Cu = D[28], yu.Position + D[28](0, yu.Size.Y / 2 + 3, 0), D[26], D[27];
    ku(Cu(iu, iu + yu.CFrame.LookVector));
    pu();
    ku = D[23];
    ku();
  end;
end;
  local function yu() local iu = workspace:GetAttribute("TundraFightPhase");
  return iu ~= nil and iu ~= "Defeated" and iu ~= "Escaped";
end;
  local function iu() local ku = D[25];
  local Cu, vu = ku.tb;
    if Cu then
    vu = Cu;
    else
    ku = D[25];
    vu = ku.tbJoin;
  end;
  return vu;
end;
  local function ku() local Cu = D[25];
  local vu, Nu = Cu.tbJoin;
    if vu then
    Cu = D[25];
    local qu, tu = Cu.tb;
      if qu then
      tu = qu;
      else
      local Cu = D[25];
      tu = Cu.tbFarm;
    end;
    Nu = not tu;
    else
    Nu = vu;
  end;
  return Nu;
end;
  task.delay(6, function() local Cu = D[1];
  local vu = "ChilliLibrary/SAE_tbFarm3_" .. Cu.UserId .. ".txt";
    if isfile then
      if isfile(vu) then
      return;
    end;
  end;
  Cu = D[25];
    if Cu.tb then
    local Cu = D[25];
      if not(Cu.tbFarm) then
      local Cu = D[20];
        if Cu.tbF then
          pcall(function() local Cu = D[20];
          Cu.tbF:Set(true);
        end);
      end;
    end;
  end;
  pcall(writefile, vu, "1");
end);
  local function Cu(vu) if not(R.busy) then
  fu(vu);
end;
end;
  K.on = function() local vu = D[25];
    if not(vu.tb) then
    local Nu = D[25];
      if not(Nu.tbJoin) then
      local Nu = D[25];
        if not(Nu.tbFarm) then
        local Nu = D[25];
          if not(Nu.tbThaw) then
          Cu("Off");
        end;
        return false;
      end;
    end;
  end;
    if ku() then
      if not(L().Thawed) then
      Cu("Auto Join Tundra Boss needs the Frontier thawed (Auto Tundra Boss does it)");
      return false;
    end;
      if not(yu()) then
      Cu("Waiting for someone to summon the Tundra Boss");
      return false;
    end;
    return true;
  end;
    if x then
      if not(tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") then
      Cu("Tundra is not open");
      return false;
    end;
    else
    Cu("Tundra is not open");
    return false;
  end;
    if Du() then
    return true;
  end;
  vu = L();
    if not(vu.Thawed) then
      if(vu.GemsHeld or 0) <= 0 then
        if not(U()) then
        Cu(("Waiting for a Fire Gem meteor | %d/3 podiums"):format(b(vu)));
        return false;
      end;
    end;
  end;
    if vu.Thawed then
      if workspace:GetAttribute("TundraFrontierOpen") ~= true then
      Cu("The Frozen Frontier is closed");
      return false;
    end;
  end;
  return H() > 0;
end;
  local function Cu() local vu = D[20];
  local Nu, qu = vu.rotTurn;
    if Nu then
    vu = D[20];
    qu = vu.rotTurn();
    else
    qu = Nu;
  end;
  return qu;
end;
  local function vu() if yu() then
    if iu() then
    local Nu = D[20];
    return Nu.rank.TundraFight or 2.5;
  end;
end;
local Nu = D[20];
local qu = Nu.rank.Tundra or 15;
  if Cu() == "tundra" then
  Nu = nil;
  Nu, qu = D[20], math.min(qu,(D[20].rank.Treadmill or 9) - 0.5);
  else
end;
return qu;
end;
local Nu = D[20];
  Nu.tundraAvail = function() local Nu = D[25];
  local qu, tu = Nu.tb;
    if qu then
    tu = qu;
    else
    Nu = D[25];
    tu = Nu.tbFarm;
  end;
  return tu and x ~= nil and tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true" and L().Thawed == true and workspace:GetAttribute("TundraFrontierOpen") == true;
end;
local Nu, qu = 0;
  K.ready = function() if os.clock() < Nu then
    if not(yu()) then
    return false;
  end;
end;
local tu = Cu();
  if tu then
    if tu ~= "tundra" then
      if not(yu()) then
      local tu = D[25];
        if table.find(tu.rotSet or { }, "Tundra Frost Hearts") then
        return false;
      end;
    end;
  end;
end;
return K.want() ~= nil and vu();
end;
  K.want = function() local tu = L();
    if ku() then
    return "frontier";
  end;
    if Du() then
    return "frontier";
    elseif tu.Thawed then
    return "frontier";
  end;
  local Yu = tu.GemsHeld;
    if Yu then
      if Yu > 0 then
      return "place";
    end;
  end;
    if U() then
    return "meteor";
  end;
end;
    local function tu(Yu) for cu = 1, 3, 1 do
    local nu = L();
      if nu.Thawed then
      break;
      else
      local su = nu.GemsHeld;
        if su then
          if su <= 0 then
          break;
        end;
        else
        break;
      end;
    end;
      if not(bit32.btest(nu.Podiums or 0, bit32.lshift(1, cu - 1))) then
      fu("Placing a Fire Gem on podium " .. cu);
      local su, su = D[28], x.Podiums[cu] + D[28](0, 3, 6);
        if hu(su, Yu) then
          if not(Ku(0.4, Yu)) then
          return;
        end;
        else
        return;
      end;
      Su("FireGem");
      local su, Eu = nu.GemsHeld or 0, os.clock() + 6;
        while Yu() and(L().GemsHeld or 0) >= su and os.clock() < Eu do
        local nu, su = D[26], D[27];
        nu(su(x.Podiums[cu] + D[28](0, 3, 6), x.Podiums[cu]));
        lu("Place", cu);
          if not(Ku(1, Yu)) then
          return;
        end;
      end;
    end;
  end;
  fu(L().Thawed and "Thawed, the Frozen Frontier is open for you" or("Podiums %d/3"):format(b(L())));
end;
    local function Yu(cu) local function nu() local su = D[1];
    return su:GetAttribute("TundraInFrontier") == true;
  end;
  local su = os.clock() + 15;
    while cu() and(nu()) and os.clock() < su do
    local Eu = D[15];
    local ou = Eu();
    Eu = ou ~= nil and x.InIceCave(ou.Position);
    ou = Eu and x.CaveExitCenter or x.ReturnCenter;
    fu(Eu and "Leaving the Ice Cave" or "Leaving the Frozen Frontier");
    lu("Travel", Eu and "CaveOut" or "Out");
    Eu = os.clock() + 0.3;
      while cu() and(nu()) and os.clock() < Eu do
      local Eu, Qu = D[26], D[27];
      Eu(Qu(ou));
      Qu = D[23];
      Qu();
    end;
  end;
  su = os.clock() + 4;
    while cu() and(Du()) and os.clock() < su do
    nu = D[23];
    nu();
  end;
    if not(Du()) then
    Ku(0.5, cu);
  end;
  return not Du();
end;
local cu = D[20];
  cu.tundraGate = function(cu, nu) if cu == K then
  return true;
  elseif cu == R then
  return true;
  elseif not(Du()) then
  return true;
end;
return Yu(nu);
end;
  local function Yu() return x.Perch.Y + 35;
end;
  local function cu() local nu = workspace:GetAttribute("TundraFightPhase");
  return nu ~= nil and nu ~= "Defeated" and nu ~= "Escaped";
end;
local nu, su = 0, false;
local Eu, ou, Qu = - 1, 0;
local Uu, Au = 0, false;
  local function Hu() local xu = D[1];
  local Ru, Mu = xu.Character, Z("FrostSpear");
  xu = nil;
    if Mu then
    xu = Mu;
    else
    local Ou = D[1];
    local Bu = Ou.Character;
      if Bu then
      Ou = D[1];
      xu = Ou.Character:FindFirstChild("Frost Spear");
      else
      xu = Bu;
    end;
  end;
  Mu = xu or E() and E():FindFirstChild("Frost Spear");
    if Ru then
      if Mu then
        if Mu.Parent ~= Ru then
        Mu.Parent = Ru;
      end;
    end;
  end;
end;
  local function E(xu) Hu();
  lu("Throw", xu);
end;
  local xu, Ru = pcall(function() return require(X.Shared.Flags.TundraBossFlags);
end);
    local function Mu() local Ou, Bu = pcall(function() return Ru.SpearThrowCooldownSeconds:Get();
  end);
  return xu and Ou and tonumber(Bu) or 0.45;
end;
local xu, Ru = pcall(require, X.Shared.Util.TundraKit);
local Ou, Bu = { "Mutation", "Egg", "BaseSkin", "Weapon" }, { Frost = "tbFgA", BlackIce = "tbFgF", Aurora = "tbFgU" };
    local function _u(Zu, Pu) for Fu, Fu in ipairs(Zu or { }) do
      if Fu == Pu then
      return true;
      elseif tostring(Fu):gsub(" %(%d+%)$", "") == Pu then
      return true;
    end;
  end;
end;
  local function Zu(Pu) local Fu, bu, ru = { }, ipairs, ju[Pu];
    for ju, Im in bu(ru) do
    local bu = D[25];
      if _u(bu[Bu[Pu]], Im) then
      Fu[#Fu + 1] = Ou[ju];
    end;
  end;
  return Fu;
end;
local ju, Ou, Bu = 0, 0, 0;
  local function _u(Pu, Fu) local bu = D[67];
  local ru = bu();
    if ru then
      if not(Fu) then
      return false;
    end;
    else
    return false;
  end;
    if Pu == "Weapon" then
    bu = type(ru.Items) == "table" and ru.Items[Fu.Reward];
    return type(bu) == "table" and(tonumber(bu.Amount) or 0) > 0;
  end;
    if Pu == "BaseSkin" then
    return type(ru.OwnedBaseSkins) == "table" and ru.OwnedBaseSkins[Fu.Reward] == true;
  end;
  return false;
end;
  local function Pu() local Fu = D[25];
    if Fu.tbForge then
      if xu then
        if os.clock() < ju then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local xu, bu = L().Fragments or { }, { "Aurora", "BlackIce", "Frost" };
    for ru, Im in ipairs(bu) do
    ru, Fu = pcall(Ru.ForgeItems, Im);
      for Ru, bu in ipairs(ru and Zu(Im) or { }) do
      Ru = Fu[bu];
        if Ru then
          if(tonumber(xu[Im]) or 0) >=(tonumber(Ru.Price) or 1 / 0) then
            if not(_u(bu, Ru)) then
            return bu, Im, Ru;
          end;
        end;
      end;
    end;
  end;
end;
local xu, Ru = { Arctic = "Frost", Frostbite = "BlackIce", Aurora = "Aurora" }, { Frost = "Arctic", BlackIce = "Frostbite", Aurora = "Aurora" };
    local function _u() local Zu, Fu = pcall(function() return require(X.Shared.Flags.TundraBossFlags).SnowflakeExchangeCosts:Get();
  end);
  local bu, ru, Im, Lm, um, um, jm = { }, tonumber(L().Snowflakes) or 0, { }, ipairs, D[25], type(D[25].tbSnowM) == "table";
    if um then
    local Dm = D[25];
    jm = Dm.tbSnowM;
    else
    jm = um;
  end;
    for Dm, Dm in Lm(jm or { }) do
      if xu[Dm] then
      bu[#bu + 1] = xu[Dm];
    end;
  end;
  um = false;
    for xu, Lm in ipairs(bu) do
    xu = Zu and type(Fu) == "table" and tonumber(Fu[Lm]);
      if xu then
        if xu > 0 then
          if math.floor(ru / #bu / xu) > 0 then
          Im[Lm] = math.floor(ru / #bu / xu);
          um = true;
          else
        end;
        else
      end;
      else
    end;
  end;
  return um and Im or nil;
end;
  local function xu() local Zu = D[25];
  local Fu = Zu.tbSnow and os.clock() >= Ou and(tonumber(L().Snowflakes) or 0) >= 500 and _u() ~= nil;
  return Fu;
end;
  local function Zu(Fu) if Du() then
  return true;
end;
fu("Going through the Frozen Frontier arch");
local bu, bu = D[28], x.ArchPrompt + D[28](0, 2, 0);
  if not(hu(bu, Fu)) then
  return;
end;
local ru, Im = os.clock() + 20, 0;
  while Fu() and not Du() and os.clock() < ru do
  local ru = D[15];
  local Lm = ru();
  ru = nil;
    if Lm then
    local um = D[28];
    ru = um(Lm.Position.X - bu.X, 0, Lm.Position.Z - bu.Z).Magnitude;
    else
    ru = Lm;
  end;
    if ru and ru > 300 then
      if not(hu(bu, Fu)) then
      return;
    end;
    elseif ru then
      if ru > 3 then
      local ru = D[33];
      Lm.AssemblyLinearVelocity = ru;
      local ru, um = D[26], D[27];
      ru(um(bu));
    end;
  end;
    if os.clock() >= Im then
    Im = os.clock() + 0.1;
    lu("Travel", "In");
    else
  end;
  Lm = D[23];
  Lm();
end;
  if not(Du()) then
  fu("The arch did not take us, trying again");
  return false;
end;
return Ku(0.5, Fu) ~= false and Du();
end;
  local function Fu() if Pu() then
  return "forge";
end;
  if xu() then
  return "snow";
end;
end;
  local function xu(bu, ru, Im, ...) local Lm, um, jm, Dm = table.pack(...), 0, 0;
  local mm, zm = os.clock() + 30, 0;
    while true do
    local gm = bu() and zm < Im and not Dm;
      if not(gm and os.clock() < mm) then
      break;
    end;
      while true do
      gm = zm < Im and zm - um < 150 and not Dm;
        if not gm then
        break;
      end;
      zm += 1;
        task.spawn(function() local Xm = D[9];
        local Jm, Jm = Xm(ru, table.unpack(Lm, 1, Lm.n));
          if type(Jm) == "table" and Jm.Ok then
          jm += 1;
          else
          Dm = type(Jm) == "table" and Jm.Reason or "no answer";
        end;
        um += 1;
      end);
    end;
    gm = D[23];
    gm();
  end;
  bu = os.clock() + 5;
    while true do
    mm = um < zm;
      if not(mm and os.clock() < bu) then
      break;
    end;
    Im = D[23];
    Im();
  end;
  bu, mm = jm, Dm;
  return bu, mm;
end;
  local function bu(ru, Im) if ru == "forge" then
  local ru, Lm, um = Pu();
  local Pu =(ru == "Weapon" or ru == "BaseSkin") and 1 or math.clamp(math.floor((tonumber((L().Fragments or { })[Lm]) or 0) /(tonumber(um.Price) or 1 / 0)), 1, 40);
  fu(("Forging %d %s"):format(Pu, tostring(um.Name)));
  local jm, jm = D[28], x.ForgeSpot + D[28](0, 3, 0);
    if mu(jm, Im) then
      if not(Ku(0.2, Im)) then
      return false;
    end;
    else
    return false;
  end;
  jm, um = xu(Im, "RF/TundraBoss/Forge", Pu, ru, Lm);
    if jm == 0 then
    ju = os.clock() + 60;
    fu("Forge: " .. tostring(um));
    Ku(1, Im);
  end;
  else
  local ju, ju = D[28], x.MammothSpot.Position + D[28](0, 3, 0);
    if mu(ju, Im) then
      if not(Ku(0.2, Im)) then
      return false;
    end;
    else
    return false;
  end;
  ju = _u() or { };
    while next(ju) and(Im()) do
      for _u, Pu in next, ju, nil do
      K.beat, R.beat = os.clock(), os.clock();
      local ru = math.min(Pu, 1000);
      fu(("Trading snowflakes for %d %s Fragments"):format(ru, Ru[_u]));
      local Ru, Lm = xu(Im, "RF/TundraBoss/Exchange", ru, _u);
        if Ru == 0 then
        Ou = os.clock() + 120;
        fu("Snowflake exchange: " .. tostring(Lm));
        return true;
      end;
        if Lm then
        return true;
      end;
      ju[_u] = Pu > ru and Pu - ru or nil;
    end;
  end;
end;
return true;
end;
  R.on = function() local ju = D[25];
  local xu, Ru = ju.tbForge;
    if xu then
    Ru = xu;
    else
    ju = D[25];
    Ru = ju.tbSnow;
  end;
  return Ru;
end;
  R.ready = function() local ju, xu = x ~= nil and(Du() or L().Thawed == true and workspace:GetAttribute("TundraFrontierOpen") == true and tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") and Fu() ~= nil;
    if ju then
    local Ru = D[20];
    xu = Ru.rank.TundraForge or 16;
    else
    xu = ju;
  end;
  return xu;
end;
  R.want = function() return Fu() and true or nil;
end;
  R.run = function(ju, ju) if not(Zu(ju)) then
  return;
end;
  for xu = 1, 20, 1 do
  xu = ju() and Fu();
    if xu then
      if not(bu(xu, ju)) then
      break;
    end;
    else
    break;
  end;
end;
return true;
end;
  local function ju() local xu = os.clock() >= Bu and not L().CaveOpen and Z("Drill") ~= nil;
  return xu;
end;
local Z, xu = pcall(require, X.Data.Battlepasses);
local Ru = Lu({ name = "DragonPass", gap = 20, info = true });
  Ru.on = function() local Ou = D[25];
  return Ou.tbPass and Z;
end;
  Ru.fn = function() local Z = D[67];
  local Ru = Z();
  local Ou, _u, Pu = Ru and type(Ru.Battlepasses) == "table" and Ru.Battlepasses.TundraDragons, pcall(xu.Get, "TundraDragons");
    if type(Ou) ~= "table" then
    return;
    elseif _u then
    else
    return;
  end;
  Z, _u, Ru = D[1], pcall(xu.PlayerOwnsPaid, Pu, D[1]);
  local Z, _u = pcall(xu.Claimable, Pu, Ou, Ru == true);
  Ru, Ou = ipairs, Z and _u or { };
    for Z, xu in Ru(Ou) do
    Z = D[9];
    Z("RF/Battlepass/AskClaim", Pu.Id, xu.Level, xu.Track);
  end;
end;
  K.maxRun = function() return cu() and 600 or 180;
end;
B.maxRun = 120;
R.maxRun = 120;
N.maxRun = 180;
o.maxRun = 180;
  K.run = function(N, o) if N == "meteor" then
  local R = U();
    if not(R) then
    return;
  end;
  fu("Smashing the Fire Gem meteor");
  local Z, Z = D[28], R.Position + D[28](0, 6, 7);
    if not(hu(Z, o)) then
    return;
  end;
  wu(R, o, nil, 30);
  Ku(0.5, o);
  return tu(o) or true;
end;
  if N == "place" then
  tu(o);
  return true;
end;
  if not(Zu(o)) then
  return;
end;
qu = nil;
  while o() and(Du()) do
  K.beat = os.clock();
  K.rank = vu();
  K.erank = K.rank;
  N = D[20];
    if N.better(K) then
    fu("A higher task is waiting");
    break;
  end;
  local N = Cu();
    if N then
      if N ~= "tundra" then
        if not(yu()) then
        local R = D[25];
          if table.find(R.rotSet or { }, "Tundra Frost Hearts") then
          fu("Priority Rotation: next task");
          break;
        end;
      end;
    end;
  end;
    if ku() then
      if not(yu()) then
      fu("Tundra Boss fight over");
      break;
    end;
  end;
  local R, Z = L(), Vu();
    if cu() then
    Gu = math.min(Gu, os.clock() - 1.5);
  end;
  N = D[15];
  local Du = N();
    if cu() and iu() and Du and not x.InArena(Du.Position) then
    fu("Back to the Tundra Boss");
    mu(x.GroundEntry() + D[28](0, 3, 0), o);
    Ku(0.5, o);
    elseif cu() and iu() then
    N = zu("TundraDragonSwing");
    fu("Fighting the Tundra Boss | " .. tostring(workspace:GetAttribute("TundraFightVariant") or ""));
    local Vu, hu = type(Z.Fight) == "table" and Z.Fight or { };
      if tostring(Vu.Phase or "") == "Icefall" then
        for yu, yu in ipairs(type(Vu.WeakPoints) == "table" and Vu.WeakPoints or { }) do
          if type(yu) == "table" and not yu.Broken then
          hu = { Shard = yu.Id };
          break;
        end;
      end;
      else
    end;
    local yu = false;
    local ku;
      for Cu, vu in ipairs(type(Vu.Towers) == "table" and Vu.Towers or { }) do
        if type(vu) == "table" then
          if vu.Alive then
          Cu = true;
            if hu then
            else
              if(tonumber(vu.RisingAt) or 0) + 2.6 <= V() then
              local tu, xu = vu.Id, typeof(vu.Top) == "Vector3" and vu.Top or typeof(vu.At) == "Vector3" and vu.At;
              hu, ku = tu, xu or nil;
              else
            end;
          end;
          yu = Cu;
          else
        end;
        else
      end;
    end;
    local Cu, Cu = D[1], tonumber(D[1]:GetAttribute("TundraSpears")) or 0;
      if Cu > 0 then
      Hu();
    end;
    local vu = workspace:FindFirstChild("TundraBossClient");
    local tu, Hu;
    local xu = false;
      local function Ru(Ou) local _u, Zu = Du and(Ou - Du.Position).Magnitude, D[28];
        if Wu(Zu(Ou.X, 0, Ou.Z)) then
        xu = true;
        elseif _u then
          if Hu then
            if _u < Hu then
            tu, Hu = Ou, _u;
          end;
          else
          tu, Hu = Ou, _u;
        end;
      end;
    end;
    local Wu = next;
      for Hu, Ou in Wu, gu, nil do
        if V() > Ou.exp then
        gu[Hu] = nil;
        else
        Ru(Ou.at + D[28](0, 4.5, 0));
      end;
    end;
      if not(next(gu)) then
        for gu, gu in ipairs(vu and vu:GetChildren() or { }) do
          if gu.Name == "Spear" then
            if gu:IsA("Model") then
              if gu:GetScale() < 1.1 then
                if not(gu:FindFirstChildWhichIsA("Trail", true)) then
                Ru(gu:GetPivot().Position);
              end;
            end;
          end;
        end;
      end;
    end;
      if Cu >= 6 then
      su = Cu > 0;
      elseif not tu then
      su = Cu > 0;
      elseif Cu == 0 then
      su = false;
    end;
      if Cu ~= Eu then
      Ru = nil;
      Ru, Eu = os.clock(), Cu;
      ou = Ru;
    end;
    vu = su and Cu > 0 and os.clock() - ou;
      if vu then
        if vu > 4 then
        Ru, Wu = nil;
        hu, ku = Ru, Wu;
        else
      end;
      else
    end;
    vu = N ~= nil and(N.Position.Y - x.Perch.Y >= 40 or(tonumber(N:GetAttribute("Health")) or 1) <= 0);
    Wu = N ~= nil and not vu and(tonumber(Vu.Shield) or 0) <= 0 and not yu and os.clock() > au and os.clock() > Uu;
      if Wu then
      Qu = Qu or os.clock();
        if os.clock() - Qu > 3 then
          if Tu < Qu then
          Uu, Qu, Wu = os.clock() + 8, nil, false;
          else
        end;
        else
      end;
      else
      Qu = nil;
    end;
    Vu, vu = nil;
      if Wu then
      Ru = D[25];
        if Ru.tbMix then
          if Cu > 0 then
            if os.clock() > nu then
            nu = os.clock() + Mu();
            E(hu or "Dragon");
          end;
        end;
      end;
      local gu = D[25];
        if gu.tbMix then
          if Cu >= 6 then
          Au = false;
          elseif not tu then
          Au = false;
          elseif Cu == 0 then
          Au = true;
        end;
        else
        Au = false;
      end;
        if Au then
        gu = D[28];
        Vu, Qu = tu - gu(0, 1.5, 0), nil;
        vu = true;
        else
        local gu;
        gu, Vu = D[28], N.Position + D[28](0, N.Size.Y / 2 + 3, 0);
      end;
      else
        if su then
          if os.clock() > nu then
          nu = os.clock() + Mu();
          E(hu or "Dragon");
        end;
        local E, gu, au = Du and Du.Position or N and N.Position, ku or N and N.Position, ku and 120 or 200;
          if E then
            if gu then
            local Tu = D[28];
              if Tu(E.X - gu.X, 0, E.Z - gu.Z).Magnitude > au then
              local Tu = D[28];
              local hu = Tu(E.X - gu.X, 0, E.Z - gu.Z);
              local yu, ku = hu.Magnitude > 0.1 and hu.Unit;
                if yu then
                ku = yu;
                else
                Tu = D[28];
                ku =(Tu(1, 0, 0));
              end;
              E = gu + ku *(au - 20);
              else
            end;
            else
          end;
          else
        end;
          if E then
          au = D[28];
          Vu = au(E.X, Yu(), E.Z);
          else
        end;
        else
          if tu then
          local E = D[28];
          Vu, vu = tu - E(0, 1.5, 0), true;
          else
            if xu and Du then
            local E = D[28];
            Vu = E(Du.Position.X, Yu(), Du.Position.Z);
            else
              if N then
              local E;
              E, Vu = D[28], N.Position + D[28](0, N.Size.Y / 2 + 3, 0);
              else
            end;
          end;
        end;
      end;
    end;
      if N then
      pu();
    end;
      if Vu then
        if Du then
        Wu = nil;
          if N then
          Ru = D[28];
          Wu = Ru(N.Position.X, Vu.Y, N.Position.Z);
          else
          Wu = N;
        end;
        Cu = nil;
          if Wu then
          Cu = Wu;
          else
          local N = D[28];
          Cu = Vu + N(0, 0, - 1);
        end;
          if(Cu - Vu).Magnitude < 0.1 then
          local N = D[28];
          Cu = Vu + N(0, 0, - 1);
          else
        end;
        local N =(Vu - Du.Position).Magnitude;
        local E = vu and N <= 400 or(if vu then
        not vu
        else
        N <= 60);
          if E then
          local N, E = D[26], D[27];
          N(E(Vu, Cu));
          else
          mu(Vu, o);
        end;
      end;
    end;
    Cu = D[23];
    Cu();
    else
    local N = D[25];
      if N.tb and type(Z.Altar) == "table" and Z.Altar.Phase == "Open" and(R.FrostHearts or 0) > 0 and(R.FrostHearts or 0) >= 6 -(tonumber(Z.Altar.Count) or 0) then
      fu("Summoning the Tundra Boss (6 Frost Hearts)");
      local N = type(Z.Altar.Sockets) == "table" and Z.Altar.Sockets or { };
        for E = 1, 6, 1 do
          if not(N[E]) then
            if not(N[tostring(E)]) then
            local N = L().FrostHearts;
              if N then
                if N > 0 then
                local N, N, Z = D[28], x.AltarSockets[E] + D[28](0, 3, 0), D[15];
                local Du = Z();
                  if Du then
                    if(Du.Position - N).Magnitude < 150 then
                    local Du, gu, au = D[26], D[27], D[28];
                    Du(gu(N, N + au(0, 0, - 1)));
                    Z = D[23];
                    Z();
                    elseif not(mu(N, o, true)) then
                    return;
                  end;
                  elseif not(mu(N, o, true)) then
                  return;
                end;
                Su("FrostHeart");
                Ku(0.3, o);
                lu("Socket", E);
                Ku(0.6, o);
              end;
            end;
          end;
        end;
      end;
      Gu = - 9;
      Ku(2, o);
      elseif Fu() then
      bu(Fu(), o);
      elseif ju() then
      fu("Drilling open the Ice Cave");
      local N, E = x.CaveDoor.Position + x.CaveDoor.LookVector * 20, D[28];
        if not(mu(E(N.X, x.CaveDoor.Position.Y, N.Z), o)) then
        return;
      end;
      Su("Drill");
      Ku(0.5, o);
      lu("Drill");
      N = os.clock() + 6;
        while o() and not L().CaveOpen and os.clock() < N do
        E = D[23];
        E();
      end;
        if not(L().CaveOpen) then
        Bu = os.clock() + 120;
        fu("The Ice Cave did not open");
      end;
      else
      local N = zu("TundraFrostboundSwing");
      fu(("Farming the Frontier | %d hearts, %d Frost"):format(R.FrostHearts or 0, type(R.Fragments) == "table" and R.Fragments.Frost or 0));
        if N then
        qu = nil;
        else
        qu = qu or os.clock();
          if os.clock() - qu > 8 then
          local E;
          E, qu = os.clock() + 30, nil;
          Nu = E;
          fu("No Frostbound to hit, next task");
          break;
        end;
      end;
        if N then
        local E = D[15];
        local R = E();
          if R then
            if(N.Position - R.Position).Magnitude > 20 then
            mu(N.Position + D[28](0, N.Size.Y / 2 + 3, 0), o);
          end;
        end;
        R = tonumber(N:GetAttribute("Health"));
          wu(N, o, function() return cu() and iu();
        end, 6);
          if o() then
            if R then
              if N.Parent then
                if not(cu() and iu()) then
                  if(tonumber(N:GetAttribute("Health")) or 0) >= R then
                  l[N] = os.clock() + 60;
                end;
              end;
            end;
          end;
        end;
      end;
      N = D[23];
      N();
    end;
  end;
end;
return true;
end;
  B.on = function() local l = D[25];
    if l.tbThaw then
    local N = D[25];
      if N.tb then
      return false;
      else
      local N = D[25];
        if N.tbFarm then
        return false;
      end;
    end;
    else
    return false;
  end;
    if x then
      if not(tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") then
      fu("Tundra is not open");
      return false;
    end;
    else
    fu("Tundra is not open");
    return false;
  end;
  l = L();
    if l.Thawed then
    fu("Thawed, the Frozen Frontier is open for you");
    return false;
  end;
    if(l.GemsHeld or 0) <= 0 then
      if not(U()) then
      fu(("Waiting for a Fire Gem meteor | %d/3 podiums"):format(b(l)));
      return false;
    end;
  end;
  return H() > 0;
end;
  B.want = function() local l = L();
    if l.Thawed then
    return;
  end;
  local L = l.GemsHeld;
    if L then
      if L > 0 then
      return "place";
    end;
  end;
    if U() then
    return "meteor";
  end;
end;
  B.run = function(L, l) return K.run(L, l);
end;
end)
