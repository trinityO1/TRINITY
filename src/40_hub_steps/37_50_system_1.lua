-- hub step 37  50_system#1  (e107_91.lua line 23367, 4167 chars)
S("50_system#1", function() local L, l, K = Xu.Server, queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport, "local ok, on = pcall(function() return game:GetService(\"TeleportService\"):GetTeleportSetting(\"__ChilliAutoLoadScriptEnabled\") end)\10if ok and on == true then\10  if not game:IsLoaded() then game.Loaded:Wait() end\10  pcall(function() loadstring(game:HttpGet(\"https://raw.githubusercontent.com/trinityO1/TRINITY/main/TRINITY.lua\"))() end)\10end";
          local function h(N) pcall(function() a:SetTeleportSetting("__ChilliAutoLoadScriptEnabled", N == true);
        end);
          if N and l then
            if rawget(_G, "__ChilliAutoLoadQueued") ~= true then
              if pcall(l, K) then
              _G.__ChilliAutoLoadQueued = true;
            end;
          end;
        end;
      end;
        P(L, "Auto Load Script", "autoExec", true, function(K) h(K);
          if K then
            if not(l) then
              if M.ready then
              c("Auto Load", "This executor cannot queue a script for the next server");
            end;
          end;
        end;
      end);
      local l = D[20];
        l.beforeTeleport = function() local l = D[25];
        h(l.autoExec);
      end;
      local l = D[1];
        d(l.OnTeleport, function(K) if K == Enum.TeleportState.Started then
        local K = D[20];
        K.beforeTeleport();
      end;
    end);
    F(L, "Server Hop Mode", "hopMode", { "Most Players", "Random", "Least Players" }, "Least Players");
      L:Button("Server Hop", "Hop", function() task.spawn(D[20].hop);
    end);
    local K = L:Input("Job ID", "Paste a server Job ID...");
    K.Skip = true;
      L:Button("Join Job ID", "Join", function() local h = tostring(K.Value):match("%x+%-%x+%-%x+%-%x+%-%x+");
        if h then
        pcall(a.TeleportToPlaceInstance, a, m.PlaceId, h, D[1]);
        else
        c("Join Job ID", "Paste a valid Job ID first");
      end;
    end);
      L:Button("Copy Current Job ID", "Copy", function() pcall(setclipboard, m.JobId);
      c("Job ID Copied", m.JobId);
    end);
      L:Button("Rejoin Server", "Rejoin", function() pcall(a.TeleportToPlaceInstance, a, m.PlaceId, m.JobId, D[1]);
    end);
    local K, h = false, 0;
      local function N() local q, E = pcall(a.GetTeleportSetting, a, "__ChilliFinderAt");
      return q and tonumber(E) and os.time() - E < 120;
    end;
    l = D[1];
      d(l.OnTeleport, function() h = os.clock();
    end);
        P(L, "Auto Rejoin When Disconnect", "rejoin", true, function(L) Ju("kick", L and z("GuiService").ErrorMessageChanged, function(L) local l = tostring(L):lower();
          if K then
          return;
          else
          local L = D[20];
            if L.hopping then
            return;
            elseif l == "" then
            return;
            elseif l:find("teleport") then
            return;
            elseif l:find("full") then
            return;
            elseif l:find("ban") then
            return;
            elseif l:find("same account") then
            return;
            elseif l:find("duplicate") then
            return;
            elseif os.clock() - h < 60 then
            return;
            elseif os.clock() -(f.ChilliFinderJoinAt or - 10000) < 90 then
            return;
            elseif N() then
            return;
          end;
        end;
          local L, h = pcall(function() return z("GuiService"):GetErrorCode().Value;
        end);
          if L then
            if h >= 769 then
              if h <= 779 then
              return;
            end;
          end;
        end;
        K = true;
          task.spawn(function() local L = l:find("shut") or l:find("no longer") or l:find("closed");
            for l = 1, 1000, 1 do
              if N() then
              K = false;
              return;
            end;
              if L or l > 2 then
              pcall(a.Teleport, a, m.PlaceId, D[1]);
              else
              pcall(a.TeleportToPlaceInstance, a, m.PlaceId, m.JobId, D[1]);
            end;
            task.wait(L and 5 or 4);
          end;
        end);
      end);
    end);
  end)
