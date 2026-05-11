
!=========================================================================
!
!  Change the present directory to the OFFPIPE 3 programs directory. This
!  step is required. The batch-mode shell program must be run from within
!  OFFPIPE 3's programs directory.
!
cd "c:\program files (x86)\offpipe 3"
!
!  Run the batch mode shell program for OFFPIPE 3 using the input data
!  files whose names are listed in the file "LISTFILE.TXT".
!
offpipe_batch ,listfile.txt
!
!=========================================================================
!
!  In the above example, the specified "list-file" runs OFFPIPE 3 using
!  several of the example input data files supplied with OFFPIPE 3 when it
!  is installed on your computer.  You can create a different list-file
!  using your own input data files, and give it a name that is more project
!  specific and relevant to your analyses.
!
!  OFFPIPE 3 looks for the list-file in your input data directory which is:
!
!      "Documents\OFFPIPE 3\Data\..."
!
!  If the list-file is stored in a sub-directory of your input data direct-
!  ory, you must include the sub-directory path in the name of your "list-
!  file"; as in the following example:
!
!      "offpipe_batch ,project ABC\task 1\listfile.txt"
!
!  The 1st command line argument for OFFPIPE_BATCH.EXE has been omitted
!  in the above example, because this example uses the default location for
!  OFFPIPE 3's "path-file". This path-file tells OFFPIPE 3 the paths and
!  names of the directories assigned by Windows for OFFPIPE 3's input/-
!  output, program and scratch files. The default location for the file
!  "pathfile.v30" is:
!
!      "C:\users\public\offpipe 3\program files\".
!
!  If the path file were in some other location, it could be accessed
!  using a command similar to the following:
!
!      "offpipe_batch "C:\users\<your Windows user ID>\documents\offpipe 3\...
!
!                          ...program files\path_file.v30, listfile.txt"
!
!  This command references the back-up copy of your path-file which is
!  created by OFFPIPE 3 in your personal OFFPIPE 3 input/output directory.
!
!=========================================================================
