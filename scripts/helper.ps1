# upload
gcloud storage cp `
  .\remote\taskfile.yaml `
  gs://public-artifacts/taskfile1.yaml `
  --content-type="text/yaml" `
  --cache-control="no-cache"

################
# Easy Procmon #
################

## get folder
get-process procmon -ea 0|stop-process
$myPath = $pwd.path
rm $myPath/scripts/trace1.pml

## launch procmon
procmon.exe `
  /Quiet `
  /Minimized `
  /Backingfile $myPath/scripts/trace1.pml

## run command
task --list

## stop procmon
procmon.exe /Terminate

## launch procmon with task config (must be made manually in the gui)
procmon.exe $myPath\scripts\trace1.pml `
    /LoadConfig $myPath/scripts/ProcmonConfiguration-task.pmc