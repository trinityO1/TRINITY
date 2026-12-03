-- hub step 49  53_promo#2  (e107_91.lua line 29671, 20832 chars)
S("53_promo#2", function() local L, j, l, K, h, w, i, C, N, q, Y, E, o, Q = "https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub", "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub\"))()", "#E4E6EC", 3.05, 1.2999999999999998, 6.949999999999999, 5.8999999999999995, 13.999999999999998, 17.65, { { "Smoother & faster", "Less lag, quick to load." }, { "More steal methods", "Teleport, Fast tween and more." }, { "Steal from players", "Hits whoever takes your egg." }, { "Easy setup", "Bring your TRINITY config over." } }, { }, { }, false, 0;
    local function U() local H = pcall(setclipboard or toclipboard, j);
    c(H and "Venyx Loader Copied" or "Venyx Loader", H and "Paste it into your executor to run Venyx." or j);
    Q += 1;
    local x = Q;
    local R, B = Y.Copy.Set, { };
    B.Text = H and "Copied" or "See notice";
    R(B);
      task.delay(1.8, function() if x == Q then
      Y.Copy.Set({ Text = "Copy" });
    end;
  end);
end;
local Q, H = { A = "Steal / Auto Steal/Auto steal/", F = "Steal / Auto Steal/Filter/", H = "Steal / Auto Steal/Auto hop server/", B = "Event / Butterfly/Butterfly bloom/", M = "Event / Butterfly/Butterfly machine/", C = "Event / Butterfly/Wisp companion/", U = "Farm / Mutate/Auto mutate/", V = "Farm / Mutate/Mutate filter/", G = "Farm / Pen/Auto place/", T = "Farm / Pen/Auto hatch/", D = "Farm / Treadmill/Treadmill/", O = "Farm / Treadmill/Progress/", S = "Farm / Sell/Pets/", E = "Farm / Sell/Eggs/", J = "Farm / Sell/Favorite/", X = "Farm / Fuse/Fuse machine/", Y = "Farm / Fuse/Fuse filter/", Z = "Event / AA/", N = "Player / ESP/", I = "Player / Move/", Cb = "Player / Combat/", Wb = "System / Webhook/", Sv = "System / Server/", Op = "System / Optimizer/", St = "Steal / Egg Predictor/Egg showcase/", Ss = "Event / Star/Shooting Star/" }, "@Farm|Auto Steal\10Target Areas=F:Zones:z|Min Rarity=F:Rarities:r|Min Steal Value=F:Min value /s:m|Target Specific Eggs=F:Only these eggs:e|Steal Missing Index Eggs=A:|Drop Eggs At Safe Zone=A:|Steal Priority=F:Steal first:Best Rarity>Best rarity,Biggest Weight>Biggest,Best Mutation>Best mutation,Highest Value>Best value,Lowest Value>Lowest value\10@Farm|Shooting Star\10Auto Catch Shooting Star=Ss:\10@Farm|Butterfly Bloom\10Auto Butterfly Bloom=B:|Catch Mode=B:|Catch Priority=B:|Catch Butterflies=B:Catch:b|Tween Speed  =B:Catch speed|Auto Trade Up=M:|Trade Up Tiers=M:Trade:t|Smart Trade For Essence=M:|Auto Craft Essence=M:\10@Farm|Butterfly Bloom\10Auto Wisp=C:Auto wisp quest|Auto Banjo Cricket=C:\10@Farm|Auto Mutation\10Auto Mutate=U:|Mutations To Use=U:Use items|Mutate Min Rarity=V:Rarities:r|Mutate Min Value=V:Min value /s:m|Mutate Target Eggs=V:Only these eggs:e|Mutate Priority=U:Mutate first:Highest Value>Best value,Best Rarity>Best rarity,Biggest Size>Biggest\10@Farm|Auto Place Egg\10Auto Place Egg=G:Auto place|Place Egg Rule=G:Place when:Always>Always,Steal Idle>Steal is idle,After Steal>Right after a steal,Night Only>Only at night|Place Egg Order=G:Place first:Biggest Size>Biggest,Highest Value>Best value,Smallest Size>Smallest|Place Rarities=G:Rarities:l|Place Specific Eggs=G:Only these eggs:e|Min Place Value=G:Min value /s:m\10@Farm|Auto Treadmill\10Auto Treadmill=D:\10@Farm|Auto Hatch & Equip\10Auto Hatch=T:|Hatch Min Rarity=T:Rarities:r|Min Hatch Value=T:Min value /s:m|Hatch Specific Eggs=T:Only these eggs:e|Auto Equip Best=T:Equip best pets\10@Farm|Auto Sell\10Auto Sell Pet=S:Auto sell pets|Pet Max Rarity=S:Sell rarities:x|Pet Sell Value=S:Only below /s:m|Keep Mutated Pets=S:Keep mutated|Blacklist Sell Pets=S:Never sell:e|Auto Sell Egg=E:Auto sell eggs|Egg Max Rarity=E:Sell rarities:x|Egg Sell Value=E:Only below /s:m|Keep Mutated Eggs=E:Keep mutated|Blacklist Sell Eggs=E:Never sell:e\10@Farm|Auto Fuse Machine\10Auto Fuse Machine=X:Auto fuse|Fuse Priority Mode=X:Fuse first:Lowest Rarity First>Lowest rarity,Highest Rarity First>Highest rarity,Most Copies First>Most copies,Lowest Value First>Lowest value|Pets To Use=X:Use pets:Lowest To Highest>Lowest value first,Highest To Lowest>Highest value first|Max Rarity to Fuse=Y:Rarities:x|Specific Species to Fuse=Y:Only these pets:e|Skip Mutated Pets=X:Skip mutated|Eject Incomplete Slots=X:Eject odd pets\10@Farm|Auto Favorite\10Auto Favorite Pet=J:Auto favorite|Favorite Rule=J:Match:Match Any>Any picked rule,Match All>All picked rules|Favorite Min Rarity=J:Rarities:r|Min Favorite Value=J:Min value /s:m|Always Favorite Species=J:Always favorite:e|Auto Favorite Equipped=J:Favorite equipped\10@Admin Abuse|Capture The Egg\10Auto Capture Event Egg=Z:Capture the egg/|Take It From The Holder=Z:Capture the egg/|Hold Height=Z:Capture the egg/|Keep Away Distance=Z:Capture the egg/Keep away\10@Admin Abuse|Admin Treadmill\10Use Admin Treadmill=Z:Admin abuse/Admin treadmill\10@Admin Abuse|Minigame Eggs\10Auto Steal Minigame Egg=Z:Minigame eggs/\10@Player|ESP\10ESP Eggs=N:Field eggs/Egg ESP|ESP Fixed Size=N:Field eggs/Fixed size|ESP Own Base Eggs=N:Others/Pen egg ESP|ESP Other Base Eggs=N:Others/Other pens ESP|ESP Min Rarity=N:Field eggs/Rarities:r|ESP Show Info=N:Field eggs/Show:i|Min ESP Value=N:Field eggs/Min value /s:m|ESP Guards=N:Others/Guard ESP|ESP Players=N:Others/Player ESP\10@Player|Movement\10Speed Boost=I:Movement/|Boost Speed=I:Movement/|Infinite Jump=I:Movement/\10@Player|Character\10Invisibility=I:Protection/Invisible|Anti Ragdoll=I:Protection/|Anti Trap=I:Protection/Ignore traps|Instant Prompts=I:Protection/\10@Player|Combat\10Auto Hit Nearest Player=Cb:Auto hit/Hit who:h|Auto Hit Egg Holders=Cb:Auto hit/Hit who:h|Hit Aura=Cb:Hit aura/|Hit Tween Speed=Cb:Auto hit/Chase speed\10@Predictor|Discord Webhook\10Webhook URL=Wb:Discord webhook/Webhook URL|Ping @everyone=Wb:Discord webhook/Ping everyone|Notify On=Wb:What to post/:w|Webhook Min Rarity=Wb:What to post/Rarities:r|Webhook Min Value=Wb:What to post/Min value /s:m\10@Predictor|Egg Predictor\10Sort By=St:Sort eggs:Value>Value,Rarity>Rarity,Time Left>Time left|Preview Card=St:\10@Progress|Auto Progression\10Auto Buy Trail=O:Auto buy trails|Auto Upgrade Base=O:|Auto Upgrade Treadmill=D:|Auto Claim=O:Auto claim offline cash|Auto Claim Index=O:Auto claim index rewards\10@Server|Server\10Auto Load Script=Sv:Join and stay/|Server Hop Mode=Sv:Server/Hop to:Least Players>Least players,Most Players>Most players,Random>Random|Auto Rejoin When Disconnect=Sv:Join and stay/Rejoin on kick\10@Misc|Performance\10FPS Cap=Op:Frame rate/FPS cap|Optimizer=Op:Graphics/Low graphics|FPS and Ping=Op:Frame rate/Show FPS and ping|Disable 3D Render=Op:Graphics/Disable 3D Render|Background Color=Op:Graphics/\10@Misc|Utility\10Anti AFK=I:Protection/Anti AFK\10@Auto Hop|Egg Finder\10Auto Hop=H:|Hop Mode=H:Hop when:Until An Egg Matches>No egg matches here,Steal Then Hop>After stealing a match,After A Rare Spawns>A rare egg spawned|Rarity To Wait For=H:Rare from|First Hop Delay=H:First hop after\10";
  local function x(R) return type(R) == "table" and R or { };
end;
  local function R(B) return table.find(y,(tostring(B or ""):gsub("^%d+ %- ", "")));
end;
  local function B(_, Z) local P = { };
    for F, b in ipairs(x(_)) do
    F = Z(tostring(b));
      if F then
      P[#P + 1] = F;
    end;
  end;
  return P;
end;
    local function _(Z, P, F) return B(Z, function(Z) return(Z:gsub(P, F));
  end);
end;
local Z = A({ "Icon", "Name", "Rarity", "Value", "Mutation", "Size", "Weight", "Area" });
  local P = { r = function(F) if F == "Any" then
  return table.clone(y);
end;
  if F == "Off" then
  return { };
end;
local b = R(F);
return b and { table.unpack(y, 1, b) };
  end, x = function(F) if F == "Off" then
  return { };
end;
local b = R(F);
return b and { table.unpack(y, b) };
  end, m = function(y) y = tonumber(y) or 0;
  return y > 0 and math.floor(10 ^(3 + y * 0.009) + 0.5) or 0;
  end, e = function(y) return _(_(y, " %(%d+%)$", ""), " %[[^%]]*%]$", "");
  end, z = function(y) return #x(y) < 13 and x(y) or { };
  end, l = function(y) return #x(y) > 0 and y or nil;
  end, b = function(y) return _(y, " Butterfly$", "");
  end, t = function(y) return _(y, " To ", " to ");
    end, i = function(y) return B(y, function(y) return Z[y] and y;
  end);
end
};
  local function y(R) local _, Z, F = { }, x(R.Values);
    for b in H:gmatch("[^\10]+") do
    local H, r = b:match("^@(.-)|(.+)$");
      if H then
      F = type(Z[H]) == "table" and Z[H][r] or nil;
        if F then
        else
          for H, H in next, Z, nil do
            if type(H) == "table" and type(H[r]) == "table" then
            F = H[r];
            break;
          end;
        end;
      end;
      else
        if F then
          for H in b:gmatch("[^|]+") do
          local b, r, ju, Du = H:match("^(.-)=(.-):([^:]*):?(.*)$");
          ju = if Du ~= "w" and(ju == "" or ju:sub(- 1) == "/") then
          ju .. b:sub(1, 1) .. b:sub(2):lower()
          else
          ju;
          local mu, zu = F[b],(Q[r] or r) .. ju;
          r = type(mu) == "table" and mu.Value;
            if type(mu) == "table" and r ~= nil then
              if Du == "h" then
                if r == true then
                _[Q.Cb .. "Auto hit/Auto hit"], _[zu] = true, b:find("Holders") and "Egg holders" or "Nearest player";
              end;
              elseif Du == "w" then
              H = A(x(r)) or { };
              _[zu .. "Post stolen eggs"], _[zu .. "Post fused eggs"], _[zu .. "Post when bag is full"] = H["Egg Stolen"] == true, H["Egg Fused"] == true, H["Inventory Full"] == true;
              else
                if P[Du] then
                r = P[Du](r);
                else
                  if Du ~= "" then
                  local A = { };
                    for H, x in Du:gmatch("([^,>]+)>([^,]+)") do
                    A[H] = x;
                  end;
                    r = type(r) == "table" and B(r, function(H) return A[H] or H;
                  end) or A[r];
                  else
                end;
              end;
                if r ~= nil then
                _[zu] = r;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  Z = type(R.States) == "table" and R.States["Anti Guard Enabled"];
    if type(Z) == "table" then
      if type(Z.Value) == "boolean" then
      _[Q.A .. "Anti guard"] = Z.Value;
    end;
  end;
  return _;
end;
local Q;
  Q = d(e, function() if not(o) then
  return;
end;
o = false;
Q:Disconnect();
  pcall(function() local Q, A = "ChilliLibrary/Games/" .. tostring(m.GameId ~= 0 and m.GameId or m.PlaceId), "Default";
    pcall(function() local H = T:JSONDecode(readfile(Q .. "/config_state.json"));
    local x = type(H) == "table" and type(H.StartupConfig or H.SelectedConfig) == "string" and(H.StartupConfig or H.SelectedConfig);
    A = x or A;
  end);
  local H = Q .. "/configs/" .. A .. ".json";
  local Q = isfile(H) and readfile(H) or isfile(H .. ".bak") and readfile(H .. ".bak");
  H = type(Q) == "string" and T:JSONDecode(Q);
  Q = type(H) == "table" and y(H);
    if Q then
      if next(Q) then
        if not(isfolder("Venyx")) then
        makefolder("Venyx");
      end;
      writefile("Venyx/FromChilli.json", T:JSONEncode(Q));
    end;
  end;
end);
pcall(a.SetTeleportSetting, a, "__ChilliAutoLoadScriptEnabled", false);
_G.__ChilliAutoLoadQueued = nil;
  if f.ChilliHubSaeCleanup then
  pcall(f.ChilliHubSaeCleanup);
end;
local y, Q = pcall(m.HttpGet, m, L);
local L = y and type(Q) == "string" and loadstring(Q);
  if L then
  pcall(L);
end;
end);
  local function L(y, Q, A) Q = math.max(Q / math.max(A, 1), 8);
  A, y =(Q - 0.5) / 2, math.max(1, Q - i - 5 - 1.6);
  Y.Hero.Set({ Width = Q });
  Y.Name.Set({ Width = y });
  Y.About.Set({ Width = y });
  local y, H = Y.Switch.Set, { };
  H.X = Q - 5 - h;
  y(H);
  Y.Card.Set({ Width = Q });
    for y, x in ipairs(E) do
    H = 0.3 +(y - 1) % 2 *(A + 0.5);
    x[1].Set({ X = H + 0.25, Width = 0.8 });
    x[2].Set({ X = H + 1.05, Width = A - 1.4 });
    x[3].Set({ X = H + 1.05, Width = A - 1.4 });
  end;
  Y.Loader.Set({ Width = Q });
  Y.Code.Set({ Width = Q - 5 });
  Y.Copy.Set({ X = Q - 3.9 });
end;
  local function y(Q) local A = "rbxasset://fonts/families/Montserrat.json";
  local H, x, R, B = Font.new(A, Enum.FontWeight.ExtraBold), Font.new(A, Enum.FontWeight.Bold), Font.new(A, Enum.FontWeight.SemiBold), Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium);
    local function _(Z, P, F) return Q:Frame({ Name = Z, Y = P, Height = F, Background = "#14151A", Corner = 0.4, StrokeColor = "#FFFFFF", StrokeThickness = 0.0909, StrokeTransparency = 0.82 });
  end;
    local function Z(P, F, b, r, ju, Du, mu, zu, gu) return Q:Text({ Parent = P, X = F, Y = b, Height = r, Scale = ju, Wrap = gu == true, Font = Du, Text = mu, Color = zu });
  end;
  Y.Hero = _("Hero", 0, 6.6);
  local P = Q:Image({ Parent = Q:Frame({ Parent = Y.Hero, X = h, Y = h, Width = 4, Height = 4, Background = "#0D0E12", Corner = 0.8, StrokeColor = "#FFFFFF", StrokeThickness = 0.0909, StrokeTransparency = 0.7 }), X = 0.65, Y = 0.65, Width = 2.7, Height = 2.7 });
    task.spawn(function() local h = "Venyx/mark1.png";
    local F, b = pcall(isfile, h);
      if F and b then
      else
      h = "Chilli Hub/VenyxMark1.png";
      local r, ju = pcall(isfile, h);
        if not(r and ju) then
        local r, ju = pcall, crypt and(crypt.base64decode or crypt.base64 and crypt.base64.decode);
        local Du, mu = r(ju or base64_decode, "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");
          if Du then
            if type(mu) == "string" then
              if not(mu:sub(2, 4) == "PNG") then
              return;
            end;
            else
            return;
          end;
          else
          return;
        end;
        pcall(makefolder, "TRINITY");
        pcall(writefile, h, mu);
      end;
    end;
    F, b = pcall(getcustomasset, h);
      if F then
        if type(b) == "string" then
        P.Set({ Image = b });
      end;
    end;
  end);
  Y.Name = Z(Y.Hero, i, 1.4, 1.85, 1.6, H, "Venyx");
  Y.About = Z(Y.Hero, i, 3.4, 2.4, 0.9, R, "Smoother, faster and more ways to steal.", l, true);
    Y.Switch = Q:Button({ Parent = Y.Hero, Y = 2.15, Width = 5, Height = 2.3, Text = "Try now", Font = H, Color = "#0D0E12", Scale = 1.2, Background = "#FFFFFF", BackgroundTransparency = 0, HoverTransparency = 0.1, PressTransparency = 0.2, Corner = 0.45, Callback = function(h) if o then
    return;
  end;
  h.Set({ Text = "<b>Loading...</b>", Background = "#2EB070" });
  o = true;
end
});
Y.Card = _("Features", w, 2 * K + 0.6);
  for h, w in ipairs(q) do
  A = 0.35 + math.floor((h - 1) / 2) * K;
  E[h] = { Z(Y.Card, 0, A, 1.25, 1, H, utf8.char(10003)), Z(Y.Card, 0, A, 1.25, 1.02, x, w[1]), Z(Y.Card, 0, A + 1.3, 1.3, 0.88, R, w[2], l) };
end;
Y.Loader = _("Loader", C, 3.6);
Y.Code = Z(Y.Loader, 0.55, 0.35, 2.9000000000000004, 0.8, B, j, "#E8E9EE", true);
Y.Copy = Q:Button({ Parent = Y.Loader, Y = 0.8, Width = 3.4, Height = 2, Text = "Copy", Font = x, Background = "#2B2D35", BackgroundTransparency = 0, HoverTransparency = 0.15, PressTransparency = 0.3, Corner = 0.35, Callback = U });
Q:SetContentLines(N);
Q:OnResize(L);
end;
local L, j = Xu.Venyx, { Name = "Venyx", ShowTitle = false, Layout = "free" };
j.Style, j.Build = { TextScale = 1.15, LineHeight = 1.1, MinLines = N, MaxLines = 18, Padding = 0, BackgroundTransparency = 1, StrokeTransparency = 1, ScrollBarColor = Color3.fromRGB(170, 174, 184), TextColor = Color3.new(1, 1, 1), TextStrokeTransparency = 1 }, y;
L:Surface(j);
end)
