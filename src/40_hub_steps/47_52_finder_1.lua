-- hub step 47  52_finder#1  (e107_91.lua line 24920, 124364 chars)
S("52_finder#1", function() local L = { };
  L[24] = { };
  I:ly(L[24], 0, game);
  L[24].n = 1;
  L[1] = L[24][1];
    L[2] = function(j) return L[1]:GetService(j);
  end;
  L[25] = { };
  I:yy(L[25], 0, I[118](L[2]("ReplicatedStorage")));
  L[3] = L[25][1];
  L[26] = { };
  I:yy(L[26], 0, I[118](L[2]("RunService")));
  L[4] = L[26][1];
  L[27] = { };
  I:yy(L[27], 0, I[118](L[2]("TeleportService")));
  L[5] = L[27][1];
  L[28] = { };
  I:yy(L[28], 0, I[118](L[2]("HttpService")));
  L[6] = L[28][1];
  L[29] = { };
  I:yy(L[29], 0, I[118](L[2]("UserInputService")));
  L[7] = L[29][1];
  L[30] = { };
  I:yy(L[30], 0, I[118](L[2]("TweenService")));
  L[8] = L[30][1];
  L[31] = { };
  I:ly(L[31], 0, L[2]("Players").LocalPlayer);
  L[31].n = 1;
  L[9] = L[31][1];
  L[32] = { };
  I:ly(L[32], 0, Instance.new, Enum);
  L[32].n = 2;
  L[10], L[11] = L[32][1], L[32][2];
  L[33] = { };
  I:ly(L[33], 0, Color3.fromRGB);
  L[33].n = 1;
  L[12] = L[33][1];
  L[34] = { };
  I:ly(L[34], 0, Vector2.new);
  L[34].n = 1;
  L[13] = L[34][1];
  L[35] = { };
  I:ly(L[35], 0, UDim2.new);
  L[35].n = 1;
  L[14] = L[35][1];
  L[36] = { };
  I:ly(L[36], 0, UDim.new);
  L[36].n = 1;
  L[15] = L[36][1];
  L[37] = { };
  I:ly(L[37], 0, UDim2.fromScale);
  L[37].n = 1;
  L[16] = L[37][1];
  L[38] = { };
  I:ly(L[38], 0, UDim2.fromOffset);
  L[38].n = 1;
  L[17] = L[38][1];
  L[39] = { };
  I:ly(L[39], 0, ColorSequence.new);
  L[39].n = 1;
  L[18] = L[39][1];
  L[40] = { };
  I:ly(L[40], 0, os.clock);
  L[40].n = 1;
  L[19] = L[40][1];
  L[41] = { };
  I:ly(L[41], 0, math.floor);
  L[41].n = 1;
  L[20] = L[41][1];
  L[42] = { };
  I:ly(L[42], 0, math.max);
  L[42].n = 1;
  L[21] = L[42][1];
  L[43] = { };
  I:ly(L[43], 0, math.clamp);
  L[43].n = 1;
  L[22] = L[43][1];
  L[44] = { };
  I:yy(L[44], 0, I[118](Color3.new(1, 1, 1)));
  L[23] = L[44][1];
  local j = Color3.new(0, 0, 0);
  local l = L[13](0.5, 0.5);
  local K = L[13](0.5, 0);
  local h = L[13](1, 0.5);
  local w = L[13](0, 0.5);
  local i = L[11].HorizontalAlignment.Center;
  local C = L[11].VerticalAlignment.Center;
  local N = L[11].SortOrder.LayoutOrder;
  local q = L[11].TextXAlignment.Center;
  local Y, E, o, Q, U, H, x = L[11].TextXAlignment.Left, "UIAspectRatioConstraint", "UIGradient", "UIStroke", tostring, tonumber, { a = "AnchorPoint", p = "Position", s = "Size", z = "ZIndex", v = "Visible", bt = "BackgroundTransparency", bc = "BackgroundColor3", o = "LayoutOrder", t = "Text", rt = "RichText", xa = "TextXAlignment", ts = "TextScaled", tc = "TextColor3", ff = "FontFace", bs = "BorderSizePixel", tt = "TextTruncate", r = "Rotation" };
      local function R(B, _, Z) for P, F in next, _, nil do
      B[x[P] or P] = F;
    end;
      if Z then
      B.Parent = Z;
    end;
    return B;
  end;
    local function x(B, _, Z) return R(L[10](B), _, Z);
  end;
    local function B(_, Z) return x("Frame", _, Z);
  end;
    local function _(Z, P) Z.bt = 1;
    return B(Z, P);
  end;
    local function Z(P, F, b, r, ju, Du) local mu = { };
    Du = Du or { };
    mu[1] =(L[16](F, b));
    mu[2] =(L[16](r, ju));
    Du.a = P;
    Du.p = mu[1];
    Du.s = mu[2];
    return Du;
  end;
    local function P(F, b, r) local ju = { };
    ju[1] = L[10]("UICorner", F);
    ju[2] =(L[15](b, r or 0));
    ju[1].CornerRadius = ju[2];
  end;
    local function F(b, r, ju, Du) local mu = x(Q, { Thickness = r, Transparency = ju, Color = Du }, b);
    mu:SetAttribute("own", true);
    return mu;
  end;
    local function b(r, ju) local Du = x;
    local mu = { };
    mu.FillDirection = L[11].FillDirection.Horizontal;
    mu.HorizontalAlignment = i;
    mu.VerticalAlignment = C;
    mu.SortOrder = N;
    mu.Padding = L[15](ju, 0);
    Du("UIListLayout", mu, r);
  end;
    local function r(ju, Du, mu) x("UIGridLayout", { CellSize = ju, CellPadding = Du, HorizontalAlignment = i, VerticalAlignment = C, SortOrder = N }, mu);
  end;
    local function C(ju, Du) return ju and(ju:FindFirstChild(Du));
  end;
    local function ju(Du, mu) return Du:FindFirstChildOfClass(mu);
  end;
    local function Du(mu) if mu then
    mu:Destroy();
  end;
end;
  local function mu(zu, gu) return L[14](zu, L[15](gu, 0));
end;
  local function zu(gu, Ju, Su) if gu[Ju] ~= Su then
  gu[Ju] = Su;
end;
end;
local gu = getgenv and getgenv() or _G;
  if gu.ChilliFinderPanelCleanup then
  pcall(gu.ChilliFinderPanelCleanup);
end;
local Ju = gu.ChilliFinderEmbedded;
gu.ChilliFinderEmbedded = nil;
  if not Ju then
  gu.ChilliFinderHidden = nil;
end;
local Su, au, Tu, fu = true, { }, setmetatable, { __mode = "k" };
au.own = Tu({ }, fu);
  local function pu(Wu, lu) au.own[lu] = true;
  au[#au + 1] = Wu:Connect(lu);
end;
  local function Wu() return workspace:GetServerTimeNow();
end;
local lu, Gu, Vu, Ku, hu = "https://chillihub.pro/roblox-mcp/", "KfGWXYNjIls2MxhBVIF1BsWAG4qw", "ChilliFinder_session.json", "ChilliFinder_settings.json", "https://chillihub.pro";
local wu = request or http_request or syn and syn.request or http and http.request;
local yu = bit32.bxor;
local iu = bit32.band;
local ku = bit32.lshift;
local Cu, vu = bit32.rshift, 0;
  local function Nu(qu, tu) if qu then
    if tu % 2048 == 0 then
      if os.clock() - vu > 0.003 then
      task.wait();
      vu = os.clock();
    end;
  end;
end;
end;
    local function qu(tu, Yu, cu) for nu = 1, #tu, 1 do
    Yu = yu(Yu, tu:byte(nu));
    Yu =(Yu % 256 * 16777216 + Yu * 403) % 4294967296;
    Nu(cu, nu);
  end;
  return Yu;
end;
  local function tu(Yu) Yu = yu(Yu, ku(Yu, 13));
  Yu = yu(Yu, Cu(Yu, 17));
  return yu(Yu, ku(Yu, 5));
end;
  local function ku(Yu, cu, nu) local su, Eu = qu(Yu .. cu, 3735928559, nu), I[118](qu(cu .. Yu, 3405691582, nu));
  return("%08x%08x"):format(su, I:Vy(Eu));
end;
local Yu = { };
  for cu = 0, 9, 1 do
  Yu[48 + cu] = cu;
end;
  for cu = 0, 5, 1 do
  Yu[97 + cu], Yu[65 + cu] = 10 + cu, 10 + cu;
end;
  local function cu(nu, su) local Eu =("%08x%08x"):format(math.random(0, 2147483646), math.random(0, 2147483646));
  local ou, Qu, Uu = qu(su .. Eu, 2166136261), qu(Eu .. su, 2654435769), table.create(#nu);
    for Au = 1, #nu, 1 do
    ou, Qu = tu(ou), tu(Qu);
    Uu[Au] =("%02x"):format(yu(nu:byte(Au), iu(yu(Cu(ou, 8), Cu(Qu, 16)), 255)));
  end;
  nu = table.concat(Uu);
  return "c3." .. Eu .. "." .. nu .. "." .. ku(nu, su);
end;
  local function nu(su, Eu, ou) local Qu = { };
  local Uu, Au, Hu = tostring(su):match("^c3%.(%x+)%.(%x+)%.(%x+)$");
  vu = os.clock();
    if Uu then
      if #Au % 2 == 1 then
      return;
      elseif ku(Au, Eu, ou) ~= Hu then
      return;
    end;
    else
    return;
  end;
  local ku, vu, xu = qu(Eu .. Uu, 2166136261), qu(Uu .. Eu, 2654435769), #Au // 2;
  su = buffer.create(xu);
    for Ru = 1, xu, 1 do
    ku, vu = tu(ku), tu(vu);
    Uu, Hu = Au:byte(Ru * 2 - 1, Ru * 2);
    buffer.writeu8(su, Ru - 1, yu(Yu[Uu] * 16 + Yu[Hu], iu(yu(Cu(ku, 8), Cu(vu, 16)), 255)));
    Nu(ou, Ru);
  end;
  Qu[1] = I[118](pcall(L[6].JSONDecode, L[6], buffer.tostring(su)));
  Au = Qu[1][1];
  Eu = Qu[1][2];
  return Au and type(Eu) == "table" and Eu or nil;
end;
    local function yu() local iu, ku = pcall(function() return gethwid and gethwid();
  end);
    if iu then
      if ku then
        if ku ~= "" then
        return tostring(ku);
      end;
    end;
  end;
    ku, iu = pcall(function() return L[2]("RbxAnalyticsService"):GetClientId();
  end);
  return ku and tostring(iu) or tostring(L[9].UserId);
end;
    local function iu() local ku, Cu = pcall(function() return L[2]("RbxAnalyticsService"):GetClientId();
  end);
    if ku then
      if Cu then
        if Cu ~= "" then
        return tostring(Cu);
      end;
    end;
  end;
  return yu();
end;
    local function ku(Cu) local vu, Nu = pcall(function() local tu = I[118](readfile(Cu));
    return L[6]:JSONDecode(I:Vy(tu));
  end);
  return vu and type(Nu) == "table" and Nu or nil;
end;
local Cu, vu, Nu = { { "Any", 0 }, { "Secret+", 8 }, { "Eternal+", 9 }, { "Divine", 10 } }, { 0, 8, 9, 10 }, { { "Qi", 1000000000000000000 }, { "Qa", 1000000000000000 }, { "T", 1000000000000 }, { "B", 1000000000 }, { "M", 1000000 }, { "K", 1000 } };
    local function tu(Yu) for su, su in ipairs(Nu) do
      if Yu >= su[2] then
      return("%.2f"):format(Yu / su[2]):gsub("%.?0+$", "") .. su[1];
    end;
  end;
  return U(Yu);
end;
  local function Yu(su) return tu(su) .. "/s";
end;
  local function tu(su) return su > 0 and su .. "s" or "Off";
end;
  local function su(Eu) Eu = U(Eu):gsub("[%s,$]", ""):lower():gsub("/s$", "");
    if Eu == "" then
    return 0;
    elseif Eu == "any" then
    return 0;
  end;
  local ou, Qu = Eu:match("^(%d*%.?%d+)(%a*)$");
  ou = H(ou);
    if not(ou) then
    return nil;
  end;
    if Qu == "" then
    return ou;
  end;
    for Eu, Eu in ipairs(Nu) do
      if Eu[1]:lower() == Qu then
      return ou * Eu[2];
    end;
  end;
end;
local Nu, Eu = ku(Ku) or { }, { gap = 5, hold = true, reload = true, list = 0, night = 10, age = 180, stl = true };
  for ou, Qu in next, Eu, nil do
    if Nu[ou] == nil then
    Nu[ou] = Qu;
  end;
end;
Nu.egl = nil;
L[45] =(L[21](5000000000, H(Nu.min) or 0));
Nu.min = L[45];
  if Nu.ageV ~= 2 then
    if H(Nu.age) == nil then
    Nu.age = 180;
    elseif H(Nu.age) == 30 then
    Nu.age = 180;
  end;
  Nu.ageV = 2;
end;
L[46] =(L[22](H(Nu.age) or 180, 0, 300));
Nu.age = L[46];
L[47] =(L[22](Nu.night == false and 0 or H(Nu.night) or 10, 0, 60));
Nu.night = L[47];
  if Nu.rar == nil then
  Nu.rar =({ 0, 6, 8, 9, 10 })[Nu.minR or 1] or 0;
end;
  if not(table.find(vu, Nu.rar)) then
  Nu.rar = 0;
end;
Nu.minV = nil;
Nu.minR = nil;
  if Nu.force == false then
  Nu.gap = 0;
end;
  if Nu.dur then
  fu = H(Nu.gap);
    if fu then
      if fu > 0 then
      Nu.gap = math.min(60, Nu.dur);
    end;
  end;
end;
L[48] =(L[22](L[20]((H(Nu.gap) or 0) + 0.5), 0, 60));
Nu.gap = L[48];
Nu.dur = nil;
local ou;
  local function Qu() local Uu = { };
  Uu[1] = L[19]() + 1;
  ou = Uu[1];
end;
  local function Uu() pcall(writefile, Ku, L[6]:JSONEncode(Nu));
end;
local Ku;
  local function Au(Hu) local xu, Ru = D[20];
    if xu then
    local Mu = D[20];
    Ru = Mu.tr;
    else
    Ru = xu;
  end;
  xu = nil;
    if Ru then
    local Mu = D[20];
    xu = Mu.tr(Hu);
    else
    xu = Ru;
  end;
  return xu or Hu;
end;
local Hu =("%x"):format((qu(L[1].JobId, 2166136261)));
  local function qu(xu) return xu.jobId == L[1].JobId or xu.lk ~= nil and xu.jh == Hu;
end;
local xu = { eggs = { }, seen = { }, top = { }, sample = { }, failed = { }, inbox = { }, tried = { }, fullAt = { }, last = 0, wsAt = 0 };
L[49] =(L[19]());
xu.arrived = L[49];
L[50] =(L[6]:GenerateGUID(false));
xu.me = L[50];
xu.msg = "";
xu.msgAt = 0;
xu.auto = false;
xu.dirty = true;
gu.ChilliFinderOwner = xu.me;
  local function Ru() local Mu, Ou = gu.ChilliFinderOwner, L[19]();
    if Mu then
      if Mu ~= xu.me then
        if Ou -(gu.ChilliFinderBeat or 0) <= 3 then
        return false;
      end;
    end;
  end;
  gu.ChilliFinderOwner = xu.me;
  gu.ChilliFinderBeat = Ou;
  return true;
end;
local Mu = "ChilliFinder_vault.dat";
local Ou = "cF9#vLt2" .. iu() .. "qZ7!mW4x";
local Bu = "cF9#vLt2" .. yu() .. "qZ7!mW4x";
  local function _u() local Zu, Pu = pcall(readfile, Mu);
  return Zu and(nu(Pu, Ou) or nu(Pu, Bu)) or { };
end;
  local function Bu(Zu) pcall(writefile, Mu, cu(L[6]:JSONEncode(Zu), Ou));
end;
local Mu = _u();
fu, Tu = ku(Vu), false;
  if fu then
    if fu.token then
      if Mu.s then
      else
      Mu.s = fu;
      Tu = true;
    end;
    else
  end;
  else
end;
  if Nu.user ~= nil then
    if Nu.user ~= "" then
      if Mu.u then
      else
      Mu.u = Nu.user;
      Tu = true;
    end;
    else
  end;
  Nu.user = nil;
  Uu();
  else
end;
  if fu then
  pcall(delfile, Vu);
end;
  if Tu then
  Bu(Mu);
end;
  local function ku() Mu = _u();
  local Ou = Mu.s;
  return type(Ou) == "table" and H(Ou.endTs) and Ou.endTs > Wu() * 1000 and Ou or nil;
end;
xu.sess = ku();
  local function Ou() local _u = Mu;
  _u.s = xu.sess;
  Bu(Mu);
end;
  local function _u() return xu.sess ~= nil and Wu() * 1000 < xu.sess.endTs;
end;
Tu = xu.sess and xu.sess.username or Mu.rt and(Mu.u or "?");
xu.who = Tu or nil;
  local function Zu() return _u() or xu.who ~= nil;
end;
  local function Pu(Fu) return L[21](0, Wu() -(Fu.at or 0) / 1000);
end;
  local function Fu(...) local bu, ru = { ... }, { };
    for Im = 1, #bu, 2 do
    ru[#ru + 1] = ColorSequenceKeypoint.new(bu[Im], bu[Im + 1]);
  end;
  return L[18](ru);
end;
local bu = { };
L[51] = { };
I:ly(L[51], 0, "Golden", L[12](255, 206, 70));
L[52] = L[51];
bu.Golden = L[52];
L[53] = { };
I:ly(L[53], 0, "Silver", L[12](215, 225, 240));
L[54] = L[53];
bu.Silver = L[54];
bu.Rainbow = { "Rainbow" };
L[55] = { };
I:ly(L[55], 0, "Scrambled", L[12](190, 130, 255));
L[56] = L[55];
bu.Scrambled = L[56];
L[57] = { };
I:ly(L[57], 0, "Enchanted", L[12](100, 225, 255));
L[58] = L[57];
bu.Enchanted = L[58];
L[59] = { };
I:ly(L[59], 0, "Bloom", L[12](255, 160, 210));
L[60] = L[59];
bu.Sakura = L[60];
L[61] = { };
I:ly(L[61], 0, "Abducted", L[12](181, 255, 165));
L[62] = L[61];
bu.Alien = L[62];
L[63] = { };
I:ly(L[63], 0, "Spectral", L[12](110, 240, 220));
L[64] = L[63];
bu.Spectral = L[64];
L[65] = { };
I:ly(L[65], 0, "Musical", L[12](255, 130, 210));
L[66] = L[65];
bu.Musical = L[66];
L[67] = { };
I:ly(L[67], 0, "Dark Matter", L[12](150, 110, 255));
L[68] = L[67];
bu.DarkMatter = L[68];
L[69] = { };
I:ly(L[69], 0, "Thunderous", L[12](88, 120, 255));
L[70] = L[69];
bu.Thunderous = L[70];
L[71] = { };
I:ly(L[71], 0, "Blacklisted", L[12](170, 25, 25));
L[72] = L[71];
bu.Blacklisted = L[72];
L[73] = { };
I:ly(L[73], 0, "Copper", L[12](184, 115, 51));
L[74] = L[73];
bu.Copper = L[74];
L[75] = { };
I:ly(L[75], 0, "Maple", L[12](255, 106, 0));
L[76] = L[75];
bu.Maple = L[76];
L[77] = { };
I:ly(L[77], 0, "Arctic", L[12](219, 238, 255));
L[78] = L[77];
bu.Arctic = L[78];
L[79] = { };
I:ly(L[79], 0, "Frostbite", L[12](60, 110, 230));
L[80] = L[79];
bu.Frostbite = L[80];
L[81] = { };
I:ly(L[81], 0, "Aurora", L[12](110, 235, 200));
L[82] = L[81];
bu.Aurora = L[82];
local ru = Fu(0, L[12](255, 80, 80), 0.25, L[12](255, 210, 60), 0.5, L[12](90, 230, 110), 0.75, L[12](70, 160, 255), 1, L[12](210, 90, 255));
  local function Im(Lm) local um, jm = L[20](Pu(Lm)), _u() and "" or " ago";
  return(um < 60 and um .. "s" or um < 3600 and um // 60 .. "m" or um // 3600 .. "h") .. jm;
end;
  local function Lm() local um = xu.ws;
  xu.ws = nil;
  xu.aj = nil;
  xu.ajKey = nil;
    if um then
      pcall(function() um:Close();
    end);
  end;
end;
  local function um() xu.dirty = true;
end;
  local function jm(Dm) local mm = { };
  mm[1] = xu;
  mm[2] = xu;
  mm[3] =(L[19]());
  mm[1].msg = Dm;
  mm[2].msgAt = mm[3];
  um();
end;
local Dm;
  xu.ajSend = function(mm) local zm = { };
  local gm = xu.ws;
    if gm then
    zm[1] =(L[20](Wu() * 1000));
    mm.ts = zm[1];
      task.defer(pcall, function() gm:Send(cu(L[6]:JSONEncode(mm), Gu));
    end);
  end;
end;
  local function mm(zm, gm) if Dm then
    if not(Dm.fly) then
    xu.ajSend({ a = "x", j = Dm.e.jobId, r = gm or "other" });
  end;
end;
Dm = nil;
  if zm then
  jm(zm);
end;
um();
end;
  local function zm() return H(workspace:GetAttribute("AreaEggCyclePeriodSeconds")) or 300;
end;
  local function gm() local Xm, Jm = zm(), Wu();
  return Nu.night > 0 and math.ceil(Jm / Xm) * Xm - Jm < Nu.night + 10;
end;
  local function Xm() if not(Dm) then
  return;
end;
Dm.tries += 1;
xu.tried[Dm.e.jobId] = os.clock();
local Jm, Sm = xu.ajSend, { a = "t" };
Sm.j = Dm.e.jobId;
Jm(Sm);
gu.ChilliFinderJoinAt = os.clock();
  pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAt", os.time());
end);
local Jm, am, Tm = Dm, Dm, os.clock() + 3;
Jm.fly = nil;
am.next = Tm;
  pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", xu.auto and Dm.e.jobId or false);
end);
  if Nu.reload then
    pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAutoLoad", true);
  end);
  Tm, Sm = queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport, tostring(gu.ChilliFinderUrl or "https://api.luarmor.net/files/v4/loaders/130307ddb90b87125e0a381843ee1563.lua");
    if Tm then
      if not(gu.ChilliHubSaeCleanup) then
        if not(gu.VenyxSAE) then
          if rawget(_G, "__ChilliFinderQueued") ~= true then
            if pcall(Tm,("local ok, on = pcall(function() return game:GetService(\"TeleportService\"):GetTeleportSetting(\"__ChilliFinderAutoLoad\") end)\10if ok and on == true then if not game:IsLoaded() then game.Loaded:Wait() end loadstring(game:HttpGet(%q))() end"):format(Sm)) then
            _G.__ChilliFinderQueued = true;
          end;
        end;
      end;
    end;
  end;
end;
  if gu.ChilliFinderBeforeTeleport then
  pcall(gu.ChilliFinderBeforeTeleport);
end;
Jm = Dm.e.placeId == 107778070777162 and L[1].PlaceId ~= 107778070777162 and os.time() or nil;
  if Jm or xu.pl.go then
  xu.pl.go = Jm;
  pcall(writefile, xu.PLF, L[6]:JSONEncode(xu.pl));
end;
local Jm = Dm;
  task.spawn(function() local Sm, am = pcall(L[5].TeleportToPlaceInstance, L[5], Jm.e.placeId, Jm.e.jobId, L[9]);
    if not(Sm) then
      if Dm == Jm then
      local Sm, Tm, em, fm = Dm, Dm, tostring(am):sub(1, 40), os.clock() + 0.1;
      Sm.why = em;
      Tm.next = fm;
        if Dm.a then
        xu.failed[Jm.e.jobId] = os.clock() +(Nu.gap > 0 and 0 or 120);
        mm();
        task.delay(0.1, xu.autoNext);
      end;
    end;
  end;
end);
end;
  xu.unlock = function(Jm, Sm) local am = Jm.lk and nu(Jm.lk, U(Sm), true);
    if type(am) == "table" then
      if type(am.j) == "string" then
      Jm.jobId = am.j;
      Jm.lk = nil;
      return true;
    end;
  end;
end;
  local function Jm(Sm) local am = U(Sm.id);
  xu.kk = xu.kk or { };
  xu.kk[am] = nil;
    if xu.ws then
    xu.ajSend({ a = "k", id = Sm.id });
    local Tm = L[19]() + 4;
      repeat
      task.wait(0.05);
    until xu.kk[am] or L[19]() > Tm;
    else
    local Tm = Ku(lu .. "joiner/key?s=" .. xu.sess.token .. "&id=" .. am, xu.sess.secret);
    xu.kk[am] = Tm and Tm.kk;
  end;
  Sm = xu.kk[am];
  return Sm and Sm.k;
end;
local Sm = 80978566387592;
  local function am(Tm, em) if Tm and Nu.bl then
    if Tm.placeId ~= Sm then
    return;
  end;
end;
  if Tm and Tm.lk then
    if xu.unl then
    return;
    elseif not(_u()) then
    return;
  end;
  xu.unl = true;
    if not em then
    jm("Opening server...");
  end;
    task.spawn(function() local fm = { };
    local dm = Jm(Tm);
    xu.unl = nil;
      if dm and xu.unlock(Tm, dm) then
      am(Tm, em);
      else
        if not(em) then
        jm("Could not open this server");
      end;
      fm[1] = xu.failed;
      fm[2] = Tm.jobId;
      fm[3] = L[19]() + 30;
      fm[1][fm[2]] = fm[3];
        if em then
        task.defer(xu.autoNext);
      end;
    end;
  end);
  return;
end;
  if not(_u()) then
  return jm(xu.who and "TRINITY is unlocked" or "Sign in with an active Finder booking first");
end;
  if not(Ru()) then
  return jm("Finder runs in another script");
end;
  if Tm and Tm.jobId then
    if Tm.placeId then
      if Tm.jobId == L[1].JobId then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
  if gm() then
  return jm("Night is close, join again after the reset");
end;
local Jm, fm, dm = { e = Tm, tries = 0, next = 0, why = "", a = em, force = not em and Nu.gap > 0 }, os.clock(), em and 8 or Nu.gap > 0 and Nu.gap;
Jm.stop = fm +(dm or 15);
Dm = Jm;
xu.dirty = true;
Xm();
end;
  pu(L[5].TeleportInitFailed, function(Jm, Tm, em) if Jm ~= L[9] then
  return;
  elseif not(Dm) then
  return;
end;
local fm, dm = L[19](), L[11].TeleportResult;
  if Tm == dm.IsTeleporting then
    if Dm.a then
    local pm, Wm, lm, Gm = Dm, Dm, Dm, fm + 0.25;
    pm.fly = nil;
    Wm.next = Gm;
    lm.tries = 0;
    return;
  end;
end;
Jm = Tm == dm.GameFull and "full" or(Tm == dm.GameEnded or Tm == dm.GameNotFound) and "dead" or "other";
  if Jm == "full" then
  xu.fullAt[Dm.e.jobId] = fm + 3;
end;
  if Tm == dm.Flooded then
    if Dm.a then
    xu.floodAt = fm + 2;
  end;
end;
local dm, pm, Wm, lm, Gm = Dm, Dm, Dm, U(em ~= "" and em or Tm):gsub("Enum%.TeleportResult%.", ""):sub(1, 40), Dm.a and xu.floodAt or 0;
dm.fly = nil;
pm.why = lm;
Wm.next = Gm;
  if Dm.force then
  pm, dm = xu.ajSend, { a = "x" };
  dm.j, dm.r = Dm.e.jobId, Jm;
  pm(dm);
  um();
  return;
end;
Tm = Dm.a;
xu.failed[Dm.e.jobId] = fm +((Jm == "dead" or Nu.gap == 0) and 120 or 0);
mm((if Tm then
not Tm
  else
  Au("Could not join") .. ": " .. Dm.why) or nil, Jm);
    if Tm then
    task.defer(xu.autoNext);
  end;
end);
  pu(L[9].OnTeleport, function(Au) local Jm = { };
  local Tm = Dm and(Au == L[11].TeleportState.Started or Au == L[11].TeleportState.InProgress);
    if Tm then
      if not(Dm.fly) then
      local Tm, em = xu.ajSend, { a = "f" };
      em.j = Dm.e.jobId;
      Tm(em);
    end;
    Au = Dm;
    Jm[1] =(L[19]());
    Au.fly = Jm[1];
  end;
end);
local Au;
  local function Jm() Au = nil;
    if type(Nu.only) == "table" and #Nu.only > 0 then
    Au = { };
    local Tm, em = ipairs, Nu.only;
      for fm, fm in Tm(em) do
      Au[fm] = true;
    end;
  end;
end;
Jm();
  local function Tm(em) local fm = zm();
  return Wu() >=(L[20]((em.at or 0) / 1000 / fm) + 1) * fm -(H(workspace:GetAttribute("AreaEggCycleDefaultNightSeconds")) or 10);
end;
  local function em(fm) local dm, pm =(fm.value or 0) >= Nu.min and(fm.rarity or 0) >= Nu.rar;
    if dm then
    local Wm = Au;
    local lm = not Wm;
      if Wm then
      local Wm = Au;
      pm = Wm[fm.name] == true;
      else
      pm = lm;
    end;
    else
    pm = dm;
  end;
  dm = nil;
    if pm then
    local Wm = Nu.bl;
    dm = if Wm then
    fm.placeId == Sm
    else
    not Wm;
    else
    dm = pm;
  end;
  return dm;
end;
  local function fm() local dm = zm();
  return(L[20](Wu() / dm) * dm - 5) * 1000;
end;
local dm = { };
  local function pm() local Wm = os.clock();
    if Wm >=(xu.ownAt or 0) then
      if not(xu.ownBusy) then
      xu.ownAt = Wm + 2;
      xu.ownBusy = true;
        task.spawn(function() local Wm = { };
          pcall(function() local lm = require(L[3].Data.Assets).Directory;
            for Gm, Vm in pairs(require(L[3].Client.EggState).ReadFieldEggs().Records) do
              if type(Vm) == "table" then
                if Vm.State ~= "Claimed" then
                Gm = lm[Vm.AssetCategory];
                Wm[tostring(Gm and Gm.DisplayName or Vm.AssetCategory) ..("|%.2f"):format(tonumber(Vm.AssetScale) or 0)] = true;
              end;
            end;
          end;
        end);
        dm = Wm;
        xu.ownBusy = false;
      end);
    end;
  end;
  local Wm, lm, Gm = { }, ipairs, xu.sample;
    for Vm, Km in lm(Gm) do
    Vm = dm;
      if not(Vm[tostring(Km.name) ..("|%.2f"):format(tonumber(Km.size) or 0)]) then
      Wm[#Wm + 1] = Km;
        if #Wm == 5 then
        break;
      end;
    end;
  end;
  return Wm;
end;
  local function dm() local Wm = fm();
    if not(_u()) then
    xu.top = pm();
    return;
  end;
  local pm, lm = { }, { };
    for Gm, Gm in ipairs(xu.eggs) do
      if(Gm.at or 0) >= Wm then
        if em(Gm) then
          if Gm.jobId then
            if Gm.jh ~= Hu then
              if Gm.jobId ~= L[1].JobId then
                if xu.auto then
                  if not(Gm.gone or Tm(Gm) or Nu.stl and xu.stolen[Gm.name] or xu.aj and xu.aj.g[U(Gm.id)] or Nu.age > 0 and Pu(Gm) > Nu.age) then
                    if Nu.age == 0 then
                      if not((Gm.at or 0) <=(xu.autoAt or 0)) then
                      pm[#pm + 1] = Gm;
                    end;
                    else
                    pm[#pm + 1] = Gm;
                  end;
                end;
                else
                pm[#pm + 1] = Gm;
              end;
            end;
          end;
          else
          lm[#lm + 1] = Gm;
        end;
      end;
    end;
  end;
    table.sort(pm, function(Hu, Gm) if Hu.value ~= Gm.value then
    return Hu.value > Gm.value;
  end;
  return(Hu.at or 0) >(Gm.at or 0);
end);
xu.pick = pm;
xu.pickSet = { };
  for Hu, Hu in ipairs(pm) do
  xu.pickSet[Hu] = true;
end;
  if Nu.list > 0 then
  local Hu = { };
    for Gm, Gm in ipairs(xu.eggs) do
      if(Gm.at or 0) >= Wm then
      Hu[#Hu + 1] = Gm;
    end;
  end;
    if Nu.list == 2 then
      table.sort(Hu, function(Gm, Vm) return(Gm.at or 0) >(Vm.at or 0);
    end);
    else
      table.sort(Hu, function(Gm, Vm) return(Gm.value or 0) >(Vm.value or 0);
    end);
  end;
  pm = Hu;
  else
  pm = table.clone(pm);
    for Hu, Hu in ipairs(lm) do
    pm[#pm + 1] = Hu;
  end;
    for Hu, Hu in ipairs(xu.eggs) do
      if qu(Hu) then
        if(Hu.at or 0) >= Wm then
          if em(Hu) then
          pm[#pm + 1] = Hu;
        end;
      end;
    end;
  end;
    table.sort(pm, function(Hu, Gm) if Hu.jobId == nil ~=(Gm.jobId == nil) then
    return Hu.jobId ~= nil;
  end;
  return(Hu.at or 0) >(Gm.at or 0);
end);
end;
  for Hu = #pm, 31, - 1 do
  pm[Hu] = nil;
end;
lm, Wm = false, false;
  for Hu, Hu in ipairs(pm) do
    if Hu.jobId then
    lm = true;
    else
    Wm = true;
  end;
end;
  if lm then
  xu.roomNew = false;
end;
xu.newWait = if lm then
not lm
  else
  xu.roomNew or Wm;
  xu.top = pm;
end;
  xu.pickNext = function() local Hu = { };
    if Nu.stl then
    xu.stealCheck();
  end;
  dm();
  local pm, Wm, lm, Gm = L[19](), xu.aj and xu.aj.m or { }, xu.aj and xu.aj.f or { }, xu.go and U(xu.go);
    if xu.go then
      if pm - xu.goAt > 2 then
      xu.go = nil;
      Gm = nil;
      else
    end;
    else
  end;
    if xu.holdT and pm < xu.holdT then
      if not(Gm) then
      xu.gate = nil;
      return;
    end;
    elseif xu.ws then
      if not(xu.aj) then
        if pm <(xu.ajT or 0) then
          if not(Gm) then
          xu.gate = nil;
          return;
        end;
      end;
    end;
  end;
    local function Vm(Km, hm) if Km.value ~= hm.value then
    return Km.value > hm.value;
  end;
  return(Km.at or 0) >(hm.at or 0);
end;
local Km, hm, wm;
  for ym, im in ipairs(xu.pick or { }) do
    if im.jobId then
      if(xu.failed[im.jobId] or 0) <= pm then
      local km, Cm = U(im.id), xu.tried[im.jobId] or 0;
        if Gm == km then
        ym = - 1;
        Km, hm, wm = im, ym, Cm;
        break;
      end;
      local Gm =(lm[km] or(xu.fullAt[im.jobId] or 0) > pm or(im.pm or 0) > 0 and(im.pc or 0) >= im.pm) and 10000 or H(Wm[km]) or 0;
      if(if Km then
      Gm < hm
      else
        not Km) or Gm == hm and(Cm < wm or Cm == wm and Vm(im, Km)) then
        Km, hm, wm = im, Gm, Cm;
        else
      end;
      else
    end;
    else
  end;
end;
Hu[1] = xu;
Hu[2] = Km and Nu.hold and Wu() <(Km.at or 0) / 1000 + L[9]:GetNetworkPing() + 0.1;
Hu[1].gate = Hu[2];
Hu[3] = Km and not xu.gate and not gm() and pm >=(xu.floodAt or 0) and(Km.placeId == L[1].PlaceId or xu.anyP()) and Km.jobId;
lm, Wm = Hu[3], nil;
  if lm then
  Vm = Dm;
  pm = not Vm;
    if Vm then
    local Hu = Dm.a and not Dm.fly and Km.jobId ~= Dm.e.jobId;
      if Hu then
      local Gm = hm == - 1;
        if Gm then
        Wm = Gm;
        else
        local Gm = xu.tried[Km.jobId];
        Wm = if Gm then
        not Gm
        else
        (Km.value or 0) >(Dm.e.value or 0);
      end;
      else
      Wm = Hu;
    end;
    else
    Wm = pm;
  end;
  else
  Wm = lm;
end;
  if Wm then
    if hm == - 1 then
    xu.go = nil;
  end;
  Dm = nil;
  am(Km, true);
end;
end;
  xu.autoNext = function() if xu.auto then
    if _u() then
      if Ru() then
        if not(xu.hold) then
        xu.pickNext();
      end;
    end;
  end;
end;
end;
  xu.ajIn = function(Hu) local pm = { };
    if Hu.aj then
    local Wm = { m = Hu.aj.m or { }, f = { }, g = { } };
      for lm, lm in ipairs(Hu.aj.f or { }) do
      Wm.f[U(lm)] = true;
    end;
      for lm, lm in ipairs(Hu.aj.g or { }) do
      Wm.g[U(lm)] = true;
    end;
    xu.aj = Wm;
  end;
    if Hu.gn then
    local Wm = { };
      for lm, lm in ipairs(Hu.gn) do
      Wm[U(lm)] = true;
    end;
      for lm, lm in ipairs(xu.eggs) do
        if Wm[U(lm.id)] then
        lm.gone = true;
      end;
    end;
    um();
      if Dm then
        if Dm.a then
          if not(Dm.fly) then
            if Dm.e.gone then
            pm[1] = xu.failed;
            pm[2] = Dm.e.jobId;
            pm[3] = L[19]() + 120;
            pm[1][pm[2]] = pm[3];
            mm();
            task.defer(xu.autoNext);
          end;
        end;
      end;
    end;
  end;
    if Hu.hold then
    pm[4] = xu;
    pm[5] = L[19]() +(H(Hu.hold) or 0);
    pm[4].holdT = pm[5];
  end;
    if Hu.go then
    pm[6] = xu;
    pm[7] = xu;
    pm[8] = Hu.go;
    pm[9] =(L[19]());
    pm[6].go = pm[8];
    pm[7].goAt = pm[9];
  end;
    if Hu.go and Hu.gk then
      for pm, pm in ipairs(xu.eggs) do
        if U(pm.id) == U(Hu.go) then
        xu.unlock(pm, Hu.gk);
        break;
      end;
    end;
  end;
    if type(Hu.kk) == "table" then
    xu.kk = xu.kk or { };
    xu.kk[U(Hu.kk.id)] = Hu.kk;
  end;
end;
xu.STL = "ChilliFinder_stolen.json";
  xu.stlCy0 = function() local Hu = zm();
  return L[20]((Wu() + 5) / Hu);
end;
xu.stolen = { };
xu.stlCy = 0;
  Tu, Eu = pcall(function() local Hu = I[118](readfile(xu.STL));
  return L[6]:JSONDecode(I:Vy(Hu));
end);
  if Tu then
    if type(Eu) == "table" then
      if Eu.cy == xu.stlCy0() then
        if type(Eu.n) == "table" then
        xu.stolen, xu.stlCy = Eu.n, Eu.cy;
      end;
    end;
  end;
end;
  xu.stealCheck = function() local Eu = xu.stlCy0();
    if Eu ~= xu.stlCy then
    xu.stlCy = Eu;
    xu.stolen = { };
    dm();
    um();
  end;
end;
  xu.stlMark = function(Eu) xu.stealCheck();
    if type(Eu) ~= "string" then
    return;
    elseif Eu == "" then
    return;
    elseif xu.stolen[Eu] then
    return;
  end;
  xu.stolen[Eu] = true;
  pcall(writefile, xu.STL, L[6]:JSONEncode({ cy = xu.stlCy, n = xu.stolen }));
  dm();
  um();
end;
L[83] =(xu.STL:gsub("stolen", "place_" .. L[9].UserId));
xu.PLF = L[83];
  Vu, fu = pcall(function() local Eu = I[118](readfile(xu.PLF));
  return L[6]:JSONDecode(I:Vy(Eu));
end);
xu.pl = Vu and type(fu) == "table" and fu or { };
  if L[1].PlaceId == 107778070777162 then
    task.delay(25, function() if game.JobId == L[1].JobId then
    xu.pl.ok, xu.pl.go = true, nil;
    pcall(writefile, xu.PLF, L[6]:JSONEncode(xu.pl));
    xu.anyP();
  end;
end);
  elseif xu.pl.go then
    if os.time() - xu.pl.go < 120 then
    xu.pl.ok, xu.pl.go = false, nil;
    L[85] = pcall;
    L[86] = writefile;
    L[87] = xu.PLF;
    L[84] = xu.pl;
    L[85](L[86], L[87], L[6]:JSONEncode(L[84]));
  end;
end;
  xu.anyP = function() gu.SAEFl = xu.pl.ok == true and 1 or xu.pl.ok == false and 2 or nil;
    if L[1].PlaceId == 107778070777162 then
    return true;
  end;
    if xu.pl.ok == false then
    return false;
    elseif gu.SAEFlSrv == 2 then
    return false;
  end;
  return xu.pl.ok == true or gu.SAEFlSrv == 1;
end;
xu.anyP();
  pcall(function() local fu = L[3].Packages.Networking:FindFirstChild("RE/EggWorld/FieldEggRedeemVerdict");
    if fu then
      pu(fu.OnClientEvent, function(fu) if type(fu) ~= "table" then
      return;
    end;
    local Vu;
      pcall(function() local Eu = require(L[3].Data.Assets).Directory[fu.AssetCategory];
      Vu = Eu and Eu.DisplayName;
    end);
    local Eu, Hu = xu.stlMark, Vu or(type(fu.DisplayName) == "string" and fu.DisplayName:gsub(" Egg$", "") or nil);
    Eu(Hu);
  end);
end;
end);
  xu.hereCheck = function(fu) if fu <(xu.hereAt or 0) then
  return;
  elseif _u() then
    if xu.ws then
      if not(Ru()) then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
xu.hereAt = fu + 3;
fu = zm();
  if Wu() % fu >= fu - 15 then
  xu.hereIds = nil;
  return;
end;
local Vu, Eu = fm(), false;
  for Hu, Hu in ipairs(xu.eggs) do
    if qu(Hu) and not Hu.gone and(Hu.at or 0) >= Vu then
    Eu = true;
    break;
  end;
end;
  if not(Eu) then
  return;
end;
local Eu, Hu, zm = { }, { }, false;
    pcall(function() for fm, fm in pairs(require(L[3].Client.EggState).ReadFieldEggs().Records) do
      if type(fm) == "table" then
        if fm.Uid then
          if fm.State ~= "Claimed" then
          Eu[fm.Uid] = true;
          Hu[#Hu + 1] = fm.Uid;
        end;
      end;
    end;
  end;
end);
  if #Hu == 0 then
  return;
  elseif #Hu > 220 then
  return;
end;
Vu = nil;
  if xu.hereIds then
    for fm in pairs(xu.hereIds) do
      if not(Eu[fm]) then
      zm = true;
      break;
    end;
  end;
  Vu = zm;
  else
  Vu = zm;
end;
zm = xu.hereIds;
  if zm then
  fu = xu.hereSent;
  Vu = if fu then
  Vu
  else
  not fu;
  else
  Vu = zm;
end;
xu.hereIds = Eu;
  if Vu then
  xu.hereSent = true;
  local fu = xu.ajSend;
  local Vu = { };
  Vu.a = "h";
  Vu.job = L[1].JobId;
  Vu.here = Hu;
  fu(Vu);
end;
end;
  local function fu(Vu, Eu) local Hu = { };
    for zm, fm in ipairs(type(Vu) == "table" and Vu or { }) do
    zm = type(fm) == "table" and(fm.id or fm.uid or U(fm.name) .. U(fm.at));
      if zm then
        if not(xu.seen[zm]) then
        xu.seen[zm] = true;
        Hu[1] = xu;
        Hu[2] =(L[21](xu.last, H(fm.id) or 0));
        Hu[1].last = Hu[2];
        fm.value = H(fm.value) or 0;
          if fm.jk then
            if not(fm.jobId) then
            fm.lk, fm.jobId = fm.jk, "#" .. U(fm.jh);
          end;
        end;
        xu.eggs[#xu.eggs + 1] = fm;
        um();
      end;
    end;
  end;
    if not(Eu) then
    Vu =(Wu() - 300) * 1000;
      for Eu = #xu.eggs, 1, - 1 do
        if(xu.eggs[Eu].at or 0) < Vu then
        xu.seen[xu.eggs[Eu].id or ""] = nil;
        table.remove(xu.eggs, Eu);
      end;
    end;
  end;
    if #xu.eggs > 60 then
      local function Vu(Eu) return em(Eu) and Pu(Eu) <= 300 and 1 or 0;
    end;
      table.sort(xu.eggs, function(Eu, Hu) local Pu, zm = Vu(Eu), Vu(Hu);
        if Pu ~= zm then
        return Pu > zm;
      end;
      return(Eu.value or 0) >(Hu.value or 0);
    end);
      for Vu = 1, #xu.eggs - 60, 1 do
      xu.seen[table.remove(xu.eggs).id or ""] = nil;
    end;
  end;
end;
  local function Vu(Eu) xu.who = xu.who or xu.sess and xu.sess.username;
  Lm();
  xu.sess = nil;
  Ou();
  mm();
  xu.auto = false;
  table.clear(xu.eggs);
  table.clear(xu.seen);
  xu.last = 0;
  xu.dirty = true;
  xu.acct = Eu;
end;
local Eu;
  local function Hu(Pu) if not(Eu) then
  Eu = { };
    pcall(function() local zm = { };
    local em, fm, pm = C(C(C(L[3], "Assets"), "UI"), "RarityGradients"), next, require(L[3].Data.Assets).Directory;
      for Wm, Wm in fm, pm, nil do
        if type(Wm) == "table" then
          if Wm.DisplayName then
          local fm, pm = Wm.Rarity, Wm.Icon;
          local lm, Gm = em and fm and em:FindFirstChild(U(fm._id or fm.DisplayName or "")), Eu;
          zm[1] = Wm.DisplayName;
          zm[2] = { };
          zm[2].icon = H(pm) and "rbxassetid://" .. pm or type(pm) == "string" and pm or "";
          zm[2].color = fm and typeof(fm.Color) == "Color3" and fm.Color or L[23];
          zm[2].grad = lm and(lm:IsA(o) and lm or lm:FindFirstChildWhichIsA(o, true)) or nil;
          zm[3] = zm[2];
          Gm[zm[1]] = zm[3];
        end;
      end;
    end;
  end);
end;
local zm = Eu[Pu];
  if not zm then
  local Eu = { };
  Eu.icon = "";
  Eu.color = L[23];
  zm = Eu;
end;
local Eu = zm;
return Eu;
end;
  local function Eu(Pu, zm, em, fm, pm, Wm, lm, Gm, Vm, Km, hm, wm) local ym = { };
  ym.Color = Fu(0, L[12](Pu, zm, em), 1, L[12](fm, pm, Wm));
  ym.Rotation = - 90;
  ym.Stroke = L[12](lm, Gm, Vm);
  ym.Light = L[12](Km, hm, wm);
  return ym;
end;
local Pu = { };
Pu.Hud = Eu(255, 107, 2, 255, 238, 1, 60, 24, 0, 255, 222, 55);
Pu.Join = Eu(22, 211, 22, 153, 255, 106, 8, 52, 8, 200, 255, 170);
Pu.Stop = Eu(200, 15, 24, 255, 96, 96, 70, 6, 6, 255, 180, 180);
Pu.Off = Eu(70, 76, 90, 128, 136, 152, 20, 22, 28, 190, 196, 210);
Pu.Blue = Eu(41, 109, 211, 80, 217, 255, 10, 30, 70, 170, 225, 255);
Pu.Field = Eu(78, 74, 100, 52, 49, 70, 18, 16, 28, 128, 122, 150);
Pu.Knob = Eu(255, 255, 255, 200, 205, 218, 34, 34, 46, 255, 255, 255);
Pu.HudVip = Eu(106, 31, 208, 230, 120, 255, 40, 8, 70, 225, 170, 255);
L[88] =(Fu(0, L[12](255, 92, 30), 0.53, L[12](255, 184, 60), 1, L[12](236, 96, 24)));
Pu.Head = L[88];
L[89] =(Fu(0, L[12](196, 0, 255), 0.5, L[12](206, 36, 255), 0.72, L[12](232, 130, 255), 0.88, L[12](204, 0, 255), 1, L[12](150, 0, 240)));
Pu.HeadVip = L[89];
local Eu = Pu.Join;
local zm = Pu.Blue;
local em = Pu.Off;
local fm = Pu.Hud;
  local function pm() return L[6]:GenerateGUID(false):gsub("-", ""):sub(1, 14);
end;
  local function Wm(lm) local Gm, Vm = pcall(lm.Clone, lm);
    if Gm then
      if not(Vm) then
      return nil;
    end;
    else
    return nil;
  end;
    for lm, lm in ipairs(Vm:GetDescendants()) do
      if lm:IsA("LuaSourceContainer") then
      lm:Destroy();
    end;
  end;
  return Vm;
end;
  local function lm(Gm) Gm.Name = pm();
    for Vm, Vm in ipairs(Gm:GetDescendants()) do
    Vm.Name = pm();
  end;
end;
  local function Gm(Vm) if not(Vm) then
  return nil;
end;
return { b = Vm, g = ju(Vm, o), k = C(Vm, Q), h = C(Vm, "UIStrokeClr"), l = C(Vm, "Label") or C(Vm, "TextLabel"), Scale = C(Vm, "PressScale") or C(Vm, "BtnScale") };
end;
  local function Vm(Km, hm) if Km then
    if Km.Style == hm then
    return;
  end;
  else
  return;
end;
Km.Style = hm;
  if Km.g then
  Km.g.Color, Km.g.Rotation = hm.Color, hm.Rotation;
end;
  if Km.k then
  Km.k.Color = hm.Stroke;
end;
  if Km.h then
  Km.h.Color = hm.Light;
end;
end;
xu.mk = { };
  xu.mask = function(Km) local hm = xu.mk[Km];
    if hm then
    return hm;
  end;
  local wm = { };
    for ym, im in(Km .. "<>"):gmatch("([^<]*)(<[^>]*>)") do
    wm[#wm + 1] = ym:gsub("%a", "%0\226\128\139");
      if im ~= "<>" then
      wm[#wm + 1] = im;
    end;
  end;
  hm = table.concat(wm);
  xu.mk[Km] = hm;
  return hm;
end;
  xu.setF = function(Km, hm) local wm = xu.tx and xu.tx[Km];
    if wm then
    wm[1] = hm;
  end;
  Km, hm = xu.sw and xu.sw[Km] or Km, xu.mask(hm);
  Km.RichText = true;
    if Km.Text ~= hm then
    Km.Text = hm;
  end;
end;
  local function Km(hm, wm) if type(wm) == "string" then
  local ym = D[20];
    if ym then
    local ym = D[20];
      if ym.tr then
      local ym = D[20];
      wm = ym.tr(wm);
      else
    end;
    else
  end;
  else
end;
  if xu.fakeV then
    if hm then
    return xu.setF(hm, wm);
  end;
end;
  if hm then
    if hm.Text ~= wm then
    hm.Text = wm;
  end;
end;
end;
  local function hm(wm, ym, im) Km(wm.l, ym);
  Vm(wm, im);
end;
local wm = TweenInfo.new(0.16, L[11].EasingStyle.Quad, L[11].EasingDirection.Out);
  local function ym(im) local km = im.Scale or L[10]("UIScale");
  km.Scale, km.Parent = 1, im.b;
  im.Scale = km;
  local Cm = { MouseEnter = 1.06, MouseLeave = 1, MouseButton1Down = 0.94, MouseButton1Up = 1.06 };
    for vm, Nm in next, Cm, nil do
      pu(im.b[vm], function() L[8]:Create(km, wm, { Scale = Nm }):Play();
    end);
  end;
end;
    local function wm() pcall(function() local im = { };
    local km, Cm = L[10]("Sound"), L[2]("SoundService");
    km.SoundId, km.Volume, km.PlaybackSpeed = "rbxassetid://100671636189844", 3.4, 0.93 + math.random() * 0.13;
    local vm = C(Cm, "Gameplay");
      if vm then
        if vm:IsA("SoundGroup") then
        km.SoundGroup = vm;
      end;
    end;
    im[1] = gethui and gethui() or L[2]("CoreGui");
    km.Parent = im[1];
    km:Play();
    L[2]("Debris"):AddItem(km, 3);
  end);
end;
  local function im(km) pcall(km);
end;
    local function km(Cm, vm) pu(Cm.Activated, function() wm();
    im(vm);
    um();
  end);
end;
local Cm = L[11].UserInputType;
  local function vm(Nm) return Nm.UserInputType == Cm.MouseButton1 or Nm.UserInputType == Cm.Touch;
end;
local Nm, qm, tm, Ym = 2.3120369911193848, 556, setmetatable, { __mode = "k" };
local cm, nm = tm({ }, Ym), { };
  local function tm() local sm = nm.panel and nm.panel.AbsoluteSize.X or 0;
  local Em = Nm * sm / qm;
    if sm > 0 then
      for qm, sm in pairs(cm) do
        if qm.Parent then
        qm.Thickness = sm * Em;
      end;
    end;
  end;
end;
local qm, sm = gethui and gethui() or L[2]("CoreGui");
  local function Em() local om = ju(L[9], "PlayerGui");
  local Qm, Um = C(om, "HUD"), C(om, "ActivePets");
  local Am = C(Qm, "GameHUD");
  local Hm, xm = C(Am, "RightButtons"), C(Am, "LeftControls");
  local Rm = { Hud = Qm, GameHud = Am, Column = Hm, Left = xm, Shop = C(xm, "ShopBTN"), Index = C(xm, "IndexBTN"), Slow = C(xm, "Slowmode"), Eggs = C(Hm, "EggsButton"), Pets = C(Hm, "PetsButton"), ActivePets = Um, Growing = C(om, "GrowingEggs") };
    if Qm then
      if Am then
        if Hm then
          if Rm.Eggs then
            if Rm.Pets then
              if Rm.Shop then
                if Rm.Index then
                  if Rm.Slow then
                    if Um then
                      if C(Um, "Frame") then
                      return Rm;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
local om = TweenInfo.new(0.3, L[11].EasingStyle.Back, L[11].EasingDirection.Out);
local Qm, Um, Am, Hm = TweenInfo.new(0.24, L[11].EasingStyle.Quad, L[11].EasingDirection.In), false;
  local function xm(Rm) local Mm = { };
  local Om = sm.Column;
    if Om then
      if not(Om.Parent) then
      return;
    end;
    else
    return;
  end;
    if Hm then
    Hm:Cancel();
  end;
  local Bm = Om.Position;
  Mm[2] = L[8];
  Mm[3] = Om;
  Mm[4] = Rm and Qm or om;
  Mm[1] = { };
  Mm[1].Position = L[14](Bm.X.Scale, Rm and math.ceil(Om.AbsoluteSize.X * 1.03) or 0, Bm.Y.Scale, Bm.Y.Offset);
  Mm[5] =(Mm[2]:Create(Mm[3], Mm[4], Mm[1]));
  Hm = Mm[5];
  Hm:Play();
end;
  local function Hm() local Rm, Mm, Om = ipairs, { }, sm.ActivePets;
  I:ly(Mm, 0, Om, sm.Growing);
    for Bm, _m in Rm(Mm) do
      if _m and _m.Enabled then
      Om, Bm = C(_m, "Frame") and C(_m.Frame, "Close"), false;
        if Om then
          if getconnections then
          local Rm = Bm;
            for Mm, Mm in ipairs(getconnections(Om.Activated)) do
              Rm = if pcall(function() Mm:Fire();
            end) then
            true
            else
            Rm;
          end;
            if not(Rm) then
            _m.Enabled = false;
          end;
          else
          _m.Enabled = false;
        end;
        else
        _m.Enabled = false;
      end;
    end;
  end;
end;
  local function Rm() local Mm = nm.home;
  local Om, Bm = Mm.X.Scale, math.ceil(nm.panel.AbsoluteSize.X * 1.392);
  return L[14](Om, Bm, Mm.Y.Scale, Mm.Y.Offset);
end;
  local function Mm(Om) local Bm = { };
    if Um then
    return;
    elseif not(nm.panel) then
    return;
  end;
  Um = true;
  um();
    if gu.ChilliStealPanelClose then
    pcall(gu.ChilliStealPanelClose, Om);
  end;
  Hm();
  xm(true);
  nm.gui.Enabled = true;
    if Am then
    Am:Cancel();
  end;
  tm();
    if Om then
    nm.panel.Position = nm.home;
    return;
  end;
  nm.panel.Position = Rm();
  Bm[1] =(L[8]:Create(nm.panel, om, { Position = nm.home }));
  Am = Bm[1];
  Am:Play();
end;
  local function om(Hm, Om) if Um then
    if not(nm.panel) then
    return;
  end;
  else
  return;
end;
Um = false;
  if not(Hm) then
  xm(false);
end;
  if Am then
  Am:Cancel();
end;
  if Om then
  nm.gui.Enabled = false;
  return;
end;
local Hm = L[8]:Create(nm.panel, Qm, { Position = Rm() });
Am = Hm;
  Hm.Completed:Connect(function(Qm) if Qm == L[11].PlaybackState.Completed then
    if Am == Hm then
      if not(Um) then
      nm.gui.Enabled = false;
    end;
  end;
end;
end);
Hm:Play();
end;
gu.ChilliFinderPanelClose = om;
gu.ChilliFinderPanelOpen = Mm;
  local function Qm() local Am = { "btn", "gui" };
    for Hm, xm in ipairs(Am) do
    Hm = nm[xm];
      if Hm then
      pcall(Hm.Destroy, Hm);
    end;
  end;
end;
  local function Am() local Hm = Wm(sm.Shop);
    if not Hm then
    return false;
  end;
  Du(C(Hm, "GamepadGlyph"));
    for xm in pairs(Hm:GetAttributes()) do
    Hm:SetAttribute(xm, nil);
  end;
  local xm = Gm(Hm);
  Hm.AutoLocalize = false;
    for Rm, Rm in ipairs(Hm:GetDescendants()) do
      if Rm:IsA("GuiObject") then
      Rm.AutoLocalize = false;
    end;
  end;
  local Rm, Om = C(Hm, "txt"), D[20];
    if Om then
    local Bm = D[20];
    Bm.fbL = Rm;
  end;
  Km(Rm, "Finder");
  Vm(xm, Pu.Hud);
  Om = nm;
  Om.badge = C(Hm, "AlertBadge");
  Om = nm;
  Om.badgeT = Om.badge and nm.badge:FindFirstChildWhichIsA("TextLabel", true);
  Om = nm;
  Om.bIcon = C(Hm, "ImageLabel");
    if nm.bIcon then
    nm.bIcon.Image = C(sm.Eggs, "ImageLabel") and sm.Eggs.ImageLabel.Image or nm.bIcon.Image;
  end;
  Om = nm;
  Om.bIcon0 = Om.bIcon and nm.bIcon.Image;
  Hm.Position = sm.Shop.Position;
  Hm.Visible = false;
  lm(Hm);
  Hm.Parent = sm.Left;
    local function Rm() if Um then
    om();
    else
    Mm();
  end;
  um();
end;
local Mm, Bm, _m, Zm, Pm, Fm = ju(Hm, "UIScale") or L[10]("UIScale", Hm), 0, 1, 22, "Rest";
  local function bm(rm) local It, Lt, ut = Mm.Scale - _m, math.exp(- Zm * rm), Bm;
  local jt =(ut + Zm * It) * rm;
  rm, ut =(It + jt) * Lt, Bm;
  Bm =(ut - Zm * jt) * Lt;
    if math.abs(rm) < 5.0E-4 then
      if math.abs(Bm) < 5.0E-4 then
      Mm.Scale = _m;
        if Fm then
        Fm:Disconnect();
        Fm = nil;
      end;
      else
      Mm.Scale = _m + rm;
    end;
    else
    Mm.Scale = _m + rm;
  end;
end;
  pu(Hm:GetPropertyChangedSignal("GuiState"), function() local Mm = { };
  local Bm = Hm.GuiState;
  local rm = Bm == L[11].GuiState.Press and "Sunk" or Bm == L[11].GuiState.Hover and L[7].MouseEnabled and "Raised" or "Rest";
    if rm == Pm then
    return;
  end;
  Bm = rm == "Sunk" and 42 or Pm == "Sunk" and 26;
  Zm = Bm or 22;
  Bm = nil;
  Bm, Pm = rm == "Sunk" and 0.94 or rm == "Raised" and 1.07 or 1, rm;
  _m = Bm;
    if rm == "Sunk" then
    wm();
  end;
    if not(Fm) then
    Mm[1] =(L[4].PreRender:Connect(bm));
    Fm = Mm[1];
    au[#au + 1] = Fm;
  end;
end);
  pu(Hm.Activated, function() im(Rm);
end);
Om = nm;
Om.btn, Om.hp = Hm, xm;
return true;
end;
  local function Hm() local xm = nm.btn;
    if not(xm) then
    return;
  end;
  local Rm = C(sm.Hud, "TradmilHud");
  local Mm = C(Rm, "LeftControls");
  local Om, Bm, _m, Zm, Pm, Fm = C(Mm, "ShopBTN"), C(Mm, "SpeedMulti"), Ru() and not gu.ChilliFinderHidden, sm.Shop, sm.Index, sm.Left;
    if Om then
      if Bm then
        if Rm.Visible then
          if sm.GameHud.Visible then
          else
          Zm, Pm, Fm = Om, Bm, Mm;
        end;
        else
      end;
      else
    end;
    else
  end;
  zu(xm, "Parent", Fm);
  Mm = Pm.Position - Zm.Position;
  zu(xm, "Position", Zm.Position - L[14](0, 0, Mm.Y.Scale, Mm.Y.Offset));
  zu(xm, "AnchorPoint", Zm.AnchorPoint);
  zu(xm, "Size", Zm.Size);
  zu(xm, "Visible", _m);
  Rm = D[20];
    if Rm then
    Bm = D[20];
      if Bm.fake then
      xu.fbFix(xm, Fm);
    end;
  end;
end;
  local function xm() local Rm = nm.cS and gu.ChilliStealPanelFrame and gu.ChilliStealPanelFrame();
    if Rm then
    local Mm, Om = ipairs, I[118](Rm:GetChildren());
      for Bm, _m in Mm(I:Vy(Om)) do
        if _m:IsA("GuiButton") and _m.AbsoluteSize.X > 0 and _m.AbsoluteSize.X < Rm.AbsoluteSize.X * 0.3 then
        local Rm, Mm = 0, ipairs;
        Bm = I[118](_m:GetDescendants());
          for Om, Om in Mm(I:Vy(Bm)) do
            if Om:IsA(Q) then
            Rm += 1;
              if nm.cS[Rm] then
                pcall(function() nm.cS[Rm].StrokeSizingMode = Om.StrokeSizingMode;
              end);
              nm.cS[Rm].Thickness = Om.Thickness;
            end;
            else
          end;
        end;
        break;
      end;
    end;
  end;
end;
    local function Rm(Mm) pcall(function() Mm.Active = true;
    Mm.Interactable = true;
  end);
    for Om, Om in ipairs(Mm:GetDescendants()) do
      if Om:IsA("GuiObject") then
      Om.Active = false;
    end;
  end;
end;
  local function Mm() local Om = { };
  local Bm = sm.ActivePets.Frame;
  local _m = ju(Bm, Q);
  local Zm, Pm = _m and _m.Thickness or Nm, Wm(Bm);
    if not Pm then
    return false;
  end;
  local Wm, Nm, Fm = C(Pm, "Header"), C(Pm, "ScrollingFrame"), C(Pm, "Close");
  _m = C(Nm, "Template");
  local bm = C(_m, "Spacer");
  local rm = bm and(bm:FindFirstChild("Unequip", true));
    if rm and rm.Parent ~= bm then
    local It = rm.Parent;
    rm.Parent = bm;
    rm.AnchorPoint = h;
    It:Destroy();
  end;
  local It = C(bm, "TextLabel");
    if Wm and Nm and Fm and bm then
      if rm then
        if not(It) then
        Pm:Destroy();
        return false;
      end;
      else
      Pm:Destroy();
      return false;
    end;
    else
    Pm:Destroy();
    return false;
  end;
    for Lt, Lt in ipairs(Nm:GetChildren()) do
      if Lt ~= _m then
        if Lt:IsA("GuiObject") then
        Lt:Destroy();
      end;
    end;
  end;
  Du(C(Pm, "EquipBest"));
  local Lt = ju(Pm, E);
  local ut, jt = Lt and Lt.AspectRatio or 1.25, L[7].MouseEnabled;
  local Dt = not jt;
  local mt, zt, gt =(if jt then
  Dt
  else
  1.2) or 1,(if jt then
  Dt
  else
  1.15) or 1, Ju and gu.ChilliStealPanelFrame and gu.ChilliStealPanelFrame();
  Dt = gt and(ju(gt, E));
  jt = Dt and Dt.AspectRatio or 0.86 / zt;
  local Xt = jt / ut;
  Om[1] = Dt and gt.Size or L[16](0.3 * mt, 0.62 * mt * zt);
  Pm.Size = Om[1];
  Lt = Lt or(L[10](E, Pm));
  Om[2] = L[11].AspectType.FitWithinMaxSize;
  Lt.AspectRatio = jt;
  Lt.AspectType = Om[2];
    local function Lt(Jt, St) return L[14](Jt.X, L[15](Jt.Y.Scale * St, Jt.Y.Offset));
  end;
  Wm.Size, Wm.Position, Fm.Size = Lt(Wm.Size, Xt), Lt(Wm.Position, Xt), Lt(Fm.Size, Xt);
  ut, Dt, gt = Nm.Size.Y.Scale, Nm.Position.Y.Scale, Nm.AnchorPoint.Y;
  local Jt, St, at, Tt, et =(Dt - ut * gt) * Xt, 1 -(1 -(Dt + ut *(1 - gt))) * Xt, 0.115 * Xt, 0.02 * Xt, 0.06 * Xt;
  zt = _(Z(K, 0.5, Jt + Tt, 0.92, at), Pm);
  b(zt, 0.02);
    local function ft(dt, pt, Wt) local lt = Gm(R(rm:Clone(), dt, pt));
    Vm(lt, Wt);
    lt.l.Visible = false;
    return lt;
  end;
    local function dt(pt, Wt, lt, Gt, Vt, Kt, ht) local wt = { };
    local yt = Gm(R(rm:Clone(), pt, Wt));
      if Gt then
      wt[1] = yt.l;
      wt[2] =(L[16](Gt, Vt));
      wt[1].Size = wt[2];
    end;
      if Kt then
      Km(yt.l, Kt);
    end;
    Vm(yt, lt);
    ym(yt);
      if ht then
      km(yt.b, ht);
    end;
    return yt;
  end;
  Dt, mt = { }, { "force", "min", "rar", "acct" };
    for pt, Wt in ipairs(mt) do
    Om[6] = Gm;
    Om[4] = R;
    Om[5] = rm:Clone();
    Om[3] = { };
    Om[3].a = l;
    Om[3].s = L[16](0.235, 1);
    Om[3].o = pt;
    jt =(Om[6](Om[4](Om[5], Om[3], zt)));
    R(jt.l, Z(l, 0.5, 0.68, 0.88, 0.52));
    Om[8] = R;
    Om[9] = jt.l:Clone();
    Om[7] = { };
    Om[7].p = L[16](0.5, 0.25);
    Om[7].s = L[16](0.88, 0.33);
    Om[10] =(Om[8](Om[9], Om[7], jt.b));
    jt.Cap = Om[10];
    Dt[Wt] = jt;
  end;
    local function pt(Wt, lt) local Gt = It:Clone();
    Du(ju(Gt, o));
    return R(Gt, Wt, lt);
  end;
  local Wt = Jt + Tt * 1.6 + at;
  local lt = pt(Z(K, 0.5, Wt, 0.9, et, { xa = q }), Pm);
  jt = Jt + Tt * 2.2 + at + et;
  Jt = { top = jt, st = Wt, bottom = St, aY = gt, gap = Tt, sx = Nm.Size.X, px = Nm.Position.X };
  nm.geo = Jt;
    local function Gt() local Vt = bm:Clone();
      for Kt, Kt in ipairs(Vt:GetChildren()) do
        if not(Kt:IsA(Q)) then
          if not(Kt:IsA("UICorner")) then
            if not(Kt:IsA(o)) then
            Kt:Destroy();
          end;
        end;
      end;
    end;
    return Vt;
  end;
    local function Vt(Kt) return R(Gt(), Z(K, 0.5, Wt, 0.92, Kt * Xt, { v = false }), Pm);
  end;
  local Wt = Vt(L[7].TouchEnabled and not L[7].KeyboardEnabled and 0.46 or 0.32);
  zt = Vt(0.13);
  r(L[16](0.21875, 0.64), L[16](0.025, 0), zt);
  nm.opts = { };
    for Kt, ht in ipairs(Cu) do
      at = dt({ o = Kt, v = true }, zt, nil, 0.88, 0.64, ht[1], function() Nu.rar = ht[2];
      Qu();
      xu.drawer = nil;
    end);
    Om[11] =(L[10]("UITextSizeConstraint", at.l));
    Om[12] = ht[2];
    at.tc = Om[11];
    at.v = Om[12];
    nm.opts[Kt] = at;
  end;
    local function Kt(ht, wt, yt, it, kt, Ct, vt, Nt) local qt = { };
    local tt = Vt(0.13);
    local Yt = ft(Z(h, 0.96, 0.5, 0.24, 0.66), tt, ht);
    local ct = x;
    local nt = Z;
    local st = l;
    local Et = { };
    Et.bt = 1;
    Et.ff = Yt.l.FontFace;
    Et.ts = true;
    Et.tc = L[23];
    Et.z = Yt.l.ZIndex + 1;
    local ot = ct("TextBox", nt(st, 0.5, 0.5, 0.86, 0.7, Et), Yt.b);
    F(ot, 1, 0.3);
    local ct = B;
    local nt = Z;
    local st = w;
    local Et = { };
    Et.bc = L[12](30, 28, 42);
    local Qt = ct(nt(st, 0.06, 0.5, 0.6, 0.3, Et), tt);
    P(Qt, 0.3);
    F(Qt, 2, 0.15, j);
    local ct = B;
    local nt = { };
    nt.bc = L[23];
    nt.s = L[16](0, 1);
    local st = ct(nt, Qt);
    P(st, 0.3);
    x(o, { Color = ht.Color, r = ht.Rotation }, st);
    local ct = ft;
    local nt = { };
    nt.a = l;
    nt.s = L[16](1.7, 1.7);
    nt.z = 5;
    nt.Active = false;
    local Et = ct(nt, Qt, Pu.Knob).b;
    local ct = x;
    local nt = E;
    local Ut = { };
    Ut.AspectRatio = 0.55;
    Ut.AspectType = L[11].AspectType.FitWithinMaxSize;
    Ut.DominantAxis = L[11].DominantAxis.Height;
    ct(nt, Ut, Et);
    qt[2] = x;
    qt[1] = { };
    qt[1].t = "";
    qt[1].bt = 1;
    qt[1].p = L[16](0.02, 0);
    qt[1].s = L[16](0.68, 1);
    qt[1].z = 6;
    ht =(qt[2]("TextButton", qt[1], tt));
    local qt;
      local function ct(nt) local Ut = { };
      Ut[1] = st;
      Ut[2] = Et;
      Ut[3] =(L[16](nt, 1));
      Ut[4] =(L[16](nt, 0.5));
      Ut[1].Size = Ut[3];
      Ut[2].Position = Ut[4];
    end;
      local function nt(st) local Et = L[22]((st - Qt.AbsolutePosition.X) / L[21](1, Qt.AbsoluteSize.X), 0, 1);
      ct(Et);
      st = kt(Et);
        if st ~= Nu[wt] then
        Nu[wt] = st;
        Km(ot, Ct(st));
        Km(yt.l, Ct(st));
      end;
    end;
      pu(ht.InputBegan, function(ht) if vm(ht) then
      qt = ht;
      nt(ht.Position.X);
    end;
  end);
    pu(L[7].InputChanged, function(ht) local yt = qt and(ht == qt or qt.UserInputType == Cm.MouseButton1 and ht.UserInputType == Cm.MouseMovement);
      if yt then
      nt(ht.Position.X);
    end;
  end);
    pu(L[7].InputEnded, function(ht) local yt = qt and(ht == qt or ht.UserInputType == Cm.MouseButton1);
      if yt then
      qt = nil;
      ct(it(Nu[wt]));
      Qu();
      um();
    end;
  end);
    pu(ot.FocusLost, function() local Cm = vt(ot.Text);
      if Cm then
      Nu[wt] = Cm;
      Qu();
      else
      jm(Nt);
    end;
    ot.Text = Ct(Nu[wt]);
    um();
  end);
    Yt = { f = tt, sync = function() if not(qt) then
    ct(it(Nu[wt]));
  end;
    if not(ot:IsFocused()) then
    Km(ot, Ct(Nu[wt]));
  end;
end
};
return Yt;
end;
ut = nm;
  ut.sl = { force = Kt(Eu, "gap", Dt.force, function(Cm) return Cm / 60;
  end, function(Cm) return L[20](Cm * 60 + 0.5);
  end, tu, function(Cm) Cm = Cm:lower():gsub("[%ss]", "");
  local ht = Cm == "off" and 0 or H(Cm);
  return ht and L[22](L[20](ht + 0.5), 0, 60);
  end, "Type seconds from 0 to 60, like 5"), min = Kt(zm, "min", Dt.min, function(Cm) return L[22](math.log(Cm / 5000000000) / 5.298317366548036, 0, 1);
  end, function(Cm) local ht = 5000000000 * 200 ^ Cm;
  Cm = 10 ^ L[20](math.log10(ht) - 1);
  return L[22](L[20](ht / Cm + 0.5) * Cm, 5000000000, 1000000000000);
  end, Yu, function(Cm) local ht = su(Cm);
  return ht and(L[21](5000000000, ht));
end, "Type a value like 50B or 1.5T (5B/s or more)") };
Kt = ju(Wm, o);
  if Kt then
  Kt.Color = Pu.Head;
  Kt.Rotation = 0;
end;
nm.hg = Kt;
ut = C(Wm, "Title");
Km(ut, "TRINITY Finder");
  if ut then
  Om[13] = { };
  Om[13].edge = F(Wm, 2, nil, L[23]);
  at = Om[13];
  at.edge.Enabled = false;
  Om[15] = x;
  Om[16] = o;
  Om[14] = { };
  Om[14].r = - 11;
  Om[14].Color = Fu(0, L[12](225, 170, 255), 0.5, L[12](250, 225, 255), 1, L[12](190, 120, 255));
  Om[17] =(Om[15](Om[16], Om[14], at.edge));
  at.eg = Om[17];
  Om[19] = x;
  Om[18] = { };
  Om[18].bt = 1;
  Om[18].Image = "rbxassetid://100155632293857";
  Om[18].ImageColor3 = j;
  Om[18].ScaleType = L[11].ScaleType.Stretch;
  Om[18].a = l;
  Om[18].z = L[21](1, ut.ZIndex - 1);
  Om[18].v = false;
  Om[20] =(Om[19]("ImageLabel", Om[18], ut.Parent));
  at.ink = Om[20];
  nm.glx = at;
end;
  local function su(Fu) if _u() then
  return false;
end;
  if xu.who then
  jm("TRINITY is unlocked");
  else
  xu.drawer = "sign";
  jm(Fu);
end;
return true;
end;
at = Gm(C(Wm, "PlusEquip"));
  if at then
  mt = at.b;
  R(mt, Z(l, 0.85, 0.5, 0.24, 0.5));
  Om[21] = at.l;
  Om[22] =(L[16](0.84, 0.62));
  Om[21].Size = Om[22];
  ym(at);
  local Fu, Cm, ht = Wm.AnchorPoint, Wm.Size, Wm.Position;
  Om[26] = Gm;
  Om[24] = R;
  Om[25] = mt:Clone();
  Om[23] = { };
  Om[23].a = L[13](1, 1);
  Om[23].v = false;
  Om[23].z = Wm.ZIndex - 1;
  Om[23].p = L[16](ht.X.Scale + Cm.X.Scale *(1 - Fu.X) - Cm.X.Scale * 0.03, ht.Y.Scale - Cm.Y.Scale * Fu.Y + Cm.Y.Scale * 0.24);
  Om[23].s = L[16](Cm.X.Scale * 0.29, Cm.Y.Scale * 0.8);
  Kt =(Om[26](Om[24](Om[25], Om[23], Pm)));
  R(Kt.l, Z(l, 0.5, 0.35, 0.88, 0.4, { rt = true }));
  Vm(Kt, fm);
  ym(Kt);
    km(Kt.b, function() if _u() then
    Nu.list =(Nu.list + 1) % 3;
    Qu();
    dm();
  end;
end);
Rm(Kt.b);
nm.lb = Kt;
Rm(mt);
local Fu = 0;
Om[30] = Gm;
Om[28] = R;
Om[29] = Kt.b:Clone();
Om[27] = { };
Om[27].p = L[16](Kt.b.Position.X.Scale - Kt.b.Size.X.Scale * 1.12, Kt.b.Position.Y.Scale);
Om[27].s = L[16](Kt.b.Size.X.Scale * 0.68, Kt.b.Size.Y.Scale);
local Cm = Om[30](Om[28](Om[29], Om[27], Pm));
Km(Cm.l, "Blacklist Only");
Vm(Cm, Nu.bl and fm or em);
ym(Cm);
  km(Cm.b, function() if _u() then
  local ht = Nu.bl;
  Nu.bl = if ht then
  nil
  else
  not ht;
  Vm(Cm, Nu.bl and fm or em);
  Qu();
  dm();
end;
end);
Rm(Cm.b);
nm.bl = Cm;
  local function Cm() local Rm = { };
    if L[19]() - Fu < 0.25 then
    return;
  end;
  Rm[1] =(L[19]());
  Fu = Rm[1];
  wm();
    if su("Sign in to TRINITY to use Auto Join") then
      if not(xu.who) then
      xu.view = nil;
    end;
    return;
  end;
  xu.auto = not xu.auto;
  xu.autoAt = Wu() * 1000;
  dm();
    if not(xu.auto) then
      pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
    end);
  end;
  um();
end;
pu(mt.Activated, Cm);
  pu(mt.InputBegan, function(Fu) if vm(Fu) then
  Cm();
end;
end);
end;
  for Fu, Fu in ipairs(Fm:GetDescendants()) do
    if Fu:IsA("ImageLabel") then
    Fu:Destroy();
    elseif Fu:IsA("ImageButton") then
    Fu:Destroy();
  end;
end;
et = Gm(Fm);
  if et.l then
    if et.l:IsA("TextLabel") then
    R(et.l, { v = true, rt = false, t = ">" });
  end;
end;
ym(et);
km(Fm, om);
et = C(bm, "Icon");
  if et then
  R(et, Z(l, 0.09, 0.5, 0.15, 1.3));
end;
Om[32] = R;
Om[33] = It;
Om[31] = { };
Om[31].a = w;
Om[31].xa = Y;
Om[31].s = L[16](0.5, 0.4);
Om[31].p = L[16](0.18, 0.3);
Om[32](Om[33], Om[31]);
  if not(ju(It, o)) then
  L[10](o, It);
end;
Om[35] = R;
Om[36] = It:Clone();
Om[34] = { };
Om[34].Name = "Value";
Om[34].s = L[16](0.5, 0.36);
Om[34].p = L[16](0.18, 0.72);
mt =(Om[35](Om[36], Om[34], bm));
ju(mt, o):Destroy();
mt.RichText = true;
R(rm, Z(h, 0.975, 0.5, 0.2, 0.7));
Om[37] = Gm(rm).l;
Om[38] =(L[16](0.8, 0.56));
Om[37].Size = Om[38];
Du(C(bm, "Btns"));
_m.Size = Lt(_m.Size, 0.48);
_m.Visible = false;
_m.Parent = nil;
nm.cards = { };
  for Du = 1, 30, 1 do
  Wm = R(_m:Clone(), { v = false, o = Du }, Nm);
  local Fu, wm = C(Wm, "Spacer"), { f = Wm };
  wm.icon = C(Fu, "Icon");
  wm.name = C(Fu, "TextLabel");
  wm.val = C(Fu, "Value");
  wm.b = Gm(C(Fu, "Unequip"));
    if wm.icon then
    Om[42] = x;
    Om[40] = Z;
    Om[41] = l;
    Om[39] = { };
    Om[39].bt = 1;
    Om[39].t = "GONE";
    Om[39].tc = L[12](255, 62, 62);
    Om[39].ts = true;
    Om[39].z = wm.icon.ZIndex + 1;
    Om[39].v = false;
    Om[39].ff = wm.name.FontFace;
    Lt =(Om[42]("TextLabel", Om[40](Om[41], 0.5, 0.5, 0.92, 0.22, Om[39]), wm.icon));
    mt =(ju(wm.name, Q));
    mt = mt and mt:Clone() or L[10](Q);
    Om[43] =(L[12](45, 8, 12));
    mt.Color = Om[43];
    mt.Parent = Lt;
    wm.gone = Lt;
  end;
  wm.ng = ju(wm.name, o);
  Om[45] = R;
  Om[46] = wm.name;
  Om[44] = { };
  Om[44].ts = false;
  Om[44].tt = L[11].TextTruncate.AtEnd;
  Om[44].s = L[16](0.585, 0.4);
  Om[45](Om[46], Om[44]);
  Om[48] = R;
  Om[49] = wm.val:Clone();
  Om[47] = { };
  Om[47].rt = false;
  Om[47].ts = false;
  Om[47].a = L[13](0.5, 1);
  Om[47].p = L[16](0.09, 0.97);
  Om[47].s = L[16](0, 0.3);
  Om[47].AutomaticSize = L[11].AutomaticSize.X;
  Om[47].xa = q;
  Om[47].z = wm.icon and wm.icon.ZIndex + 1 or wm.val.ZIndex;
  Om[47].v = false;
  Om[50] =(Om[48](Om[49], Om[47], Fu));
  wm.mh = Om[50];
  Om[51] =(L[10](o, wm.mh));
  wm.mg = Om[51];
  ym(wm.b);
    km(wm.b.b, function() local C = wm.e;
      if not(C) then
      return;
    end;
      if su("Sign in to TRINITY to join") then
      return;
    end;
      if Dm and Dm.e == C then
      mm("Stopped");
      elseif C.gone == true then
      jm("This egg is gone");
      elseif Tm(C) then
      jm("This egg is gone");
      else
      am(C);
    end;
  end);
  nm.cards[Du] = wm;
end;
mt, Kt = nm.cards[1], Jt.bottom - Jt.top;
et = _m.Size.Y.Scale * Kt * 0.72;
Om[53] = R;
Om[54] = Vt(et / Xt);
Om[52] = { };
Om[52].a = L[13](0.5, 1);
Om[52].p = L[16](0.5, Jt.bottom);
Om[52].v = true;
Lt =(Om[53](Om[54], Om[52]));
Jt.bottom = Jt.bottom - et - Tt;
Wm = Jt.bottom - Jt.top;
Nm.Size, Nm.Position = mu(Jt.sx, Wm), mu(Jt.px, Jt.top + Wm * gt);
_m.Size = mu(_m.Size.X, 0.2);
gt = nm;
  for C, C in ipairs(gt.cards) do
  C.f.Size = _m.Size;
end;
gt = nm;
gt.foot, Jt.bFull, Jt.bFoot, Jt.cFull = Lt, Jt.bottom + et + Tt, Jt.bottom, 0.2 * Wm / Kt;
Om[60] = R;
Om[58] = R;
Om[59] = mt.name:Clone();
Om[56] = Z;
Om[57] = w;
Om[55] = { };
Om[55].t = hu;
Om[55].ts = true;
Om[55].tt = L[11].TextTruncate.None;
Om[62] = Om[58](Om[59], Om[56](Om[57], 0.05, 0.32, 0.62, 0.4, Om[55]), Lt):FindFirstChildOfClass(o);
Om[61] = { };
Om[61].Color = L[18](L[23], L[12](225, 225, 235));
Om[61].r = 90;
Om[60](Om[62], Om[61]);
R(mt.val:Clone(), Z(w, 0.05, 0.72, 0.62, 0.32, { rt = true, ts = true, t = "<font color=\"#C8C2DC\">Create your account and get TRINITY Finder</font>" }), Lt);
    local function C(Du, su, Fu, am) km(Du.b, function() local wm = pcall(setclipboard, hu);
    Km(Du.l, wm and "Copied!" or "TRINITY");
    jm(wm and Fu or am);
      task.delay(2, function() Km(Du.l, su);
    end);
  end);
end;
C(dt(Z(h, 0.97, 0.5, 0.27, 0.62), Lt, fm, 0.82, 0.56, "Copy Link"), "Copy Link", "TRINITY link copied, paste it in your browser", "Open TRINITY in your browser");
local Du = _(Z(K, 0.5, jt, 0.9, St - jt - 0.02, { v = false, z = 5 }), Pm);
Om[64] = x;
Om[63] = { };
Om[63].Padding = L[15](Ju and 0.022 or 0.018, 0);
Om[63].SortOrder = N;
Om[63].HorizontalAlignment = i;
Om[64]("UIListLayout", Om[63], Du);
local hu = It.FontFace;
  local function su(Fu, am) local wm = _;
  local Cm = { };
  Cm.s = L[16](1, am);
  Cm.o = Fu;
  Cm.z = 6;
  local Fu = wm(Cm, Du);
  Fu:SetAttribute("ac", true);
  return Fu;
end;
  local function Fu(am, wm, Cm, vm, Rm, bm) return dt(Z(h, 1, 0.5, wm, 1, { o = am, z = 7 }), bm, vm, 0.84, 0.6, Cm, Rm);
end;
  local function am(wm, Cm, vm) local Rm = su(wm, Ju and 0.085 or 0.07);
  pt(Z(w, 0.02, 0.5, 0.64, 0.62, { o = 0, xa = Y, t = Cm, z = 6 }), Rm);
  return Fu(0, 0.3, "", zm, vm, Rm);
end;
Jt = su(9, 0);
Om[65] = L[10]("UIFlexItem", Jt);
Om[66] = L[11].UIFlexMode.Fill;
Om[65].FlexMode = Om[66];
Om[68] = _;
Om[67] = { };
Om[67].a = l;
Om[67].p = L[16](0.5, 0.5);
Om[67].z = 6;
local su = Om[68](Om[67], Jt);
  local function wm() local Cm = { };
  Cm[1] = su;
  Cm[2] =(L[14](1, 0, 0, Du.AbsoluteSize.Y * 0.095));
  Cm[1].Size = Cm[2];
end;
wm();
pu(Du:GetPropertyChangedSignal("AbsoluteSize"), wm);
b(su, 0.025);
  local function Cm(vm, Rm, bm, It, ht, wt) local yt = { };
  vm.Active = false;
  local it = ft(vm, Rm, Pu.Field);
  yt[6] = x;
  yt[2] = Z;
  yt[3] = w;
  yt[4] = bm;
  yt[5] = It;
  yt[1] = { };
  yt[1].bt = 1;
  yt[1].ff = hu;
  yt[1].ts = true;
  yt[1].tc = L[23];
  yt[1].PlaceholderText = ht;
  yt[1].PlaceholderColor3 = L[12](196, 190, 214);
  yt[1].t = "";
  yt[1].ClearTextOnFocus = false;
  yt[1].xa = Y;
  yt[1].z = it.l.ZIndex + 1;
  Rm =(yt[6]("TextBox", yt[2](yt[3], yt[4], 0.5, yt[5], 1, yt[1]), it.b));
  yt[8] = x;
  yt[7] = { };
  yt[7].PaddingTop = L[15](wt, 0);
  yt[7].PaddingBottom = L[15](wt, 0);
  yt[8]("UIPadding", yt[7], Rm);
  F(Rm, 1.2, 0.35);
  return Rm;
end;
  local function w(Y, F) local vm, Rm = Z(K, 0.5, Y, 0.92, 0.22), Wt;
  return Cm(vm, Rm, 0.05, 0.9, F, 0.21);
end;
  local function Y(F, vm, Rm, bm) local It, ft = Z(K, F, 0.73, 0.44, 0.22), Wt;
  return dt(It, ft, Rm, 0.86, 0.82, vm, bm);
end;
St = nm;
St.hint = R(mt.val:Clone(), Z(K, 0.5, 0.04, 0.9, 0.15, { rt = true, ts = true, xa = q }), Wt);
nm.hint0 = "<font color=\"#C8C2DC\">Sign in with your </font><font color=\"#FFFFFF\">TRINITY</font><font color=\"#C8C2DC\"> account</font>";
nm.hint.Text = nm.hint0;
local F = w(0.23, "Username or email");
local vm = w(0.48, "Password");
F.Text = U(Mu.u or "");
local Rm, bm, It = xu.sess and "" or U(Mu.p or ""), false, false;
  if Mu.p then
  Mu.p = nil;
  Bu(Mu);
end;
  local function ft() bm = true;
  local ht = vm;
  ht.Text = It and Rm or string.rep("*", #Rm);
  ht = vm;
  ht.CursorPosition = #Rm + 1;
  bm = false;
end;
ft();
  local function ht() local wt = { };
    pu(vm:GetPropertyChangedSignal("Text"), function() if bm then
    return;
  end;
  local bm = vm.Text;
    if It then
    Rm = bm;
    elseif #bm > #Rm then
    Rm ..= bm:sub(#Rm + 1);
    elseif #bm < #Rm then
    local yt = Rm;
    Rm = yt:sub(1, #bm);
  end;
    if not(It) then
    ft();
  end;
end);
local bm = vm;
wt[1] =(L[16](0.74, 1));
bm.Size = wt[1];
local bm;
  bm = dt(Z(h, 0.985, 0.5, 0.19, 0.78, { z = vm.ZIndex }), vm.Parent, em, 0.84, 0.6, "Show", function() It = not It;
  hm(bm, It and "Hide" or "Show", It and zm or em);
  ft();
end);
end;
ht();
  local function h(bm) local It = { };
    if not(wu) then
    return jm("This executor cannot send requests");
  end;
  local wt, yt;
    if bm then
    wt = { };
    wt.rt = Mu.rt;
    yt = wt;
    else
    local it = F.Text:match("^%s*(.-)%s*$");
      if it == "" then
      return jm("Enter your username or email");
    end;
      if Rm == "" then
      return jm("Enter your password");
    end;
    wt, Mu.u = { u = it, p = Rm }, it;
    yt = wt;
  end;
  It[1] =(iu());
  It[2] =(yu());
  It[3] =(math.floor(Wu() * 1000));
  It[4] = L[9].UserId;
  yt.hwid = It[1];
  yt.hw2 = It[2];
  yt.ts = It[3];
  yt.rid = It[4];
  local yu, iu = L[9].Name, gu.ChilliFinderEmbedded;
  local It =(if iu then
  not iu
  else
  "finder") or gu.ChilliHubSaeCleanup and "chilli" or gu.VenyxSAE and("Venyx"):lower() or "other";
  yt.rn = yu;
  yt.hb = It;
    if not bm then
    xu.acct = "Signing in...";
  end;
    task.spawn(function() local yu = pcall;
    local iu = wu;
    local wu = { };
    wu.Url = lu .. "joiner/login";
    wu.Method = "POST";
    wu.Headers = {["Content-Type"] = "text/plain" };
    wu.Body = cu(L[6]:JSONEncode(yt), Gu);
    local It, wt = yu(iu, wu);
    local wu = It and type(wt) == "table" and nu(wt.Body, Gu);
    xu.dirty = true;
      if not(wu) then
        if not(bm) then
        xu.acct = "Could not reach TRINITY, try again";
      end;
      return;
    end;
      if wu.rt == false then
      Mu.rt = nil;
      xu.who = nil;
      Bu(Mu);
    end;
      if wu.rt then
      wt = Mu;
      wt.rt = wu.rt;
      Bu(Mu);
    end;
      if not(bm) then
      Rm = "";
      ft();
    end;
      if not(wu.ok) then
      xu.acct = wu.error or "Sign in failed";
        if not(bm) then
        xu.who = nil;
      end;
      return;
    end;
    xu.who = wu.username;
      if not(wu.active) then
      It = wu.booking or { };
      xu.whoAt = os.clock() + math.clamp((It.startsInMs or 120000) / 1000 + 2, 5, 120);
        if xu.drawer == "sign" then
        xu.drawer = nil;
      end;
      xu.acct = It.state == "upcoming" and("Hi %s, your %s booking starts in %d min"):format(wu.username, It.plan or "",(It.startsInMs or 0) // 60000) or("Hi %s, TRINITY is unlocked"):format(wu.username);
      return;
    end;
    Lm();
    gu.ChilliFinderOwner = xu.me;
    xu.sess = { token = wu.token, secret = wu.secret, plan = wu.plan, delayMs = wu.delayMs, endTs = wu.endTs, username = wu.username };
    table.clear(xu.eggs);
    table.clear(xu.seen);
    xu.last = 0;
    xu.wsAt = 0;
    xu.acct = nil;
    xu.view = nil;
    xu.drawer = nil;
    Ou();
      if not(bm) then
      xu.auto = false;
        pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
      end);
    end;
  end);
end;
  pu(F.FocusLost, function(wu) if wu then
  vm:CaptureFocus();
end;
end);
  pu(vm.FocusLost, function(wu) if wu then
  h();
end;
end);
Y(0.26, "Sign In", Eu, h);
C(Y(0.74, "Sign Up", fm), "Sign Up", "Link copied, open TRINITY in your browser", "Open TRINITY in your browser");
  function nm.signFix() local wu = Wt;
  local yu = Vt(L[7].TouchEnabled and not L[7].KeyboardEnabled and 0.46 or 0.32);
  local iu, Ou, Bu, bm = F.Text, F, vm, "move";
      local It, wt = pcall(function() for yt, yt in ipairs(wu:GetChildren()) do
        if yt:IsA("TextLabel") then
        yt.Parent = yu;
      end;
    end;
    Wt = yu;
    nm.sib = yu;
    bm = "boxes";
    local yt, it, kt = w(0.23, xu.mask("Username or email")), xu.mask;
    kt, F = w(0.48, it("Password")), yt;
    vm = kt;
    it, yt = nm, F;
    yt.Text, it.user = iu, yt;
    bm = "wire";
    ht();
    ft();
      pu(F.FocusLost, function(w) if w then
      vm:CaptureFocus();
    end;
  end);
    pu(vm.FocusLost, function(w) if w then
    h();
  end;
end);
bm = "buttons";
Y(0.26, "Sign In", Eu, h);
C(Y(0.74, "Sign Up", fm), "Sign Up", "Link copied, open TRINITY in your browser", "Open TRINITY in your browser");
end);
  if not(It) then
    for w, w in ipairs(yu:GetChildren()) do
      if w:IsA("TextLabel") then
      w.Parent = wu;
    end;
  end;
  local w = nm;
  Wt = wu;
  nm.sib = wu;
  F, vm = Ou, Bu;
  w.user = Ou;
  pcall(yu.Destroy, yu);
  error("signFix " .. bm .. ": " .. tostring(wt), 0);
end;
xu.sgN, xu.sgOk, yu.Position = 0, true, wu.Position;
pcall(wu.Destroy, wu);
end;
  function xu.relogin() h(true);
end;
  if not(xu.sess) then
    if Mu.rt then
    task.defer(h, true);
    elseif Rm ~= "" then
    task.defer(h);
  end;
end;
Om[69] = { };
Om[69].info = { };
Om[71] = pt;
Om[70] = { };
Om[70].a = Vector2.zero;
Om[70].p = L[14]();
Om[70].s = L[16](1, 0.07);
Om[70].o = - 1;
Om[70].xa = q;
Om[70].t = "";
Om[70].z = 6;
Om[69].head = Om[71](Om[70], Du);
Lt = Om[69];
Lt.head:SetAttribute("ac", true);
Om[73] = R;
Om[74] = Gt();
Om[72] = { };
Om[72].a = Vector2.zero;
Om[72].p = L[14]();
Om[72].s = L[16](1, 0.2);
Om[72].o = 0;
Om[72].z = 6;
Om[72].v = true;
wm =(Om[73](Om[74], Om[72], Du));
wm:SetAttribute("ac", true);
r(L[16](0.31, 0.42), L[16](0.02, 0.06), wm);
jt = { "PLAN", "TIME LEFT", "ENDS AT", "FEED", "DELAY", "FINDER" };
  for h, w in ipairs(jt) do
  et, Wm, Jt = _({ o = h, z = 7 }, wm), mt.val:Clone(), { rt = true, ts = true, xa = q, z = 8 };
  Jt.t = "<font color=\"#C8C2DC\">" .. w .. "</font>";
  R(Wm, Z(K, 0.5, 0, 1, 0.38, Jt), et);
  Om[76] = R;
  Om[77] = mt.name:Clone();
  Om[75] = { };
  Om[75].ts = true;
  Om[75].tt = L[11].TextTruncate.None;
  Om[75].a = L[13](0.5, 1);
  Om[75].p = L[16](0.5, 1);
  Om[75].s = L[16](1, 0.58);
  Om[75].xa = q;
  Om[75].z = 8;
  Om[75].t = "";
  Kt =(Om[76](Om[77], Om[75], et));
  Lt.info[w] = { l = Kt, g = ju(Kt, o) };
end;
    local function h(w, C, q, Y, F) local r = am(w, C, function()
  end);
  local w = r.l;
  local C = x;
  local wu = { };
  wu.bt = 1;
  wu.a = w.AnchorPoint;
  wu.p = w.Position;
  wu.s = w.Size;
  wu.ff = hu;
  wu.ts = true;
  wu.tc = L[23];
  wu.TextTransparency = 1;
  wu.t = "";
  wu.PlaceholderText = "0-" .. q .. "s";
  wu.z = w.ZIndex + 1;
  local yu = C("TextBox", wu, w.Parent);
    pu(yu.Focused, function() yu.TextTransparency = 0;
    w.Visible = false;
  end);
    pu(yu.FocusLost, function() local C = { };
    local wu = yu.Text:lower():gsub("%s", "");
    local iu, Ou = wu:match("^(%d*%.?%d+)([sm]?)$");
    local Bu = wu == "off" and 0 or iu and H(iu) *(Ou == "m" and 60 or 1);
      if Bu then
      C[1] = Nu;
      C[2] = Y;
      C[3] =(L[22](L[20](Bu + 0.5), 0, q));
      C[1][C[2]] = C[3];
      Qu();
      dm();
      else
      jm(F);
    end;
    yu.Text = "";
    yu.TextTransparency = 1;
    w.Visible = true;
    xu.dirty = true;
  end);
  return r;
end;
Lt.age = h(3, "Max egg age for Auto Join", 300, "age", "Type seconds from 0 to 300, like 45 or 3m (0 = Off)");
Lt.night = h(4, "Skip joins before night", 60, "night", "Type seconds from 0 to 60, like 15 (0 = Off)");
  Lt.hold = am(5, "Wait if egg here matches filter", function() Nu.hold = not Nu.hold;
  Qu();
end);
Lt.rel =(if Ju then
not Ju
  else
    am(6, "Auto load after join", function() Nu.reload = not Nu.reload;
    Qu();
  end)) or nil;
    Lt.stl = am(7, "Skip stolen pets this cycle", function() Nu.stl = not Nu.stl;
    Qu();
    dm();
  end);
    Fu(2, 0.31, "Sign Out", Pu.Stop, function() Mu.rt = nil;
    Rm = "";
    ft();
    Vu("Signed out");
    xu.who = nil;
    xu.view = nil;
  end, su);
    Fu(3, 0.31, "Back", em, function() xu.view = nil;
  end, su);
  Om[79] = _;
  Om[78] = { };
  Om[78].s = L[16](1, 0.99);
  Om[78].o = 20;
  Om[78].z = 6;
  Om[78].v = false;
  local h = Om[79](Om[78], Du);
  h:SetAttribute("eg", true);
  local w = "";
  local C = Cm(Z(Vector2.zero, 0.005, 0, 0.6, 0.07), h, 0.06, 0.88, "Search eggs", 0.24);
  Om[81] = R;
  Om[82] = mt.val:Clone();
  Om[80] = { };
  Om[80].rt = true;
  Om[80].ts = true;
  Om[80].a = L[13](1, 0);
  Om[80].p = L[16](0.99, 0.012);
  Om[80].s = L[16](0.38, 0.048);
  Om[80].xa = L[11].TextXAlignment.Right;
  Om[80].z = 8;
  local q = Om[81](Om[82], Om[80], h);
    local function Y(F, r) local wu = _;
    local _ = { };
    _.p = L[16](0, F);
    _.s = L[16](1, r);
    _.z = 6;
    local F = wu(_, h);
    b(F, 0.014);
    return F;
  end;
  Om[85] = Y(0.085, 0.068);
  Om[86] = Y(0.9, 0.095);
  Om[84] = x;
  Om[83] = { };
  Om[83].bt = 1;
  Om[83].bs = 0;
  Om[83].p = L[16](0, 0.168);
  Om[83].s = L[16](1, 0.72);
  Om[83].ScrollBarThickness = 4;
  Om[83].ScrollBarImageColor3 = L[12](200, 190, 230);
  Om[83].CanvasSize = L[14]();
  Om[83].AutomaticCanvasSize = L[11].AutomaticSize.Y;
  Om[83].ScrollingDirection = L[11].ScrollingDirection.Y;
  Om[83].z = 7;
  local _, F, r = Om[85], Om[86], Om[84]("ScrollingFrame", Om[83], h);
  Om[88] = x;
  Om[87] = { };
  Om[87].SortOrder = N;
  Om[87].HorizontalAlignment = i;
  Om[87].CellPadding = L[17](6, 6);
  local h = Om[88]("UIGridLayout", Om[87], r);
  Om[90] = x;
  Om[89] = { };
  Om[89].PaddingTop = L[15](0, 4);
  Om[89].PaddingBottom = L[15](0, 6);
  Om[89].PaddingLeft = L[15](0, 4);
  Om[89].PaddingRight = L[15](0, 9);
  Om[90]("UIPadding", Om[89], r);
    local function i() local N = { };
    local wu = r.AbsoluteSize.X - 13;
      if wu > 40 then
      local yu = L[20]((wu - 18) / 4);
      N[1] = h;
      N[2] =(L[17](yu, L[20](yu * 1.02)));
      N[1].CellSize = N[2];
    end;
  end;
  pu(r:GetPropertyChangedSignal("AbsoluteSize"), i);
  local h, N, wu, yu, iu = { }, 0, false, { }, { { "All", 0 }, { "Divine", 10 }, { "Eternal", 9 }, { "Secret", 8 }, { "Picked", - 1 } };
    local function su() local Ou = { };
    local Bu = #(Nu.only or { });
    q.Text = Bu > 0 and "<font color=\"#7CF25A\">" .. Bu .. " picked</font>" or "<font color=\"#C8C2DC\">All eggs</font>";
      for q, Cm in ipairs(iu) do
      local vm, Rm = yu[q], N;
      Vm(vm, Rm == Cm[2] and fm or em);
    end;
      for q, Cm in ipairs(h) do
      Bu, q = Au;
        if Bu then
        local vm = Au;
        q = vm[Cm.n] == true;
        else
        q = Bu;
      end;
      local Bu, vm = Cm.b, N == 0 or N == - 1 and q;
      local Rm =(vm or Cm.r == N) and(w == "" or Cm.l:find(w, 1, true) ~= nil);
      Bu.Visible = Rm;
      Ou[1] = Cm.st;
      Ou[2] = Cm.st;
      Ou[3] = Cm.st;
      Ou[4] = q and L[12](255, 204, 64) or Cm.c;
      Ou[5] = q and 2.5 or 1.5;
      Ou[6] = q and 0 or 0.6;
      Ou[1].Color = Ou[4];
      Ou[2].Thickness = Ou[5];
      Ou[3].Transparency = Ou[6];
      Ou[7] = Cm.b;
      Ou[8] = Cm.dot;
      Ou[9] = q and L[12](48, 38, 22) or L[12](24, 21, 34);
      Ou[10] = q == true;
      Ou[7].BackgroundColor3 = Ou[9];
      Ou[8].Visible = Ou[10];
    end;
  end;
    for q, Ou in ipairs(iu) do
      yu[q] = Fu(q, 0.18, Ou[1], em, function() N = Ou[2];
      su();
      r.CanvasPosition = Vector2.zero;
    end, _);
    Om[91] = yu[q].l;
    Om[92] =(L[16](0.86, 0.58));
    Om[91].Size = Om[92];
  end;
    pu(C:GetPropertyChangedSignal("Text"), function() w = C.Text:lower():gsub("^%s+", ""):gsub("%s+$", "");
    su();
    r.CanvasPosition = Vector2.zero;
  end);
    local function w() return type(Nu.only) == "table" and Nu.only or { };
  end;
    local function C(q) Nu.only = q;
    Jm();
    Qu();
    dm();
    su();
  end;
    local function q() local yu = { };
      if wu then
      return;
    end;
    wu = true;
    local wu = { };
      pcall(function() local iu = { };
        for Qu, Ou in next, require(L[3].Data.Assets).Directory, nil do
        Qu = type(Ou) == "table" and Ou.Rarity;
        local Bu = Qu and H(Qu.Order or Qu.Index or Qu.Rank);
          if Ou.DisplayName then
            if Bu then
              if Bu >= 8 then
                if not(iu[Ou.DisplayName]) then
                iu[Ou.DisplayName] = true;
                wu[#wu + 1] = { n = Ou.DisplayName, r = Bu, rn = U(Qu.DisplayName or Qu._id or ""), v = H(Ou.EarningRate) or 0 };
              end;
            end;
          end;
        end;
      end;
    end);
      table.sort(wu, function(iu, Qu) if iu.r ~= Qu.r then
      return iu.r > Qu.r;
    end;
    return iu.v > Qu.v;
  end);
    for iu, Qu in ipairs(wu) do
    local wu = Hu(Qu.n);
    local Ou = x;
    local Bu = { };
    Bu.t = "";
    Bu.AutoButtonColor = false;
    Bu.bc = L[12](24, 21, 34);
    Bu.bt = 0.05;
    Bu.o = iu;
    Bu.z = 8;
    local Jm, Cm = wu, Ou("TextButton", Bu, r);
    P(Cm, 0.12);
    yu[2] = x;
    yu[3] = Q;
    yu[1] = { };
    yu[1].ApplyStrokeMode = L[11].ApplyStrokeMode.Border;
    iu =(yu[2](yu[3], yu[1], Cm));
    yu[7] = x;
    yu[5] = Z;
    yu[6] = K;
    yu[4] = { };
    yu[4].bt = 1;
    yu[4].Image = Jm.icon;
    yu[4].ScaleType = L[11].ScaleType.Fit;
    yu[4].z = 9;
    yu[7]("ImageLabel", yu[5](yu[6], 0.5, 0.05, 0.72, 0.54, yu[4]), Cm);
    yu[11] = x;
    yu[9] = Z;
    yu[10] = K;
    yu[8] = { };
    yu[8].bt = 1;
    yu[8].ff = hu;
    yu[8].t = Qu.n;
    yu[8].ts = true;
    yu[8].tc = L[23];
    yu[8].TextStrokeTransparency = 0.35;
    yu[8].z = 9;
    local r = yu[11]("TextLabel", yu[9](yu[10], 0.5, 0.61, 0.92, 0.19, yu[8]), Cm);
    yu[13] = x;
    yu[14] = o;
    yu[12] = { };
    yu[12].r = 90;
    yu[12].Color = Jm.grad and Qu.r ~= 8 and Jm.grad.Color or L[18](Qu.r == 8 and L[12](225, 230, 240) or Jm.color);
    yu[13](yu[14], yu[12], r);
    yu[16] = R;
    yu[17] = r:Clone();
    yu[15] = { };
    yu[15].t = Qu.rn:upper();
    yu[15].p = L[16](0.5, 0.82);
    yu[15].s = L[16](0.66, 0.12);
    yu[15].TextStrokeTransparency = 0.6;
    yu[16](yu[17], yu[15], Cm);
    yu[19] = B;
    yu[18] = { };
    yu[18].bc = L[23];
    yu[18].a = L[13](1, 0);
    yu[18].p = L[16](0.95, 0.05);
    yu[18].s = L[16](0.2, 0.2);
    yu[18].z = 10;
    yu[18].v = false;
    r =(yu[19](yu[18], Cm));
    P(r, 1);
    L[10](E, r);
    yu[21] = x;
    yu[22] = o;
    yu[20] = { };
    yu[20].r = 90;
    yu[20].Color = L[18](L[12](255, 222, 90), L[12](255, 150, 20));
    yu[21](yu[22], yu[20], r);
    yu[24] = x;
    yu[25] = Q;
    yu[23] = { };
    yu[23].Thickness = 1.5;
    yu[23].Color = L[12](70, 40, 0);
    yu[24](yu[25], yu[23], r);
    local hu = { { 0.36, 0.58, 0.3, 45 }, { 0.58, 0.48, 0.56, - 50 } };
      for wu, wu in ipairs(hu) do
      yu[33] = P;
      yu[32] = B;
      yu[27] = Z;
      yu[28] = l;
      yu[29] = wu[1];
      yu[30] = wu[2];
      yu[31] = wu[3];
      yu[26] = { };
      yu[26].bs = 0;
      yu[26].bc = L[23];
      yu[26].r = wu[4];
      yu[26].z = 11;
      yu[33](yu[32](yu[27](yu[28], yu[29], yu[30], yu[31], 0.14, yu[26]), r), 1);
    end;
    h[#h + 1] = { b = Cm, st = iu, dot = r, n = Qu.n, l = Qu.n:lower(), r = Qu.r, c = Jm.color };
      km(Cm, function() local r, hu = w(), Qu.n;
      local wu = table.find(r, hu);
        if wu then
        table.remove(r, wu);
        else
        r[#r + 1] = hu;
      end;
      C(r);
    end);
  end;
  i();
end;
  Fu(1, 0.3, "Select all", zm, function() local i = w();
    for w, w in ipairs(h) do
      if w.b.Visible then
        if not(table.find(i, w.n)) then
        i[#i + 1] = w.n;
      end;
    end;
  end;
  C(i);
end, F);
  Fu(2, 0.3, "Clear", em, function() C({ });
end, F);
  Fu(3, 0.3, "Done", Eu, function() xu.view = "ac";
end, F);
  Lt.only = am(2, "Only these eggs", function() q();
  N = 0;
  su();
  xu.view = "eg";
end);
  local function h(w) xu.drawer = xu.drawer ~= w and w or nil;
  xu.view = nil;
end;
  local function w() if Zu() then
  xu.drawer, xu.view = nil, xu.view ~= "ac" and "ac" or nil;
  else
  h("sign");
end;
end;
nm.acctF = w;
  for i, C in next, Dt, nil do
  ym(C);
    km(C.b, i == "acct" and w or function() h(i);
  end);
end;
  if at then
  Y = Gm(at.b:Clone());
  Wm = Y.b;
  Om[93] =(L[16](0.1, 0.5));
  Om[94] =(L[16](0.665, 0.5));
  Wm.Size = Om[93];
  Wm.Position = Om[94];
  Om[95] =(ju(Wm, E) or L[10](E, Wm));
  Om[95].AspectRatio = 1;
  Y.l.Visible = false;
  Jt = x("ImageLabel", Z(l, 0.5, 0.5, 0.74, 0.74, { bt = 1, Image = "rbxasset://textures/ui/Settings/MenuBarIcons/GameSettingsTab.png", z = Y.l.ZIndex + 1 }), Wm);
  L[10](E, Jt);
  _ = { { - 2, 0 }, { 2, 0 }, { 0, - 2 }, { 0, 2 }, { - 1.5, - 1.5 }, { 1.5, 1.5 }, { - 1.5, 1.5 }, { 1.5, - 1.5 } };
    for h, h in ipairs(_) do
    et, jt = Jt:Clone(), { ImageColor3 = j, z = Jt.ZIndex - 1 };
    Om[96] =(L[14](0.5, h[1], 0.5, h[2]));
    jt.p = Om[96];
    R(et, jt, Wm);
  end;
  Vm(Y, zm);
  ym(Y);
  km(Wm, w);
  Wm.Parent = at.b.Parent;
  nm.gear = Y;
end;
et = Vt(0.1);
b(et, 0.02);
nm.rb = { };
  for h = 1, 5, 1 do
    nm.rb[h] = dt({ a = l, o = h, v = false }, et, nil, 0.9, 0.6, nil, function() xu.askRoom(h);
  end);
end;
Kt, F, Y = nm, nm, et.Size.Y.Scale + Tt;
Kt.rs = et;
F.rsH = Y;
Om[98] = B;
Om[97] = { };
Om[97].bc = j;
Om[97].bt = 0.45;
Om[97].bs = 0;
Om[97].a = L[13](0.5, 1);
Om[97].p = L[16](0.5, 1);
Om[97].s = L[16](1, 1.14);
Om[97].Active = true;
Om[97].v = false;
Om[97].z = 50;
Tt =(Om[98](Om[97], Pm));
Om[103] = R;
Om[104] = Vt(0.3);
Om[100] = Z;
Om[101] = l;
Om[102] = 0.3 * Xt;
Om[99] = { };
Om[99].v = true;
Om[99].bc = L[12](30, 28, 42);
Om[99].bt = 0;
local h = Om[103](Om[104], Om[100](Om[101], 0.5, 0.54, 0.84, Om[102], Om[99]), Tt);
  local function i(C, N) return R(lt:Clone(), Z(K, 0.5, C, 0.9, N, { TextWrapped = true, t = "" }), h);
end;
jt, wm, mt, et = nm, nm, i(0.1, 0.24), i(0.36, 0.28);
jt.askT = mt;
wm.askB = et;
  local function K(C, N, q, Y) return dt(Z(l, C, 0.8, 0.42, 0.26), h, q, 0.88, 0.6, N, Y);
end;
gt = nm;
  gt.askC = K(0.27, "Cancel", em, function() xu.ask = nil;
end);
St = nm;
  St.askS = K(0.73, "Switch", Eu, function() local h = xu.ask;
  xu.ask = nil;
    if h then
    xu.setRoom(h);
  end;
end);
gt, Wm, jt, Kt, _, et, i, K, Jt = nm, nm, nm, nm, nm, nm, nm, nm, nm;
nm.ask = Tt;
gt.B = Dt;
Wm.V = Lt;
jt.ov = Du;
Kt.stat = lt;
_.scroll = Nm;
et.title = ut;
i.autoB = at;
K.pk = zt;
Jt.sib = Wt;
Nm, i, zt = nm, nm, Bm.Position;
Nm.panel = Pm;
i.home = zt;
xu.tx = { };
xu.txOn = nil;
xu.sgOk = nil;
  for K, K in ipairs(Pm:GetDescendants()) do
    if K:IsA("TextLabel") or K:IsA("TextButton") then
      if K.Text ~= "" then
      xu.tx[K] = { K.Text, K.Visible, K.TextTransparency };
    end;
  end;
end;
Pm.Position = nm.home;
  for K, K in ipairs(Pm:GetDescendants()) do
    if K:IsA(Q) then
      if not(K:GetAttribute("own")) then
        zt, Bm = pcall(function() return K.StrokeSizingMode;
      end);
        if zt then
          if Bm ~= L[11].StrokeSizingMode.ScaledSize then
          cm[K] = K.Thickness / Zm;
        end;
        else
        cm[K] = K.Thickness / Zm;
      end;
    end;
  end;
end;
  if Ju then
  nm.cS = { };
  Tt, Jt = ipairs, I[118](Fm:GetDescendants());
    for K, K in Tt(I:Vy(Jt)) do
      if K:IsA(Q) then
      cm[K] = nil;
      nm.cS[#nm.cS + 1] = K;
    end;
  end;
end;
lm(Pm);
rm = rm:Clone();
_m:Destroy();
local K = sm.ActivePets;
local h = L[10]("ScreenGui");
h.Name, h.Archivable, h.ResetOnSpawn, h.IgnoreGuiInset, h.ZIndexBehavior, h.DisplayOrder = pm(), false, false, K.IgnoreGuiInset, K.ZIndexBehavior, K.DisplayOrder;
h.Enabled = false;
  pcall(function() h.ScreenInsets = K.ScreenInsets;
end);
nm.gui = h;
gu.ChilliFinderGui = h;
Pm.Parent = h;
h.Parent = qm;
Lt = D[20];
  if Lt then
  ut = D[20];
    if ut.langRoot then
    w = D[20];
    w.langRoot(h);
  end;
end;
pu(Pm:GetPropertyChangedSignal("AbsoluteSize"), tm);
Kt, ut, mt = ipairs, { }, sm.ActivePets;
I:ly(ut, 0, mt, sm.Growing);
  for K, K in Kt(ut) do
    if K then
      pu(K:GetPropertyChangedSignal("Enabled"), function() if K.Enabled then
        if Um then
        om(true);
      end;
    end;
  end);
end;
end;
return true;
end;
  local function K(h) local w = { };
    if type(h) == "table" then
      if h.rooms ~= nil then
      w[1] = xu;
      w[2] = xu;
      w[3] = xu;
      w[4] = h.rooms or nil;
      w[5] = h.room;
      w[6] = L[19]() +(H(h.roomNext) or 0) / 1000;
      w[1].rooms = w[4];
      w[2].room = w[5];
      w[3].roomAt = w[6];
      xu.dirty = true;
    end;
  end;
end;
  xu.setRoom = function(h) if h == xu.room then
  return;
  elseif not(xu.sess) then
  return;
end;
local w = xu.sess;
  task.spawn(function() local i, C = pcall(L[1].HttpGet, L[1], lu .. "joiner/room?s=" .. w.token .. "&r=" .. h);
  local N = i and nu(C, w.secret, true);
    if not(N) then
    return jm("Could not change room, try again");
  end;
  K(N);
    if not(N.ok) then
    xu.ask = h;
    return;
  end;
  table.clear(xu.eggs);
  table.clear(xu.seen);
  xu.roomNew = true;
  fu(N.eggs);
  dm();
  um();
end);
end;
  xu.askRoom = function(h) if h ~= xu.room then
  xu.ask = h;
end;
end;
  local function h(w) local i = nm;
    for C, C in ipairs(i.cards) do
    C.f.Size = mu(C.f.Size.X, w);
  end;
end;
  local function w(i, C) hm(i, C and "ON" or "OFF", C and Eu or em);
end;
  xu.fakeG = function() local i = L[19]();
    if i <(xu.fgAt or 0) then
    return xu.fgV;
  end;
  xu.fgAt = i + 5;
    for i in next, gu, nil do
      if type(i) == "string" then
        if i:find("^__ChilliV%d") then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliOrigQueue" then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliOnTpHooked" then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliBootQueuedSession" then
        xu.fgV = true;
        return true;
      end;
    end;
  end;
  return xu.fgV;
end;
  xu.guard = function() local i, C = L[19](), nm.gui;
    if C then
      if getconnections then
        if i <(xu.gdAt or 0) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  xu.gdAt = i + 0.2;
  local N, q = au.own, false;
    local function Y(E) local _, Z = pcall(getconnections, E);
      if _ then
        for _, _ in ipairs(Z) do
        E = _.Function;
          if E then
            if not(N[E]) then
            q = true;
            pcall(_.Disable, _);
          end;
        end;
      end;
    end;
  end;
    local function E(_) q = false;
    Y(_.Changed);
    Y(_.AncestryChanged);
    Y(_.ChildAdded);
      for Z, Z in ipairs(xu.gdP) do
      local F, b = pcall(_.GetPropertyChangedSignal, _, Z);
        if F then
        Y(b);
      end;
    end;
    _ = q;
    return _;
  end;
  local q, _, Z = xu.gdL or { }, xu.gdH;
    if _ then
    Z = _;
    else
    local F, b = setmetatable, { __mode = "k" };
    Z = F({ }, b);
  end;
  xu.gdL = q;
  xu.gdH = Z;
    if xu.gdOn ~= C then
    xu.gdOn = C;
      pu(C.DescendantAdded, function(Z) xu.gdL[#xu.gdL + 1] = Z;
        if xu.junk(Z) then
        task.defer(pcall, Z.Destroy, Z);
      end;
    end);
      for Z, Z in ipairs(C:GetDescendants()) do
        if xu.junk(Z) then
        pcall(Z.Destroy, Z);
      end;
    end;
    q = nm.title;
      while q and q ~= C do
      xu.gdH[q] = true;
      q = q.Parent;
    end;
    local Z, F, b, r = ipairs, { }, nm.sib, nm.hint;
    I:ly(F, 0, b, r, nm.user);
      for b, b in Z(F) do
      xu.gdH[b] = true;
    end;
  end;
  Y(C.DescendantAdded);
  Y(C.ChildAdded);
  Y(C.DescendantRemoving);
  Y(C.AncestryChanged);
  Y(C:GetPropertyChangedSignal("Enabled"));
    if #xu.gdL == 0 and i >=(xu.gdW or 0) then
    xu.gdW = i + 30;
      for i, i in ipairs(C:GetDescendants()) do
        if i:IsA("GuiObject") then
        xu.gdL[#xu.gdL + 1] = i;
      end;
    end;
  end;
    for i in next, xu.gdH, nil do
      if i.Parent then
      E(i);
      else
      xu.gdH[i] = nil;
    end;
  end;
    for i = 1, 10, 1 do
    _ = table.remove(xu.gdL);
      if not _ then
      break;
    end;
      if xu.junk(_) then
      pcall(_.Destroy, _);
      elseif _.Parent then
        if E(_) then
        xu.gdH[_] = true;
      end;
    end;
  end;
    if nm.title then
    E, q = ipairs, nm.title;
      for i, i in E(q:GetChildren()) do
        if i:IsA("GuiObject") then
        pcall(i.Destroy, i);
      end;
    end;
  end;
  C = gu.__ChilliV5State;
    if type(C) == "table" then
      for i, q in next, C, nil do
        if type(q) == "function" then
          if not(N[q]) then
          C[i] = xu.nop;
        end;
      end;
    end;
  end;
end;
Tu = D[20];
  if Tu then
  Ym = D[20];
  Ym.fakeG = xu.fakeG;
end;
  xu.fbFix = function(i, C) local N, q = ipairs, { i:GetPropertyChangedSignal("Visible"), i:GetPropertyChangedSignal("Parent"), i.Changed, i.AncestryChanged };
    for Y, Y in N(q) do
    local N, q = pcall(getconnections, Y);
      if N then
        for N, N in ipairs(q) do
          if N.Enabled then
            if N.Function then
              if not(au.own[N.Function]) then
              pcall(N.Disable, N);
            end;
          end;
        end;
      end;
    end;
  end;
    for N, N in ipairs(C:GetChildren()) do
      if N ~= i then
        if N.Name:find("^ChilliFinder") then
        N:Destroy();
      end;
    end;
  end;
  C = gethui and gethui();
    if C then
      for i, i in ipairs(C:GetChildren()) do
        if i.Name:find("^ChilliGV") then
        i:Destroy();
      end;
    end;
  end;
end;
  xu.junk = function(i) return i.Name:sub(1, 6) == "Chilli";
end;
xu.gdP = { "Text", "ContentText", "TextTransparency", "Visible", "TextColor3", "Size", "Position", "ImageTransparency", "BackgroundTransparency" };
  xu.nop = function()
end;
  xu.reclaim = function() if not(xu.gdT) then
  xu.gdT = true;
      task.spawn(function() while true do
      local i = Su and xu.fakeV;
        if not i then
        break;
      end;
      pcall(xu.guard);
      pcall(xu.reclaim);
      task.wait(0.2);
    end;
    xu.gdT = nil;
  end);
end;
xu.sw = xu.sw or { };
  if nm.panel then
    if not(nm.panel.Visible) then
    nm.panel.Visible = true;
  end;
end;
local i, C = pairs, xu.tx or { };
  for N, q in i(C) do
  local Y = N.Parent;
    if Y then
    local E, _ = xu.mask(q[1]), xu.sw[N];
      if _ then
        if _.Parent ~= Y then
        pcall(_.Destroy, _);
        xu.sw[N] = nil;
        N.Text = "";
        _ = nil;
        else
      end;
      else
    end;
      if _ then
      else
      N.RichText = true;
        if xu.txOn then
          if N.Text ~= E then
          local Z = N:Clone();
          Z.Name = "t" .. math.random(1000000000);
          Z.RichText = true;
          Z.Text = E;
          Z.Visible = true;
          Z.TextTransparency = 0;
            for F, F in ipairs(Z:GetChildren()) do
              if F:IsA("UIStroke") then
              F.Enabled = true;
            end;
          end;
            for F, F in ipairs(N:GetChildren()) do
              if F:IsA("UIStroke") then
              F.Enabled = false;
            end;
          end;
          Z.Parent, xu.sw[N] = Y, Z;
          _ = Z;
          else
            if N.Text ~= E then
            N.Text = E;
          end;
        end;
        else
          if N.Text ~= E then
          N.Text = E;
        end;
      end;
        if not(xu.txOn) then
        N.Visible = q[2];
      end;
        if N.TextTransparency ~= q[3] then
        N.TextTransparency = q[3];
      end;
    end;
      if _ then
        if _.Text ~= E then
        _.Text = E;
      end;
      local q = N ~= nm.stat or N.Visible;
        if _.Visible ~= q then
        _.Visible = q;
      end;
        if _.TextTransparency ~= 0 then
        _.TextTransparency = 0;
      end;
        if N.TextTransparency ~= 1 then
        N.TextTransparency = 1;
      end;
    end;
  end;
end;
C, i = nm.B.acct, os.clock();
C.par = C.par or C.b.Parent;
local N, q = xu.txOn;
  if N then
  local Y = C.b.Visible;
  q = if Y then
  C.b.Parent ~= C.par
  else
  not Y;
  else
  q = N;
end;
  if q and i >=(C.at or 0) then
  local Y, E = C.b, C.b:Clone();
    for _, Z in pairs(C) do
      if typeof(Z) == "Instance" then
        if Z ~= Y then
          if Z ~= C.par then
          N = E:FindFirstChild(Z.Name, true);
          C[_], xu.tx[Z] = N, nil;
            if N then
              if N:IsA("TextLabel") then
              N.RichText = true;
            end;
          end;
        end;
      end;
    end;
  end;
  E.Name, E.Visible, C.b, C.at = "b" .. math.random(1000000000), true, E, i + 1;
  E.Parent = C.par;
  km(E, nm.acctF);
  pcall(Y.Destroy, Y);
end;
  if not(C.b.Visible) then
  C.b.Visible = true;
end;
  if xu.drawer == "sign" then
  q, N = ipairs, nm;
  C = I[118](N.sib:GetDescendants());
    for Y, E in q(I:Vy(C)) do
      if E:IsA("TextBox") then
      Y = E;
        while true do
        local q = Y and Y ~= nm.sib;
          if not q then
          break;
        end;
          if Y:IsA("GuiObject") then
            if not(Y.Visible) then
            Y.Visible = true;
          end;
        end;
          if Y:IsA("TextBox") then
            if Y.TextTransparency > 0 then
            Y.TextTransparency = 0;
          end;
        end;
        Y = Y.Parent;
      end;
    end;
  end;
end;
N = xu.sgOk;
C = if N then
xu.drawer == "sign" and not nm.sib.Visible
  else
  not N;
    if C then
      if i >=(xu.sgAt or 0) then
        if(xu.sgN or 0) < 3 then
        xu.sgAt, xu.sgN = i + 2,(xu.sgN or 0) + 1;
        nm.signFix();
      end;
    end;
  end;
  xu.txOn = true;
end;
  local function i() local C = { };
    if not(nm.panel) then
    return;
  end;
  local N = nm.title and nm.title.ContentText;
    if not(xu.fakeV) then
    local q = nm.vip;
    local Y, E =(if q then
    not q
    else
    N) and N ~= "" and N ~= "TRINITY Finder";
      if Y then
      E = Y;
      else
      q = D[20];
        if q then
        local Y = D[20];
        E = Y.fake;
        else
        E = q;
      end;
    end;
      if E then
      xu.fakeV = true;
      elseif xu.fakeG() then
      xu.fakeV = true;
    end;
  end;
    if xu.fakeV then
    local q, Y = pcall(xu.reclaim);
      if not(q) then
      xu.rcE = Y;
    end;
  end;
  N = _u();
  local q, Y = N and(Ru()), Zu();
  local E = Y and xu.view or nil;
  local _ = not E;
  local Z =(if E then
  _
  else
  xu.drawer ~=(Y and "sign")) and xu.drawer or nil;
  local F, b, r, Du = Z == "rar", nm.geo, nm.B, nm.V;
  local Ju = L[19]();
  nm.ov.Visible, nm.scroll.Visible, nm.sib.Visible, nm.pk.Visible, nm.stat.Visible = E ~= nil, E == nil, Z == "sign", F, Z == nil and _;
    if Z == "sign" then
    local Tu = Ju - xu.msgAt < 6 and xu.msg ~= "" and xu.msg or xu.acct;
    Km(nm.hint, Tu and "<font color=\"#FFD24A\">" .. Tu:gsub("[<>&]", ""):gsub("chillihub%.pro", "<font color=\"#FFFFFF\">TRINITY</font>") .. "</font>" or nm.hint0);
  end;
  local Tu = nm;
    for hu, wu in pairs(Tu.sl) do
    wu.f.Visible = Z == hu;
      if Z == hu then
      wu.sync();
    end;
  end;
    if F then
    local hu, wu = L[21](8, L[20](nm.pk.AbsoluteSize.Y * 0.4)), nm;
      for yu, yu in ipairs(wu.opts) do
      yu.tc.MaxTextSize = hu;
      Vm(yu, yu.v == Nu.rar and Eu or zm);
    end;
  end;
  Tu = N and U(xu.sess.plan or "") or false;
    if nm.vip ~= Tu then
    nm.vip = Tu;
      if nm.hg then
      nm.hg.Color = Tu and Pu.HeadVip or Pu.Head;
    end;
    Vm(nm.hp, Tu and Pu.HudVip or Pu.Hud);
    local hu = nm.title;
      if hu then
      local wu, yu, iu = ju(hu, o), ju(hu, Q), nm;
      iu.t0 = iu.t0 or { f = hu.FontFace, c = hu.TextColor3, p = hu.Position, s = yu and yu.Color };
      Km(hu, "TRINITY Finder");
      C[1] = nm.t0.p;
      C[2] = Tu and Font.new("rbxasset://fonts/families/GothamSSm.json", L[11].FontWeight.Heavy) or nm.t0.f;
      C[3] = Tu and L[23] or nm.t0.c;
      hu.Position = C[1];
      hu.FontFace = C[2];
      hu.TextColor3 = C[3];
        if wu then
        wu.Enabled = not Tu;
      end;
        if yu then
        yu.Color = Tu and j or nm.t0.s;
      end;
    end;
  end;
    if nm.foot.Visible == Y then
    nm.foot.Visible, b.bottom = not Y, Y and b.bFull or b.bFoot;
    h(Y and b.cFull or 0.2);
  end;
  Tu = N and xu.rooms ~= nil;
  local j = Tu and nm.rsH or 0;
    if nm.hr ~= Tu then
    nm.hr = Tu;
    local hu = L[16](0.5, b.st + j);
    nm.stat.Position, nm.sib.Position, nm.pk.Position = hu, hu, hu;
    local wu = nm;
      for yu, yu in pairs(wu.sl) do
      yu.f.Position = hu;
    end;
      if Y then
      h(b.cFull *(b.bottom - b.top) /(b.bottom - b.top - j));
    end;
  end;
  nm.rs.Visible = Tu and _;
    if Tu then
    local h, hu = #xu.rooms, nm;
      for wu, yu in ipairs(hu.rb) do
      _ = xu.rooms[wu];
      yu.b.Visible = _ ~= nil;
        if _ then
        C[4] = yu.b;
        C[5] =(L[16]((0.94 - 0.02 *(h - 1)) / h, 0.72));
        C[4].Size = C[5];
        hm(yu,("Room %d: %d %s"):format(wu, _, _ == 1 and "user" or "users"), wu == xu.room and Eu or zm);
      end;
    end;
    else
    xu.ask = nil;
  end;
  nm.ask.Visible = xu.ask ~= nil;
    if xu.ask then
    Tu = math.ceil((xu.roomAt or 0) - Ju);
    Km(nm.askT, Tu > 0 and "Switch cooldown" or("Switch to Room %d?"):format(xu.ask));
    Km(nm.askB, Tu > 0 and("You can switch again in %d:%02d."):format(Tu // 60, Tu % 60) or "You can only join new eggs after switching.\10Switch cooldown: 2 min.");
    Km(nm.askC.l, Tu > 0 and "OK" or "Cancel");
    C[6] = nm.askC.b;
    C[7] = nm.askS.b;
    C[8] =(L[16](Tu > 0 and 0.5 or 0.27, 0.8));
    C[9] = Tu <= 0;
    C[6].Position = C[8];
    C[7].Visible = C[9];
  end;
  Tu = Z and(Z == "sign" and nm.sib or nm.pk).Size.Y.Scale or 0;
  _ = Tu > 0 and b.st + j + Tu + b.gap or b.top + j;
  j = mu(b.sx, b.bottom - _);
    if nm.scroll.Size ~= j then
    nm.scroll.Size, nm.scroll.Position = j, mu(b.px, _ +(b.bottom - _) * b.aY);
  end;
  _, b = ipairs, nm.ov;
    for h, h in _(b:GetChildren()) do
      if h:IsA("GuiObject") then
      h.Visible = E ~= nil and h:GetAttribute(E) == true;
    end;
  end;
  Km(r.force.Cap, "FORCE JOIN");
  _, Tu, j = r.force, tu(Nu.gap), Z == "force" and fm or Nu.gap > 0 and Eu;
  hm(_, Tu, j or em);
  Km(r.min.Cap, "MIN VALUE");
  hm(r.min, Yu(Nu.min), Z == "min" and fm or zm);
  Km(r.rar.Cap, "RARITY");
  hm(r.rar, Cu[table.find(vu, Nu.rar) or 1][1], F and fm or zm);
  _ = N and xu.sess.endTs / 1000 - Wu() or 0;
  Km(r.acct.Cap, N and U(xu.sess.plan):upper() or "ACCOUNT");
  F, Tu = r.acct, N and("%dh%02dm"):format(_ // 3600, _ % 3600 // 60) or Y and "No plan";
  hm(F, Tu or Z == "sign" and "Hide" or "Sign In",(Z == "sign" or E) and em or fm);
    if nm.autoB then
    hm(nm.autoB, xu.auto and "AUTO ON" or "AUTO OFF", xu.auto and Eu or em);
  end;
  Vm(nm.gear,(E == "ac" or Z == "sign") and Eu or zm);
  Y = nm.stat;
  Z = Dm and("%s %s  |  try %d  |  %ds%s"):format(Dm.force and "Force joining" or "Joining", Dm.e.name, Dm.tries, L[21](0, Dm.stop - Ju), Dm.why ~= "" and "  |  " .. Dm.why or "") or Ju - xu.msgAt < 6 and xu.msg ~= "" and xu.msg;
  b, Ju = Z or(if N then
  not N
  else
  xu.acct or(#xu.top > 0 and "Top 5 recent eggs" or "No big eggs right now") .. "  |  Book at TRINITY") or(if q then
  not q
  else
  "Paused: Finder runs in another script") or xu.auto and gm() and "Auto waits: night is close" or xu.auto and Nu.hold and xu.hold and "Auto waits: an egg here matches your filter" or xu.newWait and "Waiting for new eggs to join";
    if b then
    Ju = b;
    else
    F, Tu, j = xu.ws and "Live" or "Connecting", #xu.top, xu.auto and(#(xu.pick or { }) > 0 and "  |  Auto joining" or "  |  Auto waits");
    Ju =("%s  |  %d eggs%s"):format(F, Tu, j or "");
  end;
  Km(Y, Ju);
    if nm.lb then
    nm.lb.b.Visible = N == true;
    Km(nm.lb.l,({[0] = "Matching Eggs", "Top Value", "Newest" })[Nu.list]);
  end;
    if nm.bl then
    nm.bl.b.Visible = N == true;
  end;
  C[10] = nm.stat;
  C[11] = Dm and L[12](255, 196, 77) or L[23];
  C[10].TextColor3 = C[11];
    if E == "ac" then
    F = N and xu.sess or { username = xu.who, endTs = Wu() * 1000 };
    Km(Du.head, "Signed in as " .. U(F.username or "?"));
    j =(L[21](0, L[20](F.endTs / 1000 - Wu())));
    _ =(L[12](255, 120, 110));
    Z =(L[12](255, 200, 80));
    Y =(L[12](124, 242, 90));
      local function h(mu, hu, wu) local yu = { };
      local iu = Du.info[mu];
      Km(iu.l, hu);
      yu[1] = iu.g;
      yu[2] =(L[18](wu));
      yu[1].Color = yu[2];
      iu.g.Rotation = 90;
    end;
    h("PLAN", N and U(F.plan or "?"):upper() or "NONE", N and L[12](255, 214, 90) or _);
    Tu = not N;
    h("TIME LEFT",(if N then
    Tu
    else
    "-") or j >= 3600 and("%dh %02dm"):format(j // 3600, j % 3600 // 60) or("%dm %02ds"):format(j // 60, j % 60), j < 600 and _ or L[23]);
    h("ENDS AT", N and os.date("%H:%M", L[20](F.endTs / 1000)) or "-", L[23]);
    h("FEED",(if N then
    Tu
    else
    "Off") or xu.ws and "Live" or "Polling", xu.ws and Y or Z);
    h("DELAY",(if N then
    Tu
    else
    "-") or(F.delayMs or 0) > 0 and "+" .. F.delayMs / 1000 .. "s" or "Instant",(F.delayMs or 0) > 0 and Z or Y);
    h("FINDER",(if N then
    Tu
    else
    "-") or q and "Here" or "Other", q and Y or _);
    h = #(Nu.only or { });
    hm(Du.only, h > 0 and h ..(h == 1 and " egg" or " eggs") or "All", h > 0 and fm or zm);
    w(Du.hold, Nu.hold);
    Ju, h = Du.age, Nu.age > 0 and(Nu.age < 60 and Nu.age .. "s" or Nu.age // 60 .. "m" ..(Nu.age % 60 > 0 and " " .. Nu.age % 60 .. "s" or ""));
    hm(Ju, h or "Off", Nu.age > 0 and zm or em);
    hm(Du.night, Nu.night > 0 and Nu.night .. "s" or "Off", Nu.night > 0 and zm or em);
      if Du.rel then
      w(Du.rel, Nu.reload);
    end;
    w(Du.stl, Nu.stl);
  end;
  Z, r = ipairs, nm.cards;
    for h, w in Z(r) do
    Ju = Um and E == nil and xu.top[h] or nil;
    w.e = Ju;
    zu(w.f, "Visible", Ju ~= nil);
      if Ju then
      _ = w.f.AbsoluteSize.Y;
        if w.ek ~= Ju or w.eh ~= _ then
        w.ek = Ju;
        w.eh = _;
        Tu, j = Hu(Ju.name), U(Ju.mutation or "");
          if w.icon then
          zu(w.icon, "Image", Tu.icon);
        end;
        F = j:match("^%s*([^,]-)%s*,") or j:match("^%s*(.-)%s*$");
        C[14] = F ~= "";
          if C[14] then
          C[13] = bu[F];
            if not C[13] then
            C[12] = { };
            I:ly(C[12], 0, F, L[12](225, 225, 235));
            C[13] = C[12];
          end;
          C[14] = C[13];
        end;
        h = C[14] or nil;
        zu(w.name, "TextSize", L[21](8, L[20](_ * 0.33)));
        w.mh.Visible = h ~= nil;
          if h then
            if w.mk ~= F then
            w.mk = F;
            Km(w.mh, h[1]);
            C[15] = w.mg;
            C[16] = h[2] and L[18](h[2]) or ru;
            C[15].Color = C[16];
          end;
        end;
        Km(w.name, U(Ju.name));
        zu(w.mh, "TextSize", L[21](7, L[20](_ * 0.2)));
          if w.nk ~= Ju.name then
          w.nk = Ju.name;
          b = Ju.rarity == 8;
          C[17] = w.ng;
          C[18] = Tu.grad and not b and Tu.grad.Color or L[18](b and L[12](220, 226, 236) or Tu.color);
          C[17].Color = C[18];
          w.ng.Rotation = Tu.grad and Tu.grad.Rotation or 90;
        end;
      end;
      Y = N and(Ju.gone == true or Tm(Ju)) or false;
        if w.gone then
          if w.gone.Visible ~= Y then
          w.gone.Visible = Y;
          w.icon.ImageTransparency = Y and 0.5 or 0;
        end;
      end;
      local j = U(Ju.valueText or "");
      Km(w.val, "<font color=\"#7CF25A\">$" ..(j ~= "" and j or U(Ju.value)) .. "</font>" ..((H(Ju.size) or 0) > 0 and("  <font color=\"#FFD24A\">x%.2f</font>"):format(Ju.size) or "") ..(N and(Ju.pm or 0) > 0 and("  <font color=\"#9FD1FF\">%d/%d</font>"):format(Ju.pc or 0, Ju.pm) or "") .. "  <font color=\"#B8B4C8\">" .. Im(Ju) .. "</font>");
      local h, C, E = Dm and Dm.e == Ju, qu(Ju), q and Ju.jobId and not(Nu.bl and Ju.placeId ~= Sm);
      local q, _ = w.b, h and "Stop" or C and "Here";
      j = _ or Y and "Gone" or(if N then
      E
      else
      not N) and "Join" or Nu.bl and Ju.placeId ~= Sm and "Normal";
      local w, _ = j or "Locked", h and Pu.Stop or(C or Y) and em;
      hm(q, w, _ or(if N then
      not N
      else
      fm) or E and(Nu.list > 0 and not(xu.pickSet or { })[Ju] and zm or Eu) or em);
    end;
  end;
    if nm.badge then
    Y = N and #(xu.pick or { }) or 0;
    nm.badge.Visible = Y > 0;
      if nm.bIcon then
      zu(nm.bIcon, "Image", xu.top[1] and Hu(xu.top[1].name).icon or nm.bIcon0);
    end;
    Km(nm.badgeT, Y > 99 and "99+" or U(Y));
  end;
end;
  local function j() if xu.ws then
  return;
  elseif xu.wsP then
  return;
  elseif xu.wsC then
  return;
  elseif os.clock() < xu.wsAt then
  return;
  elseif _u() then
    if not(Ru()) then
    return;
  end;
  else
  return;
end;
xu.wsAt = os.clock() + 3;
local h = WebSocket and(WebSocket.connect or WebSocket.new) or syn and syn.websocket and syn.websocket.connect;
  if not h then
  return;
end;
xu.wsC = true;
  task.spawn(function() local w, C = pcall(h, "wss://chillihub.pro/roblox-mcp/eggws");
  xu.wsC = nil;
    if w then
      if not C then
      return;
    end;
    else
    return;
  end;
  local h = xu.sess;
  local w, N = C.OnMessage or C.MessageReceived, C.OnClose or C.Closed;
    if not(Su and h and w) then
      pcall(function() C:Close();
    end);
    return;
  end;
    w:Connect(function(w) xu.wsMsg = os.clock();
      if xu.wsP == C then
      xu.wsP = nil;
      xu.ws = C;
      xu.dirty = true;
    end;
      if #xu.inbox < 200 then
      xu.inbox[#xu.inbox + 1] = { w, h.secret };
    end;
  end);
    if N then
      N:Connect(function() if xu.wsP == C then
      xu.wsP = nil;
    end;
      if xu.ws == C then
      xu.ws = nil;
      xu.aj = nil;
      xu.ajKey = nil;
      xu.dirty = true;
    end;
  end);
end;
  pcall(function() local w = C;
  local N = cu;
  local q = L[6];
  local Y = { };
  Y.session = h.token;
  Y.ts = math.floor(Wu() * 1000);
  Y.lk = 1;
  Y.rid = L[9].UserId;
  w:Send(N(q:JSONEncode(Y), Gu));
end);
xu.wsP = C;
  task.delay(6, function() if xu.wsP == C then
  xu.wsP = nil;
    pcall(function() C:Close();
  end);
end;
end);
end);
end;
  Ku = function(h, w) local C, N = pcall(L[1].HttpGet, L[1], h);
    if not(C) then
    return nil, U(N):find("401") and "expired" or "";
  end;
  return nu(N, w, true), U(N);
end;
  local function h() local w, C = false, 0;
  local N = L[19]();
    pcall(function() local q, Y, E, _ = require(L[3].Data.Assets).Directory, require(L[3].Shared.Modules.Mutations), pairs, require(L[3].Client.EggState).ReadFieldEggs().Records;
      for Z, F in E(_) do
      C += 1;
      Z = type(F) == "table" and F.State ~= "Claimed" and F.Uid and not U(F.Uid):find("^FirstAreaEgg") and q[F.AssetCategory];
      local q, E = Z and Z.Rarity;
        if Z then
        local _ = Au;
        local b = not _;
          if _ then
          local _ = Au;
          E = _[Z.DisplayName] == true;
          else
          E = b;
        end;
        else
        E = Z;
      end;
        if E and(q and H(q.RarityNumber or q.Rank) or 0) >= Nu.rar then
        local q, E = { }, { };
          local function _(b) if type(b) == "string" then
            if b ~= "" then
              if b ~= "Normal" then
                if b ~= "None" then
                  if not(E[b]) then
                  E[b] = true;
                  q[#q + 1] = b;
                end;
              end;
            end;
          end;
        end;
      end;
      _(F.BaseMutation);
        if type(F.Mutations) == "table" then
          for E, b in next, F.Mutations, nil do
          _(type(E) == "string" and b == true and E or b);
        end;
      end;
      local E, b = pcall(Y.EarningsFor, q);
      _ = H(F.AssetScale) or 1;
        if(H(Z.EarningRate) or 0) *(_ > 5 and(_ / 5) ^ 1.2 * 19.637875755794113 or _ ^ 1.85) *(E and H(b) or 1) >= L[21](Nu.min, 1) then
        w = true;
        break;
      end;
    end;
  end;
end);
  if C > 0 then
    if not(xu.loadAt) then
    xu.loadAt = N;
  end;
end;
  if not w and N - xu.arrived < 8 then
    if xu.loadAt then
      if not(N - xu.loadAt >= 1.5) then
      return true;
    end;
    else
    return true;
  end;
end;
return w;
end;
local w = false;
  pcall(function() local C = { };
  C[1] = L[5]:GetTeleportSetting("__ChilliFinderAuto") == L[1].JobId;
  w = C[1];
  L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
end);
  if w then
  xu.auto, xu.autoAt = true, Wu() * 1000;
end;
local w, C, N, q, Y = false, 0, 0, 0, 0;
  local function E() sm = Em();
    if not(sm) then
    return;
  end;
    local _, Z = pcall(function() return Am() and Mm();
  end);
    if _ and Z then
    w = true;
    else
    Qm();
      if not(_) then
      gu.ChilliFinderErr = U(Z);
    end;
  end;
end;
local _ = { "\226\151\162", "\226\151\163", "\226\151\164", "\226\151\165", "\226\150\178", "\226\150\188", "\226\151\134", "\226\150\147", "\226\150\146", "\226\150\145", "/", "\\", "X", "#", "%" };
local Z = L[12](255, 242, 255);
local F = L[12](217, 166, 255);
local b = L[12](168, 85, 247);
local r, Du = { F, b, Z }, { n = 0 };
local mu = Random.new();
  local function zu(Ju, Tu) return mu:NextInteger(Ju, Tu);
end;
  local function Ju(Tu, hu) return mu:NextNumber(Tu or 0, hu or 1);
end;
  local function mu(Tu) local hu, wu, yu = Du.p, Du.l, Tu.o;
    if wu then
      if wu.Parent then
      wu.Text, wu.Position, wu.Rotation, wu.TextTransparency = yu.t, yu.p, yu.r, yu.a;
      local Tu, iu = ju(wu, Q), ju(wu, o);
        if Tu then
          if yu.s then
          Tu.Color = yu.s;
        end;
      end;
        if iu then
          if yu.f then
          iu.Offset = yu.f;
        end;
      end;
    end;
  end;
    if hu then
      for Tu, Tu in ipairs(hu.gh) do
      Tu.TextTransparency = 1;
    end;
    hu.top.Visible, hu.bot.Visible, hu.sg.Visible, hu.sc.Visible = false, false, false, false;
      for Tu, Tu in ipairs(hu.sh) do
      Tu.BackgroundTransparency = 1;
    end;
  end;
end;
  local function Tu() if Du.b then
  pcall(mu, Du.b);
end;
  if Du.p then
    for hu, hu in ipairs(Du.p.all) do
    pcall(hu.Destroy, hu);
  end;
end;
Du.p = nil;
Du.b = nil;
end;
  local function hu(wu) local yu = { };
  local iu = wu.Parent;
  local Cu, vu = ju(wu, Q), { all = { }, gh = { }, sh = { } };
    local function qu(tu) table.insert(vu.all, tu);
    return tu;
  end;
    local function tu() local Yu = wu:Clone();
    Yu:ClearAllChildren();
    Yu.Name = pm();
    Yu.BackgroundTransparency = 1;
      if Cu then
      Cu:Clone().Parent = Yu;
    end;
    return Yu;
  end;
    local function Cu() return qu(B({ Name = pm(), bt = 1, bs = 0, ClipsDescendants = true, a = wu.AnchorPoint, z = wu.ZIndex, v = false }, iu));
  end;
    local function Yu(cu, su, Eu) local Qu = B({ Name = pm(), bs = 0, bc = cu, bt = su, a = l, z = wu.ZIndex + Eu, v = false }, iu);
    x(o, { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, Qu);
    return qu(Qu);
  end;
  vu.top, vu.bot = Cu(), Cu();
  yu[4] = qu;
  yu[2] = R;
  yu[3] = tu();
  yu[1] = { };
  yu[1].a = Vector2.zero;
  yu[1].p = L[16](0, 0);
  yu[5] =(yu[4](yu[2](yu[3], yu[1], vu.top)));
  vu.tt = yu[5];
  vu.bt = qu(R(tu(), { a = Vector2.zero }, vu.bot));
  vu.sg, vu.sc = Yu(b, 0.72, 1), Yu(Z, 0.05, 2);
  Yu = ipairs;
  yu[6] = { };
  yu[7] =(L[12](240, 183, 255));
  I:ly(yu[6], 0, yu[7], L[12](191, 200, 255));
  Cu = yu[6];
    for x, x in Yu(Cu) do
    local Yu, cu, su, Eu = table.insert, vu.gh, tu(), { tc = x, TextTransparency = 1 };
    yu[8] =(L[21](wu.ZIndex - 1, 1));
    Eu.z = yu[8];
    Yu(cu,(qu(R(su, Eu, iu))));
  end;
    for x = 1, 7, 1 do
    Cu = B({ Name = pm(), bs = 0, bc = x % 2 == 0 and F or Z, bt = 1, a = l, z = wu.ZIndex + 2 }, iu);
    P(Cu, 0, 1);
    table.insert(vu.sh,(qu(Cu)));
  end;
  yu[9] = Du;
  yu[10] = Du;
  yu[11] = L[19]() + Ju(0.6, 1.6);
  yu[9].p = vu;
  yu[10].n = yu[11];
end;
  local function l(x) local R = { };
    for B = 1, #x, 1 do
    R[B] = x:sub(B, B);
  end;
    for B = 1, zu(1, 2), 1 do
    x = zu(1, #R);
      if R[x] ~= " " then
      R[x] = _[zu(1, #_)];
    end;
  end;
  return table.concat(R);
end;
  local function x(R) local B = { };
  local _, Z, P = Du.p, Du.l, Du.b;
    if _ then
      if Z then
        if not(Z.Parent) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
    if not(P) then
      if R < Du.n then
      return;
    end;
      if Z.AbsoluteSize.X <= 0 then
      Du.n = R + 1;
      return;
    end;
    local wu, yu = ju(Z, Q), ju(Z, o);
    Du.b = { c = R, nx = 0, e = 0, d = Ju(0.14, 0.4), s = Ju(0.38, 0.62), o = { t = Z.Text, p = Z.Position, r = Z.Rotation, a = Z.TextTransparency, s = wu and wu.Color or nil, f = yu and yu.Offset or nil } };
    return;
  end;
    if R < P.nx then
    return;
  end;
  P.nx, P.e = R + 0.03, R - P.c;
    if P.e >= P.d then
    mu(P);
    Du.b, Du.n = nil, R + Ju(1.4, 4);
    return;
  end;
  local wu, yu, iu, Cu = P.o, L[22](P.e / P.d, 0, 1), zu(- 4, 4), zu(- 3, 3);
  local vu, qu = wu.r + Ju(- 2, 2), Ju() < 0.6 and l(wu.t) or wu.t;
  B[1] = wu.p + L[17](iu, Cu);
  Z.Position = B[1];
  Z.Rotation = vu;
  Z.Text = qu;
  local l, tu, Yu, cu = Z.Size, P.s, zu(3, 12), zu(0, 5);
  local su, Eu, Qu, Au, Hu = l.X.Scale, l.X.Offset, l.Y.Scale, l.Y.Offset, 1 - tu;
  l =(L[14](0, 0, Qu * tu, Au * tu));
  Z.TextTransparency = 1;
  B[2] = _.top;
  B[3] = _.top;
  B[4] = _.top;
  B[5] =(L[14](su, Eu, Qu * tu, Au * tu));
  B[6] = wu.p + L[17](Yu, - cu);
  B[2].Size = B[5];
  B[3].Position = B[6];
  B[4].Rotation = vu;
  B[7] = _.tt;
  B[8] = _.tt;
  B[9] =(L[16](1, 1 / tu));
  B[7].Size = B[9];
  B[8].Text = qu;
  B[10] = _.bot;
  B[11] = _.bot;
  B[12] = _.bot;
  B[13] =(L[14](su, Eu, Qu * Hu, Au * Hu));
  B[14] = wu.p + L[17](- Yu, cu) + l;
  B[10].Size = B[13];
  B[11].Position = B[14];
  B[12].Rotation = vu;
  B[15] = _.bt;
  B[16] = _.bt;
  B[17] = _.bt;
  B[18] =(L[16](1, 1 / Hu));
  B[19] =(L[16](0, - tu / Hu));
  B[15].Size = B[18];
  B[16].Position = B[19];
  B[17].Text = qu;
  _.top.Visible, _.bot.Visible = true, true;
  R =(Ju());
  l = wu.p + L[14](su * 0.5, Eu * 0.5, Qu * tu, Au * tu);
  B[20] = _.sg;
  B[21] = _.sg;
  B[22] = _.sg;
  B[23] = _.sg;
  B[24] = _.sg;
  B[25] =(L[14](su * 1.1, Eu * 1.1, 0, 10));
  B[26] =(1 - R) * 0.25 + 0.6;
  B[27] = R > 0.5 and F or b;
  B[20].Position = l;
  B[21].Size = B[25];
  B[22].BackgroundTransparency = B[26];
  B[23].BackgroundColor3 = B[27];
  B[24].Visible = true;
  B[28] = _.sc;
  B[29] = _.sc;
  B[30] = _.sc;
  B[31] =(L[14](su *(R * 0.3 + 0.75), Eu, 0, 2));
  B[28].Position = l;
  B[29].Size = B[31];
  B[30].Visible = true;
  Au, Eu = ju(Z, Q), ju(Z, o);
    if Au then
      if wu.s then
      Au.Color = Ju() < 0.5 and r[zu(1, #r)] or wu.s;
    end;
  end;
    if Eu then
    B[32] =(L[13](Ju(- 0.5, 0.5), 0));
    Eu.Offset = B[32];
  end;
    for o, Q in ipairs(_.gh) do
    Au = o ~= 1 and - 1 or 1;
    B[33] = wu.p + L[17](iu + Au * 3, Cu + Au * 2);
    Q.Text = qu;
    Q.Rotation = vu;
    Q.TextTransparency = 0.3;
    Q.Position = B[33];
  end;
    for o, Q in ipairs(_.sh) do
    R, Z, P = o * 7919 % 97 / 97, o % 2 ~= 0 and - 1 or 1, zu(3, 9);
    B[34] =(L[17](P, P));
    B[35] = R * 360 + yu * 180 * Z;
    B[36] = l + L[17]((R - 0.5) * 68 * yu, Z * 22 * yu *(0.4 + R * 0.6));
    Q.Size = B[34];
    Q.Rotation = B[35];
    Q.Position = B[36];
    Q.BackgroundTransparency = yu;
  end;
end;
  pu(L[4].RenderStepped, function() local l = { };
  local o, Q, R = L[19](), nm.glx, nm.title;
    if Q then
      if R then
      local B = nm.vip and Um and true or false;
        if Q.ink.Visible ~= B then
        Q.ink.Visible = B;
        Q.edge.Enabled = B;
      end;
        if B then
        l[1] = Q.eg;
        l[2] =(L[13](- 1 + 2 *(o % 3.2 / 3.2), 0));
        l[1].Offset = l[2];
        local B, _ = Q.ink.Parent, L[21](R.TextBounds.X, 1);
          if B.AbsoluteSize.X > 0 then
          l[3] = Q.ink;
          l[4] = Q.ink;
          l[5] =(L[16]((R.AbsolutePosition.X - B.AbsolutePosition.X + _ / 2) / B.AbsoluteSize.X, 0.56));
          l[6] =(L[16](L[22](_ * 1.3 / B.AbsoluteSize.X, 0.1, 0.9), 0.95));
          l[3].Position = l[5];
          l[4].Size = l[6];
        end;
          if Du.l ~= R then
          Tu();
          Du.l = R;
          hu(R);
        end;
        x(o);
        elseif Du.b then
        mu(Du.b);
        Du.b = nil;
      end;
    end;
  end;
    if not(w) then
      if o >= Y then
      Y = o + 2;
      Q = pcall(E);
        if w then
        Y = 0;
        elseif Q then
        else
        pcall(restoreLeft);
        R = { "hudGui", "gui" };
          for l, E in ipairs(R) do
          l = nm[E];
            if l then
            l:Destroy();
          end;
        end;
        nm, Um = { }, false;
      end;
    end;
    return;
  end;
    if not(sm.Eggs:IsDescendantOf(L[1]) and sm.ActivePets:IsDescendantOf(L[1]) and nm.btn and nm.btn:IsDescendantOf(L[1])) then
    w = false;
    Qm();
    nm, Um = { }, false;
    return;
  end;
    if o >= Y then
    Y = o + 0.25;
    Hm();
    pcall(xm);
      if Um then
        if gu.ChilliFinderHidden then
        om();
        elseif not(Ru()) then
        om();
      end;
    end;
  end;
    if Dm then
      if o > Dm.stop or not _u() then
      xu.failed[Dm.e.jobId] = o +(Dm.a and Nu.gap > 0 and 1 or 300);
      Q = Dm.a;
      R = if Q then
      not Q
      else
      Dm.tries > 1 and("Gave up after %d tries"):format(Dm.tries) or "Could not join";
      mm(R or nil);
    end;
      if Dm then
        if not(Dm.fly) then
          if gm() then
          mm("Night is close, join stopped");
        end;
      end;
    end;
      if Dm then
        if o >= Dm.next then
          if not(Dm.fly and o - Dm.fly < 10) then
            if Dm.force then
            Xm();
            elseif Dm.tries == 0 then
            Xm();
          end;
        end;
      end;
    end;
  end;
  R = o >= q and(xu.dirty or Dm or o -(xu.drawn or 0) >= 1);
    if R then
    q = o + 0.25;
    xu.drawn = o;
    xu.dirty = false;
    dm();
    im(i);
  end;
    if ou then
      if o >= ou then
      ou = nil;
      Uu();
    end;
  end;
end);
    task.spawn(function() local function l() local w = { };
    local i = L[19]();
      for q = 1, 20, 1 do
      q = table.remove(xu.inbox, 1);
        if not q then
        break;
      end;
      local Y = nu(q[1], q[2], true);
      K(Y);
        if Y then
          if Y.eggs then
          fu(Y.eggs);
        end;
      end;
        if Y then
        xu.ajIn(Y);
      end;
    end;
      if i >= C then
      local q = _u() and(xu.ws and 15 or 2);
      C = i +(q or 3);
        if _u() then
          if Ru() then
            if xu.ws then
              if L[19]() -(xu.wsMsg or 0) > 50 then
              Lm();
            end;
          end;
          j();
            if not(xu.ws) then
            local j, Y = Ku(lu .. "joiner/feed?s=" .. xu.sess.token .. "&since=" .. xu.last .. "&lk=1&rid=" .. L[9].UserId, xu.sess.secret);
              if j then
              K(j);
              fu(j.eggs);
              elseif Y:find("expired") then
              q = ku();
                if q and q.token ~= xu.sess.token then
                xu.sess = q;
                xu.wsAt = 0;
                elseif Mu.rt and xu.relogin and L[19]() -(xu.rl or - 10000) > 20 then
                w[1] = xu;
                w[2] =(L[19]());
                w[1].rl = w[2];
                xu.sess = nil;
                xu.relogin();
                else
                Vu("Signed in somewhere else. Sign in again to use it here");
                xu.who = nil;
              end;
            end;
          end;
          else
          Lm();
        end;
        elseif xu.sess then
        Vu("Your TRINITY session ended");
        xu.whoAt = i + 120;
        elseif xu.who and Mu.rt and xu.relogin and Ru() and i >=(xu.whoAt or 0) then
        xu.whoAt = i + 120;
        xu.relogin();
        elseif Um then
        C = i + 2.5 + math.random();
        local j = Ku(lu .. "eggtop.js", Gu);
          if j and type(j.eggs) == "table" then
            for K, K in ipairs(j.eggs) do
            K.value = H(K.value) or 0;
          end;
          xu.sample = j.eggs;
          xu.dirty = true;
        end;
        else
        C = i + 0.5;
      end;
    end;
      if i >= N then
      N = i + 1;
        if Um then
          if xu.drawer == "sign" then
          um();
          elseif xu.view == "ac" then
          um();
          elseif xu.ask then
          um();
        end;
      end;
    end;
    local j = xu.auto and Nu.hold and h() or false;
      if j ~= xu.hold then
        if xu.hold then
          if not(j) then
          xu.autoAt = Wu() * 1000;
          dm();
        end;
      end;
      xu.hold = j;
      xu.dirty = true;
    end;
    j = xu.ws and(xu.auto or xu.ajKey);
      if j then
      local j =(xu.hold or gm()) and 3 or Dm and(Dm.fly and 2 or 1);
      local K = j or 0;
      j = table.concat({ U(xu.auto), Nu.min, Nu.rar, Nu.age, K, xu.autoAt or 0, U(xu.anyP()), U(Nu.bl), type(Nu.only) == "table" and table.concat(Nu.only, ",") or "" }, "|");
        if j ~= xu.ajKey then
        xu.ajKey = j;
          if xu.auto then
            if not(xu.aj) then
            xu.ajT = i + 0.5;
          end;
        end;
        w[4] = xu.ajSend;
        w[3] = { };
        w[3].a = "s";
        w[3].on = xu.auto == true;
        w[3].min = Nu.min;
        w[3].rar = Nu.rar;
        w[3].only = Nu.only;
        w[3].age = Nu.age;
        w[3].since = xu.autoAt or 0;
        w[3].job = L[1].JobId;
        local j, h, C, N = w[4], w[3], Nu.bl and Sm;
          if C then
          N = C;
          else
          local w = xu.anyP();
          N = if w then
          not w
          else
          L[1].PlaceId;
        end;
        h.place = N or 0;
        h.st = K;
        j(h);
      end;
    end;
    xu.hereCheck(i);
    xu.stealCheck(i);
      if xu.auto then
        if _u() then
          if Ru() then
            if xu.hold then
            xu.gate = nil;
            else
            xu.pickNext();
          end;
          else
          xu.gate = nil;
        end;
        else
        xu.gate = nil;
      end;
      else
      xu.gate = nil;
    end;
  end;
    while true do
    local L = Su;
      if not L then
      break;
    end;
    local L, j = pcall(l);
      if not(L) then
      gu.ChilliFinderErr = U(j);
    end;
    task.wait((#xu.inbox > 0 or xu.gate) and 0 or 0.2);
  end;
end);
  gu.ChilliFinderPanelCleanup = function() gu.ChilliFinderHidden = nil;
  pcall(Tu);
  Su = false;
  Lm();
    if gu.ChilliFinderOwner == xu.me then
    gu.ChilliFinderOwner = nil;
  end;
    if gu.ChilliFinderPanelClose == om then
    gu.ChilliFinderPanelClose = nil;
  end;
    for L, L in ipairs(au) do
    pcall(L.Disconnect, L);
  end;
  Qm();
    if ou then
    Uu();
  end;
  gu.ChilliFinderPanelCleanup = nil;
end;
end)
