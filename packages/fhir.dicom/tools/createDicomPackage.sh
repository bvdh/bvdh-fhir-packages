#!/bin/sh

echo Download current docbook
rm -Rf dicom.nema.org
wget -r https://dicom.nema.org/medical/dicom/current/source/docbook/

echo remove old files
rm -Rf ../FHIRDicom/input/fsh/*
rm -Rf ../FHIRDicom/input/resources/*

echo create new files
python3 python/createDicomFhirResourcesFromDocBook.py --fsh_path FHIRDicom/input/fsh --resources_path FHIRDicom/input/resources

echo compiling FHIR package
sushi FHIRDicom

echo make package
rm -Rf ../current
mkdir ../current
mkdir ../current/package
cp FHIRDicom/input/resources/* ../current/package/
cp FHIRDicom/fsh-generated/resources/* ../current/package/
