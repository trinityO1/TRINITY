-- hub step 36  49_lang#1  (e107_91.lua line 23060, 9767 chars)
S("49_lang#1", function() local L, l, K = { c = { }, n = 0 }, setmetatable, { __mode = "k" };
  L.src = l({ }, K);
  K, l = setmetatable, { __mode = "k" };
  L.out = K({ }, l);
  K, l = setmetatable, { __mode = "k" };
  L.ph = K({ }, l);
  L.roots = { };
  local K, h, N, q, E, o = "https://chillihub.pro/lang/", { "English", "Ti\225\186\191ng Vi\225\187\135t", "Bahasa Indonesia", "Filipino", "\224\184\160\224\184\178\224\184\169\224\184\178\224\185\132\224\184\151\224\184\162", "Portugu\195\170s", "Fran\195\167ais", "\208\160\209\131\209\129\209\129\208\186\208\184\208\185", "\224\164\185\224\164\191\224\164\168\224\165\141\224\164\166\224\165\128", "\216\167\217\132\216\185\216\177\216\168\217\138\216\169", "Espa\195\177ol", "\228\184\173\230\150\135" }, { "en", "vi", "id", "fil", "th", "pt", "fr", "ru", "hi", "ar", "es", "zh" }, "ChilliLibrary/lang", D[20], D[20];
  E.L = L;
  o.LANGS = h;
    local function o(U, H) local x, R = { }, 0;
      local B = U:gsub("(%d+)([.,]?)(%d*)", function(Z, b, ju) if b ~= "" then
        if ju == "" then
        x[#x + 1] = Z;
        return "#" .. b;
      end;
    end;
    x[#x + 1] = Z .. b .. ju;
    return "#";
  end);
  U = #x > 0 and H[B];
    H = U and U:gsub("#", function() R += 1;
    local U = x[R] or "#";
    return U;
  end);
  return H;
end;
  local function U(H) local x = utf8.charpattern;
    local function R(B) local Z = utf8.codepoint(B);
      if Z < 128 then
      return B:upper();
    end;
    Z = if Z >= 224 and Z <= 254 and Z ~= 247 then
    Z - 32
    else
      if Z >= 256 and Z <= 382 then
        if Z % 2 == 1 ==(Z < 312 or Z > 329 and Z < 376) then
        Z - 1
        else
        Z
        else
          if Z == 417 then
          Z - 1
          else
            if Z == 432 then
            Z - 1
            else
              if Z >= 7680 and Z <= 7935 and Z % 2 == 1 then
              Z - 1
              else
                if Z >= 1072 and Z <= 1103 then
                Z - 32
                else
                  if Z >= 1104 then
                    if Z <= 1119 then
                    Z - 80
                    else
                    Z
                    else
                    Z;
                    return utf8.char(Z);
                  end;
                  return(H:gsub(x, R));
                end;
                  local function H(x, R) local B = R[x];
                    if B then
                    return B;
                  end;
                  local Z, b, ju = x:match("^(%s*)(.-)(%s*)$");
                  B = R[b] or o(b, R);
                    if B then
                    else
                      if b:find("%u") then
                        if b:find("%l") then
                        else
                          if not(L.U) then
                          L.U = { };
                            for o, Du in next, R, nil do
                            L.U[o:upper()] = Du;
                          end;
                        end;
                        B = L.U[b] and U(L.U[b]);
                      end;
                      else
                    end;
                  end;
                  return B and Z .. B .. ju or x;
                end;
                  local function o(U) local x = L.d;
                    if not x or U == "" then
                    return U;
                  end;
                  local R = L.c[U];
                    if R then
                    return R;
                  end;
                    R = U:find("<", 1, true) and U:gsub("([^<>]+)(<?)", function(B, Z) return H(B, x) .. Z;
                  end) or H(U, x);
                    if L.n > 4000 then
                    table.clear(L.c);
                    L.n = 0;
                  end;
                  L.c[U], L.n = R, L.n + 1;
                  return R;
                end;
                E = D[20];
                E.tr = o;
                  local function E(U) local H = o(L.src[U]);
                  L.out[U] = H;
                    if U.Text ~= H then
                    U.Text = H;
                  end;
                end;
                  local function U(H) if H:IsA("TextBox") then
                  L.ph[H] = L.ph[H] or H.PlaceholderText;
                  local x = o(L.ph[H]);
                    if H.PlaceholderText ~= x then
                    H.PlaceholderText = x;
                  end;
                  elseif H:IsA("TextLabel") or H:IsA("TextButton") then
                    if not(L.src[H]) then
                    L.src[H] = H.Text;
                      local function o() local x = H.Text;
                        if x == L.out[H] then
                        return;
                      end;
                      L.src[H] = x;
                        if L.d then
                        E(H);
                        else
                        L.out[H] = x;
                      end;
                    end;
                    H:GetPropertyChangedSignal("Text"):Connect(o);
                    E(H);
                  end;
                end;
              end;
                local function o(H) local x, R = H:GetDescendants(), 0;
                  for B = 1, #x, 1 do
                  H = x[B];
                    if L.src[H] then
                    E(H);
                    elseif L.d then
                    U(H);
                    elseif L.ph[H] then
                    H.PlaceholderText = L.ph[H];
                  end;
                  R += 1;
                    if R >= 250 then
                    task.wait();
                    R = 0;
                    else
                  end;
                end;
              end;
              local E = D[20];
                E.langRoot = function(E) if E then
                  if L.roots[E] then
                  return;
                end;
                else
                return;
              end;
              L.roots[E] = true;
                d(E.DescendantAdded, function(H) if L.d then
                  task.defer(function() if H.Parent then
                  U(H);
                end;
              end);
            end;
          end);
            if L.d then
            task.spawn(o, E);
          end;
        end;
            local function E() local function U(H) if H:IsA("ScreenGui") then
              if H:GetAttribute("ChilliRB") then
              local x = D[20];
              x.langRoot(H);
            end;
          end;
        end;
          for H, H in ipairs(M.par:GetChildren()) do
          U(H);
        end;
          if not(L.pc) then
            L.pc = d(M.par.ChildAdded, function(H) task.defer(U, H);
          end);
        end;
        local U = D[20];
        U.langRoot(M.dlg);
      end;
        local function U(H) if not(H) then
          if not(L.d) then
          return;
        end;
      end;
      L.d = H;
      L.c = { };
      L.n = 0;
      L.U = nil;
      E();
        for E in next, L.roots, nil do
          if E.Parent then
          task.spawn(o, E);
        end;
      end;
    end;
    local E = D[20];
      E.lang = function(E) local o = N[table.find(h, E) or 1];
        if L.code == o then
        return;
      end;
      pcall(makefolder, q);
      pcall(writefile, q .. ".txt", E);
      L.code = o;
        if o == "en" then
        return U(nil);
      end;
      E = q .. "/" .. o .. ".json";
        local function N(H) local x, R = pcall(T.JSONDecode, T, H);
          if x then
            if type(R) == "table" then
              if L.code == o then
              U(R);
              return true;
            end;
          end;
        end;
      end;
      local o, H = pcall(readfile, E .. ".v");
      L.have = isfile and isfile(E) and N(readfile(E)) and(o and tonumber(H) or 0) or nil;
      H = D[20];
      H.langSync();
    end;
    local N = D[20];
      N.langSync = function() local N = L.code;
      local E = tonumber(f.ChilliLangVer);
        if not N or N == "en" then
        return;
        elseif L.busy then
        return;
        elseif L.have then
        local o = not E;
          if o then
            if o then
            return;
          end;
          elseif E == L.have then
          return;
        end;
      end;
      L.busy = true;
        task.spawn(function() local o, H = pcall(m.HttpGet, m, K .. N .. ".js?v=" .. tostring(E or 0));
          if o then
            if type(H) == "string" then
              if H:sub(1, 1) == "{" then
                if L.code == N then
                local K, x = pcall(T.JSONDecode, T, H);
                  if K then
                    if type(x) == "table" then
                    U(x);
                    L.have = E or 0;
                    pcall(writefile, q .. "/" .. N .. ".json", H);
                    pcall(writefile, q .. "/" .. N .. ".json.v", tostring(L.have));
                  end;
                end;
              end;
            end;
          end;
        end;
        L.busy = false;
        o = tonumber(f.ChilliLangVer);
          if L.have then
            if o then
              if o ~= L.have then
              H = D[20];
              H.langSync();
            end;
          end;
        end;
      end);
    end;
    l = D[20];
    f.ChilliLangPing = l.langSync;
    local L = D[20];
      L.langUI = function() local L, l = pcall(readfile, q .. ".txt");
      l = if L then
        if type(l) == "string" then
        l:gsub(" %(BR%)$", "")
        else
        l
        else
        l;
        l = L and table.find(h, l) and l or "English";
        local K;
          K = M:TopPick(l, h, l, function(h) local N = D[20];
          N.lang(h);
          K(h);
        end);
          if l ~= "English" then
          L = D[20];
          L.lang(l);
        end;
      end;
    end)
