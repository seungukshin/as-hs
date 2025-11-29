local AeroSpace = require('aerospace/aerospace')

aerospace = AeroSpace:new({'cmd'}, 't');

aerospace.hide_windows = {'Orion Preview'}

aerospace:bind({}, 'escape', function() aerospace:clear() end)
aerospace:bind({}, 'r', function() aerospace:run({'reload-config'}, nil); aerospace:clear() end)
aerospace:bind({}, 'd', function() aerospace:dump(); aerospace:clear() end)
aerospace:bind({}, 's', function() aerospace:replaceApps(); aerospace:clear() end)

aerospace:bind({'shift'}, 't', function() aerospace:changeLayout('tiles'); aerospace:clear() end)
aerospace:bind({'shift'}, 'a', function() aerospace:changeLayout('accordion'); aerospace:clear() end)
aerospace:bind({'shift'}, 'v', function() aerospace:changeLayout('vertical'); aerospace:clear() end)
aerospace:bind({'shift'}, 'h', function() aerospace:changeLayout('horizontal'); aerospace:clear() end)

aerospace:bind({}, 't', function() aerospace:run({'focus-back-and-forth'}, nil); aerospace:clear() end)

aerospace:bind({}, 'n', function() aerospace:nextWorkspace(); aerospace:clear() end)
aerospace:bind({}, 'p', function() aerospace:prevWorkspace(); aerospace:clear() end)

aerospace:bind({'alt'}, 'h', function() aerospace:run({'focus', 'left'}, nil); aerospace:clear() end)
aerospace:bind({'alt'}, 'j', function() aerospace:run({'focus', 'down'}, nil); aerospace:clear() end)
aerospace:bind({'alt'}, 'k', function() aerospace:run({'focus', 'up'}, nil); aerospace:clear() end)
aerospace:bind({'alt'}, 'l', function() aerospace:run({'focus', 'right'}, nil); aerospace:clear() end)

aerospace:bind({}, 'h', function() aerospace:run({'focus-monitor', 'left'}, nil); aerospace:clear() end)
aerospace:bind({}, 'j', function() aerospace:run({'focus-monitor', 'down'}, nil); aerospace:clear() end)
aerospace:bind({}, 'k', function() aerospace:run({'focus-monitor', 'up'}, nil); aerospace:clear() end)
aerospace:bind({}, 'l', function() aerospace:run({'focus-monitor', 'right'}, nil); aerospace:clear() end)

for i = 1, 10 do
  local key = tostring(i)
  if i > 9 then key = '0' end
  aerospace:bind({}, key, function() aerospace:run({'summon-workspace', key}, nil); aerospace:clear() end)
  aerospace:bind({'alt', 'shift'}, key, function() aerospace:moveFocusedWindowToWorkspace(key); aerospace:clear() end)
  aerospace:bind({'shift'}, key, function()
      aerospace:run({'move-node-to-workspace', key}, function()
	  aerospace:run({'summon-workspace', key}, nil)
      end)
      aerospace:clear()
  end)
  aerospace:bind({'alt'}, key, function() aerospace:run({'focus-monitor', key}, nil); aerospace:clear() end)
end
