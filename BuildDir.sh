#!/bin/bash 

echo "Building Working Directroy:pp2024_P24iy" 

mkdir pp2024_P24iy
cd pp2024_P24iy
mkdir FileList 
mkdir job_submission 
mkdir PicoDstLambda_P24iy
mkdir STAR_Production

echo "Building Inputfile Directroy:pp2024_P24iy/FileList" 
cd FileList 
cp /gpfs01/star/pwg/fliu/production/pp2024/FileList/AllFile.list . 
cp /gpfs01/star/pwg/fliu/production/pp2024/FileList/split_AllFile.sh . 
chmod u+x split_AllFile.sh
echo "Making Input .lsit File" 
#./split_AllFile.sh 


#cd RunFileLists 
#ls 25* > FileList.txt 
#cd ../

cd ..
echo "Building Job Submission Directory:pp2024_P24iy/job_submission" 
cd job_submission 
mkdir error 
mkdir log 
mkdir output 

cp /gpfs01/star/pwg/fliu/production/pp2024/jobSubmission/array_job.sub .

cd ..
echo "Building Production Code Directroy:pp2024_P24iy/STAR_Production" 
cd STAR_Production 
cp /gpfs01/star/pwg/fliu/LL_Spin_Correlation/STAR_Production/run.csh .
chmod u+x run.csh 

cp -r /gpfs01/star/pwg/fliu/LL_Spin_Correlation/STAR_Production/StROOT_ProductionCode_wTrk . 
cd StROOT_ProductionCode_wTrk
rm -r .sl73_x8664_gcc485/

echo "Entering SL Container:"
echo "Please Enter the following commands:"
echo "Type: starver SL24y"  
echo "Type:cons" 
echo "Type:exit"

singularity shell --shell /usr/bin/csh -B /direct -B /star -B /afs -B /gpfs -B /sdcc/lustre02 /cvmfs/star.sdcc.bnl.gov/containers/rhic_sl7.sif csh




cd ../../


echo "----------To Check List:-------------------" 
echo "- pp2024_P24iy/STAR_Production/run.csh" 
echo "- pp2024_P24iy/STAR_Production/StROOT_ProductionCode/runPicoLambdaAnaMaker3.C" 
echo "- pp2024_P24iy/job_submission/array_job.sub" 



