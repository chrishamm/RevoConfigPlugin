; create the nozzle configuration variables unless config.g is being run again
if !exists(global.nozzleDiameter)
  global nozzleDiameter = 0.4
  global nozzleHighFlow = false
  global nozzleHardened = false
  global revoExtruder = param.D
  global revoHeater = param.H
  global revoFan = param.F
else
  set global.revoExtruder = param.D
  set global.revoHeater = param.H
  set global.revoFan = param.F

; define the last selected tool, restore-tool.g is not shipped so that plugin updates keep it
if fileexists("0:/sys/revo/restore-tool.g")
  M98 P"revo/restore-tool.g"
else
  M98 P"revo/define-tool.g" S0.4 R1
