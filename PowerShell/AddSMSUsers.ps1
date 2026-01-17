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

$SMSIntranetSite = "https://$Domain.sharepoint.com/sites/Ops-SalesMemberService2"
$CCSite 	= "https://$Domain.sharepoint.com/sites/Ops-SMS-ContactCentre"
$MSCSite	= "https://$Domain.sharepoint.com/sites/Ops-SMS-MemberServiceCentre"
$LearningSite = "https://$Domain.sharepoint.com/sites/Ops-SMS-ChangeLearning"
$FacilitiesSite = "https://$Domain.sharepoint.com/sites/Ops-SMS-Facilities"
$OpSite		= "https://racwa.sharepoint.com/sites/Ops-SMS-Operations"
$ToolkitSite = "https://racwa.sharepoint.com/sites/Ops-SMS-Toolkit"


$SPGroup 			= "Sales & Member Service Visitors"
$CCGroup 			= "SMS - Operations - Contact Centre Visitors"
$MSCGroup			= "SMS - Operations - Member Service Centre Visitors"
$LearningGroup		= "SMS - Operations Change and Learning Visitors"
$FacilitiesGroup	= "Ops - SMS - Facilities Visitors"
$OperationsGroup	= "Ops - SMS - Operations Visitors"
$ToolkitGroup		= "Ops - SMS - Toolkit Visitors"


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
			addUserToSPGroup $line $CCSite $CCGroup
			addUserToSPGroup $line $MSCSite $MSCGroup
			addUserToSPGroup $line $LearningSite $LearningGroup
			addUserToSPGroup $line $FacilitiesSite $FacilitiesGroup
			addUserToSPGroup $line $OpSite $OperationsGroup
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
			removeUserFromSPGroup $line $CCSite $CCGroup
			removeUserFromSPGroup $line $MSCSite $MSCGroup
			removeUserFromSPGroup $line $LearningSite $LearningGroup
			removeUserFromSPGroup $line $FacilitiesSite $FacilitiesGroup
			removeUserFromSPGroup $line $OpSite $OperationsGroup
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