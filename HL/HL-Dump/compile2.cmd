: ATTENTION! PUBLIC DUMPER (without HL_CODE() data dumping)
: ---------------------------------------------------------
: Using internal library (HLW32_MC.LIB)
@Echo Off
Cls
If Not Exist INCLUDE\*.H Goto NotFound
If Exist HL-DUMP.EXE Del HL-DUMP.EXE
CL -DPUBLIC_DUMPER -DWIN32 HL-DUMP.CPP -Fehl-dump.exe LIBS\HLW32_MC.LIB -link > HL-DUMP.LOG
If not ErrorLevel 1 Del HL-DUMP.LOG
If Exist HL-DUMP.OBJ Del HL-DUMP.OBJ
Echo Done!
Goto Exit
:NotFound
Echo INCLUDE\*.H files not found! Aborted.
:Exit
