: Using internal library (HLW32_MC.LIB)
@Echo Off
Cls
If Not Exist ..\ALGODUMP.CPP Goto NotFound
If Not Exist ..\INCLUDE\*.H Goto NotFound
CD ..
If Exist HL-DUMP.EXE Del HL-DUMP.EXE
CL -DWIN32 HL-DUMP.CPP ALGODUMP.CPP -Fehl-dump.exe LIBS\HLW32_MC.LIB -link > HL-DUMP.LOG
If not ErrorLevel 1 Del HL-DUMP.LOG
If Exist HL-DUMP.OBJ Del HL-DUMP.OBJ
If Exist ALGODUMP.OBJ Del ALGODUMP.OBJ
CD PRIVATE
Echo Done!
Goto Exit
:NotFound
Echo ALGODUMP.CPP or INCLUDE\*.H files not found! Aborted.
:Exit
