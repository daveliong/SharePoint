#-----------------------------------------------------------------------------------------------------------
# 	Description: This script will add user to a site
#
#	NOTE: The csv file ListUsers.csv must be in the same folder location is this script
#
# 	Reference:https://docs.microsoft.com/en-us/powershell/module/sharepoint-online/add-spouser?view=sharepoint-ps
#-----------------------------------------------------------------------------------------------------------

$CSVFile =  "ListUsers.csv"
$Domain =  "xxx" # "Add your domain here"
$RACAdminSite = "https://$Domain-admin.sharepoint.com"

$SMSIntranetSite = "https://$Domain.sharepoint.com/sites/MOT-MotoringAll"
$AutoSite 	= "https://$Domain.sharepoint.com/sites/MOT-AutoServices"
$BusTransSite	= "https://$Domain.sharepoint.com/sites/MOT-BusinessTransformation"
$LearningSite = "https://$Domain.sharepoint.com/sites/MOT-MotoringEnterprises"
$FacilitiesSite = "https://$Domain.sharepoint.com/sites/MOT-ProductMarketing"
$ToolkitSite = "https://racwa.sharepoint.com/sites/MOT-Road"


$SPGroup 			= "MOT - Motoring Visitors"
$AutoSvcGroup 	    = "MOT - Auto Services Visitors"
$MSCGroup			= "MOT - Business Transformation Visitors"
$LearningGroup		= "Motoring Enterprises Batteries & Tyres Visitors"
$FacilitiesGroup	= "MOT - Product & Marketing Visitors"
$ToolkitGroup		= "MOT - Roadside Patrols Visitors"


function removeUserFromSPGroup($username, $siteUrl, $groupname)
{
	try
	{	
		Remove-SPOUser -Site $siteUrl -LoginName $username -Group $groupname
		Write-Host "Finish removing user $username to $groupname ..."
	}
	catch {
		Write-Host "Error Message on removing user $username! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

function addUserToSPGroup($username, $siteUrl, $groupname)
{
	try
	{	
		Add-SPOUser -Site $siteUrl -LoginName $username -Group $groupname
		Write-Host "Finish ading user $username to $groupname ..."
	}
	catch {
		Write-Host "Error Message on adding user $username! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

function readCSVAddUser($csvfile)
{
	try
	{
		Write-Host "Opening CSV file: $csvfile"
		$file = Import-Csv -Path .\$csvfile #.\ListUsers.csv	# $csvfile
				
		foreach ($line in $file.username)
		{
			#$line.Read | out-host;
			Write-Host "Reading: $line"
			addUserToSPGroup $line $SMSIntranetSite $SPGroup
			addUserToSPGroup $line $AutoSite $AutoSvcGroup
			addUserToSPGroup $line $BusTransSite $MSCGroup
			addUserToSPGroup $line $LearningSite $LearningGroup
			addUserToSPGroup $line $FacilitiesSite $FacilitiesGroup
		
			addUserToSPGroup $line $ToolkitSite $ToolkitGroup
			
		}
	}
	catch {
		Write-Host "Error Message on reading CSV file $csvfile! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

function readCSVRemoveUser($csvfile)
{
	try
	{
		Write-Host "Opening CSV file: $csvfile"
		$file = Import-Csv -Path .\$csvfile #.\ListUsers.csv	# $csvfile
				
		foreach ($line in $file.username)
		{
			#$line.Read | out-host;
			Write-Host "Reading: $line"
			removeUserFromSPGroup $line $SMSIntranetSite $SPGroup
			removeUserFromSPGroup $line $AutoSite $AutoSvcGroup
			removeUserFromSPGroup $line $BusTransSite $MSCGroup
			removeUserFromSPGroup $line $LearningSite $LearningGroup
			removeUserFromSPGroup $line $FacilitiesSite $FacilitiesGroup
			
			removeUserFromSPGroup $line $ToolkitSite $ToolkitGroup
		}
	}
	catch {
		Write-Host "Error Message on reading CSV file $csvfile! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}


#------------ Main ------------------ 
cls
Write-Host -f yellow "The SPO tenant site to connect is $RACAdminSite - Is this correct [y|n]? :"
$confirmResponse = Read-Host

if ($confirmResponse.ToLower() -eq "n")
{
	Write-Host -f yellow "Enter the SharePoint  site URL:"
	$RACAdminSite = Read-Host

}
Write-Host "Logging into tenant site: $RACAdminSite ..."
Connect-SPOService -Url $RACAdminSite

Write-Host "Connecting to $SMSIntranetSite ..."
Write-Host -f yellow "Do you want to remove users [y|n]? :"
$confirmResponse = Read-Host
if ($confirmResponse.ToLower() -eq "y")
{
	readCSVRemoveUser $CSVFile
}

Write-Host -f yellow "Do you want to add users [y|n]? :"
$confirmResponse = Read-Host
if ($confirmResponse.ToLower() -eq "y")
{
	readCSVAddUser $CSVFile
}

Write-Host "Program ended"