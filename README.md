# LambdaTreeProduction

## Build Working Directory 
Move the file BuildDir.sh under some directory, e.g., SomeDir/production, where you would like to store the input and output. Then cd SomeDir/production directory, and 

```
chmod u+x BuildDir.sh
./BuildDir.sh
```
This script would generate the full working directory. It may takes a few minutes to complete the generation. 

When you see 

```
Entering SL Container:
Please Enter the following commands:
Type: starver SL24y
Type:cons
Type:exit
INFO:    Environment variable SINGULARITY_SHELL is set, but APPTAINER_SHELL is preferred
WARNING: Parameters to shell command are ignored
```
you are in the SL container, please 
```
starver SL24y
```
to load SL24y libiary 

```
cons
```
to complie analysis code 


```
exit
```
to exit the container. 
Now the the working directory is built as /SomeDir/production/pp2024_P24iy

# Modify the input and output directory
1.
```
cd /SomeDir/production/pp2024_P24iy/STAR_Production
```
View run.csh, and modify line 16: 
```
mv ./H* /gpfs01/star/pwg/fliu/production/pp2024/PicoDstLambda_P24iy_wTrk/
```
as 
```
mv ./H* /SomeDir/production/pp2024_P24iy/PicoDstLambda_P24iy/
```

2.
```
cd StROOT_ProductionCode_wTrk/
```
and view 
```
runPicoLambdaAnaMaker3.C
```
Modify line 43: 
```
 std::ifstream FileListTxt("/gpfs01/star/pwg/fliu/production/pp2024/FileList/RunFileLists/FileList.txt");
```
as 
```
std::ifstream FileListTxt("/SomeDir/production/pp2024_P24iy/FileList/RunFileLists/FileList.txt");
```
Modify line 64: 
```
input<<"/gpfs01/star/pwg/fliu/production/pp2024/FileList/RunFileLists/"<<AllList[InputFileIndex];
```
as 
```
input<<"/SomeDir/production/pp2024_P24iy/FileList/RunFileLists/"<<AllList[InputFileIndex];
```

3.
```
cd /SomeDir/production/pp2024_P24iy/job_submission/
```
view array_job.sub, and modify line 3:
```
executable  = /gpfs01/star/pwg/fliu/LL_Spin_Correlation/STAR_Production/run.csh
```
as 
```
executable  = /SomeDir/production/pp2024_P24iy/STAR_Production/run.csh
```
modify line 15: 
```
TransferInputFiles = /gpfs01/star/pwg/fliu/LL_Spin_Correlation/STAR_Production/StROOT_ProductionCode_wTrk
```
as 
```
TransferInputFiles = /SomeDir/production/pp2024_P24iy/STAR_Production/StROOT_ProductionCode_wTrk
```

and line 19: 
```
queue 161
```
as:
```
queue 3701
```
## Test: 
```
cd /SomeDir/production/pp2024_P24iy/STAR_Production/
```
and run 
```
./run.csh 0
```
This test may take around 7 mins. When the run is completed, check:/SomeDir/production/pp2024_P24iy/PicoDstLambda_P24iy/, you will see 
```
HRun25122005_00picoDstLambda.root.picoLambdaAnaMaker.root
```
## Submit job
```
cd /SomeDir/production/pp2024_P24iy/job_submission
```
and 
```
condor_submit array_job.sub
```






