-- hub step 38  50_system#2  (e107_91.lua line 23475, 13150 chars)
S("50_system#2", function() local L, l = Xu["Discord Webhook"], "https://media.discordapp.net/attachments/1181785068637790221/1551685385665380432/chilli.png?ex=6ab2df20&is=6ab18da0&hm=5ca4b16854493c689912c068c29354752a0f2ea0490d5b22cbd9acf7d26ed7eb&=&format=webp&quality=lossless";
      local K = L:Input("Webhook URL", "https://discord.com/api/webhooks/...", function(h) j.wr("ChilliLibrary/SAE_Webhook.txt", h);
    end);
    local h = j.rd("ChilliLibrary/SAE_Webhook.txt");
      if h then
        if h ~= "" then
        K:Set(h, true);
      end;
    end;
    P(L, "Ping @everyone", "whPing", false);
    h = D[20];
    local j = h.nostat;
      local function h() return(tostring(K.Value):match("^%s*(.-)%s*$"));
    end;
    local K, N, q, E, o = 0, { }, D[25], D[25], D[25];
    q.whSteal = true;
    E.whFuse = true;
    o.whFull = true;
      L:Dropdown("Notify On", { "Egg Stolen", "Egg Fused", "Inventory Full" }, { "Egg Stolen", "Egg Fused", "Inventory Full" }, function(E) local o, U, H = D[25], D[25], D[25];
      o.whSteal, U.whFuse, H.whFull = table.find(E, "Egg Stolen") ~= nil, table.find(E, "Egg Fused") ~= nil, table.find(E, "Inventory Full") ~= nil;
    end, true, "Pick which events post to the webhook");
    q = D[20];
      local function E(o) local U = D[20];
      N.rar = U.minRar(o);
    end;
    L:Dropdown("Webhook Min Rarity", q.RANY, "Any", E, false, "Only post eggs of this rarity and above");
      L:Slider("Webhook Min Value", 0, 0, 0, function(E) N.minV = E > 0 and E or nil;
    end, "log", nil, "Only post eggs worth at least this. Drag or type 250k, 50m, 1.5b");
    q = D[20];
      local function E(o) local U = D[20];
      N.sp = U.names(o);
    end;
    L:Dropdown("Webhook Eggs", q.eggList, { }, E, true, "Only post these eggs (empty = all)");
    local E = { };
    P(L, "Post Fished Eggs", "whFish", false);
      L:Slider("Fished Egg Min Value", 0, 0, 0, function(L) E.minV = L > 0 and L or nil;
    end, "log", nil, "Only post fished eggs worth at least this. Drag or type 250k, 50m, 1.5b");
    local L, o, U, H, x, R = request or http_request or syn and syn.request or http and http.request, { }, false, { }, { };
    local B = { };
      for Z = 0, 255, 1 do
      q = Z;
        for b = 1, 8, 1 do
        q = bit32.band(q, 1) == 1 and bit32.bxor(3988292384, bit32.rshift(q, 1)) or bit32.rshift(q, 1);
      end;
      B[Z] = q;
    end;
      local function Z(b, ju, Du) local mu = 4294967295;
        for zu = ju, Du, 1 do
        mu = bit32.bxor(B[bit32.band(bit32.bxor(mu, buffer.readu8(b, zu)), 255)], bit32.rshift(mu, 8));
      end;
      return bit32.bxor(mu, 4294967295);
    end;
      local function B(b, ju, Du) local mu = ju * 4 + 1;
      local zu = mu * Du;
      local gu = 2 + math.ceil(zu / 65535) * 5 + zu + 4;
      local Su, au = buffer.create(45 + gu + 12), 0;
        local function Tu(fu) buffer.writeu8(Su, au, fu);
        au += 1;
      end;
          local function fu(pu) for Wu = 24, 0, - 8 do
          Tu(bit32.band(bit32.rshift(pu, Wu), 255));
        end;
      end;
      local pu = { 137, 80, 78, 71, 13, 10, 26, 10 };
        for Wu, Wu in ipairs(pu) do
        Tu(Wu);
      end;
      fu(13);
      pu = au;
      fu(1229472850);
      fu(ju);
      fu(Du);
      local Wu = { 8, 6, 0, 0, 0 };
        for lu, lu in ipairs(Wu) do
        Tu(lu);
      end;
      fu(Z(Su, pu, au - 1));
      Wu = buffer.create(zu);
        for lu = 0, Du - 1, 1 do
        buffer.copy(Wu, lu * mu + 1, b, lu * ju * 4, ju * 4);
      end;
      fu(gu);
      pu = au;
      fu(1229209940);
      Tu(120);
      Tu(1);
      ju = 0;
        while ju < zu do
        mu = math.min(65535, zu - ju);
        Tu(ju + mu >= zu and 1 or 0);
        Tu(bit32.band(mu, 255));
        Tu(bit32.rshift(mu, 8));
        gu = bit32.band(bit32.bnot(mu), 65535);
        Tu(bit32.band(gu, 255));
        Tu(bit32.rshift(gu, 8));
        buffer.copy(Su, au, Wu, ju, mu);
        au += mu;
        ju = ju + mu;
      end;
      gu, Du = 1, 0;
        for b = 0, zu - 1, 1 do
        gu =(gu + buffer.readu8(Wu, b)) % 65521;
        Du =(Du + gu) % 65521;
      end;
      fu(Du * 65536 + gu);
      fu(Z(Su, pu, au - 1));
      fu(0);
      pu = au;
      fu(1229278788);
      fu(Z(Su, pu, au - 1));
      return buffer.tostring(Su);
    end;
      local function Z(b) if H[b] == nil then
        local ju, Du = pcall(function() local mu = z("AssetService"):CreateEditableImageAsync(Content.fromUri("rbxassetid://" .. b));
        local zu = mu.Size;
        local gu, Su, au = math.floor(zu.X), math.floor(zu.Y), mu:ReadPixelsBuffer(Vector2.zero, zu);
        pcall(mu.Destroy, mu);
        zu = math.min(1, 200 / math.max(gu, Su));
        local Tu, fu = math.max(1, math.floor(gu * zu)), math.max(1, math.floor(Su * zu));
        mu = buffer.create(Tu * fu * 4);
          for pu = 0, fu - 1, 1 do
          local Wu = math.min(Su - 1, math.floor(pu / zu));
            for Su = 0, Tu - 1, 1 do
            buffer.copy(mu,(pu * Tu + Su) * 4, au,(Wu * gu + math.min(gu - 1, math.floor(Su / zu))) * 4, 4);
          end;
        end;
        return B(mu, Tu, fu);
      end);
      H[b] = ju and type(Du) == "string" and Du or false;
    end;
    return H[b] or nil;
  end;
    local function H(B, b) local ju, Du = pcall(m.HttpGet, m, B);
    local mu, zu = pcall(T.JSONDecode, T, ju and Du or "");
    ju = mu and type(zu) == "table" and type(zu.data) == "table" and zu.data[1];
    B = type(ju) == "table" and ju.state == "Completed" and ju.imageUrl;
    return type(B) == "string" and(if b then
    B:find("/Image/", 1, true)
    else
    not b) and B or nil;
  end;
    local function B(b) if x[b] == nil then
    x[b] = H("https://thumbnails.roblox.com/v1/assets?assetIds=" .. b .. "&returnPolicy=PlaceHolder&size=420x420&format=Png&isCircular=false", true) or false;
  end;
  return x[b] or nil;
end;
  local function x() if R == nil then
  local b = D[1];
  R = H("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. b.UserId .. "&size=150x150&format=Png&isCircular=false") or false;
end;
local H = R or nil;
return H;
end;
  local function H() if U then
  return;
end;
U = true;
  while #o > 0 do
  local R, b = table.remove(o, 1), { Url = h(), Method = "POST" };
    if R.png then
    local ju = "Chilli" .. T:GenerateGUID(false):gsub("-", "");
    b.Headers = {["Content-Type"] = "multipart/form-data; boundary=" .. ju };
    b.Body = table.concat({ "--", ju, "\13\10Content-Disposition: form-data; name=\"payload_json\"\13\10Content-Type: application/json\13\10\13\10", T:JSONEncode(R.p), "\13\10--", ju, "\13\10Content-Disposition: form-data; name=\"files[0]\"; filename=\"egg.png\"\13\10Content-Type: image/png\13\10\13\10", R.png, "\13\10--", ju, "--\13\10" });
    else
    b.Headers = {["Content-Type"] = "application/json" };
    b.Body = T:JSONEncode(R.p);
  end;
  local ju, Du = pcall(L, b);
  b = ju and type(Du) == "table" and tonumber(Du.StatusCode);
    if b == 429 and(R.n or 0) < 3 then
    R.n =(R.n or 0) + 1;
    table.insert(o, 1, R);
    task.wait(3);
    elseif b ~= 200 then
      if b ~= 204 then
        if R.png then
        R.png, R.p.attachments = nil, nil;
        R.p.embeds[1].thumbnail = R.alt and { url = R.alt } or nil;
        table.insert(o, 1, R);
        else
        K += 1;
      end;
      else
      K += 1;
    end;
    else
    K += 1;
  end;
  task.wait(1.2);
  _("wst", j, { Posted = tostring(K), Waiting = tostring(#o) });
end;
U = false;
end;
local j = "  " .. utf8.char(183) .. "  ";
  local function K(U) local R = U >= 1000 and("%.0f"):format(U) or("%.2f"):format(U);
  local U, _ = R:match("^(%d+)(.*)$");
  return U:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. _ .. " kg";
end;
  local function U(R) local _ = D[34];
  local b, ju = _.Areas;
    if b then
    _ = D[34];
    ju = _.Areas.Directory;
    else
    ju = b;
  end;
  b = type(ju) == "table" and R and ju[R];
  return type(b) == "table" and tostring(b.DisplayName or R) or R and tostring(R) or "Field";
end;
  local function R() return L and h():match("^https://[%w%.]*discord[%w]*%.com/api/webhooks/%d+/[%w%-_]+/?%??[%w=&_%-]*$");
end;
  local function L(h, _) local b, ju = { }, D[1];
  b.name = ju.DisplayName;
  b.icon_url = x();
  h.author = b;
  ju, b = DateTime.now():ToIsoDate(), { };
  b.text, b.icon_url, h.timestamp = "TRINITY" .. j .. "Steal An Egg", l, ju;
  h.footer = b;
  local x, ju, Du = { username = "TRINITY", avatar_url = l, embeds = { h } }, _ and(Z(_)), _ and(B(_));
    if ju then
    h.thumbnail = { url = "attachment://egg.png" };
    x.attachments = { { id = 0, filename = "egg.png" } };
    elseif Du then
    h.thumbnail = { url = Du };
  end;
  b = D[25];
    if b.whPing then
    x.content, x.allowed_mentions = "@everyone", { parse = { "everyone" } };
  end;
  x.content =(x.content and x.content .. "\10" or "") .. game.JobId;
    if #o >= 20 then
    table.remove(o, 1);
  end;
  o[#o + 1] = { p = x, png = ju, alt = Du };
  task.spawn(H);
end;
local l = D[20];
  l.post = function(l, h, o, H) if not(R()) then
  return false;
end;
  task.spawn(function() local x = v(h.cat);
  local B, _ = x and x.Rarity and x.Rarity.Color, { };
    for Z, Z in ipairs(h.m) do
    _[#_ + 1] = i[Z] or Z;
  end;
  local i, Z, Z =("x%.2f"):format(h.s), D[22], tonumber(D[22]("Rec", "WeightKgForScale", h.cat, h.s));
  i = if Z then
  i .. j .. K(Z)
  else
  i;
  local K, b, ju, Du, mu, zu = x and(H and x.Egg and x.Egg.Icon or x.Icon), { title = l, color = typeof(B) == "Color3" and math.floor(B.R * 255 + 0.5) * 65536 + math.floor(B.G * 255 + 0.5) * 256 + math.floor(B.B * 255 + 0.5) or 9134335 }, table.concat, { }, h.n, w[h.r];
  Z, B =("**%s**%s%s"):format(mu, j, zu or "?"), I[118](C(h.v));
  x, zu, mu =("<:sae_value:1551645680718581871> **Value:** $%s/s"):format(I:Vy(B)),("<:sae_size:1551645444285800558> **Size:** %s"):format(i), #_ > 0 and table.concat(_, ", ");
  B, _ =("<:sae_mutation:1551677914146275478> **Mutation:** %s"):format(mu or "None"), I[118](U(o));
  I:ly(Du, 0, Z, x, zu, B,("<:sae_area:1551675973328441416> **Area:** %s"):format(I:Vy(_)));
  b.description = ju(Du, "\10");
  L(b, tonumber(tostring(K or ""):match("%d+")));
end);
end;
local j;
  task.spawn(function() local l = D[34];
  local K = l.Egg;
    if K then
      if K.CarryChanged then
        d(K.CarryChanged, function(l) if type(l) ~= "table" then
        return;
        elseif l.IsCarrying then
          if type(l.Uid) ~= "string" then
          return;
          elseif j then
            if j.r.Uid == l.Uid then
            return;
          end;
        end;
        else
        return;
      end;
      local K, h = next, D[18];
      local w, i = h();
        for h, h in K, w, i do
          if type(h) == "table" then
            if h.Uid == l.Uid then
            j = { r = h, area = l.AreaId };
            return;
          end;
        end;
      end;
    end);
  end;
end;
end);
q = D[20];
local l, K = q.onSteal, D[20];
  K.onSteal = function(K) if l then
  l(K);
end;
local l = D[25];
  if l.whSteal then
    if type(K) ~= "table" then
    return;
  end;
  else
  return;
end;
local h, w = j, K.AssetCategory;
j = nil;
K = h and(if w then
tostring(h.r.AssetCategory) == tostring(w)
  else
  not w) and h.r;
  l = K and Y(K) or w and Y({ }, w);
    if l then
    w = D[70];
      if w(N, l) then
      local j = D[20];
      local w, i = j.post, h and h.area or K and K.AreaId;
      w("Egg Stolen!", l, i);
    end;
  end;
end;
local j = D[20];
  j.fishPost = function(j) local l = D[25];
    if l.whFish then
      if type(j) ~= "table" then
      return;
    end;
    else
    return;
  end;
  l = Y(j);
    if l then
    j = D[70];
      if j(E, l) then
      local j = D[20];
      j.post("Egg Fished!", l, "Alien Biome");
    end;
  end;
end;
local j = false;
local l = Lu({ name = "WebhookFull", gap = 2 });
  l.on = function() local K = D[25];
  return K.whFull;
end;
  l.fn = function() local l = D[67];
  local K, h = l(), 0;
    for w in next, K and type(K.EggInventory) == "table" and K.EggInventory or { }, nil do
    h += 1;
  end;
  l = D[20];
  K = h >=(l.bagMax or 115);
    if K then
      if not(j) then
        if R() then
        local l, w = { title = "Egg Bag Full!", color = 16732245 }, D[20];
        l.description =("**Eggs:** %d / %d\10Place, hatch or sell to make room."):format(h, w.bagMax or 115);
        L(l);
      end;
    end;
  end;
  j = K;
end;
local L = { };
  for j in pairs(Q()) do
  L[j] = true;
end;
local j = Lu({ name = "Webhook", gap = 2 });
  j.on = function() local l = D[25];
  return l.whFuse;
end;
  j.fn = function() local j = D[67];
  local l = j();
  local K, h = l and type(l.FusionEggReward) == "table" and l.FusionEggReward;
    if K then
    h = K;
    else
    l = D[20];
    h = l.fuseRw;
  end;
  l = D[20];
  l.fuseRw = nil;
  l = h and h.Uid;
    if l then
      if L[l] then
      return;
    end;
    else
    return;
  end;
  L[l] = true;
  j = Q()[l] or h.Egg;
    if type(j) == "table" then
    K, l = Y(j), D[70];
      if l(N, K) then
      h = D[20];
      h.post("Egg Fused!", K, "Fuse machine", true);
    end;
  end;
end;
end)
