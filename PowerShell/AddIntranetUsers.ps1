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

$RACIntranetSite = "https://$Domain.sharepoint.com/sites/intranet"
$HRSite 	= "https://$Domain.sharepoint.com/sites/HR"
$AboutUs	= "https://$Domain.sharepoint.com/sites/AboutUs"
$StrategySite = "https://$Domain.sharepoint.com/sites/wherewearegoing"
$SharedSvcSite = "https://$Domain.sharepoint.com/sites/sharedservices"
$SocialClubSite		= "https://racwa.sharepoint.com/sites/SocialClub"


$SPGroup 			= "Intranet Visitors"
$HRGroup 			= "HR Visitors"
$AboutUsGroup		= "About Us Visitors"
$StrategyGroup		= "Where we are going Visitors"
$SharedSvcGroup		= "Shared services Visitors"
$SocialClubGroup	= "Social Club Visitors"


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
			addUserToSPGroup $line $RACIntranetSite $SPGroup
			addUserToSPGroup $line $HRSite $HRGroup
			addUserToSPGroup $line $AboutUs $AboutUsGroup
			addUserToSPGroup $line $StrategySite $StrategyGroup
			addUserToSPGroup $line $SharedSvcSite $SharedSvcGroup
			addUserToSPGroup $line $SocialClubSite $SocialClubGroup
			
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
			removeUserFromSPGroup $line $RACIntranetSite $SPGroup
			removeUserFromSPGroup $line $HRSite $HRGroup
			removeUserFromSPGroup $line $AboutUs $AboutUsGroup
			removeUserFromSPGroup $line $StrategySite $StrategyGroup
			removeUserFromSPGroup $line $SharedSvcSite $SharedSvcGroup
			removeUserFromSPGroup $line $SocialClubSite $SocialClubGroup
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

Write-Host "Connecting to $RACIntranetSite ..."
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