#-----------------------------------------------------------------------------------------------------------
# Description: This script will add a site design template
#
# Pre-requisite:
#	1. Upload the following images to SPO https://$Domain.sharepoint.com/SiteAssets/CommunicationSite.png & https://$Domain.sharepoint.com/SiteAssets/TeamSite.png
#	2. Upload /SiteAssets/RAClogo.png
#	
# Reference:
#	1. https://docs.microsoft.com/en-us/sharepoint/dev/declarative-customization/site-design-json-schema#join-a-hub-site
#	2. https://docs.microsoft.com/en-us/sharepoint/dev/declarative-customization/site-design-overview
#	3. https://docs.microsoft.com/en-us/sharepoint/dev/declarative-customization/site-design-powershell
#	4. https://docs.microsoft.com/en-us/sharepoint/dev/declarative-customization/site-design-json-schema

# NOTE:
#	The exported $tempFile has the Hub ID value that can be copy and paste into the $JSONFile & $TeamJSONFile
#-----------------------------------------------------------------------------------------------------------

$tempFile = "c:\temp\HubsiteInfo.txt"
$JSONFile =  "C:\Users\liong0d\RACWA\RAC - Intranet Project - General\Development\Scripts\SiteTemplate.json"
$TeamJSONFile = "C:\Users\liong0d\RACWA\RAC - Intranet Project - General\Development\Scripts\TeamTemplate.json"

$Domain = "racwa"
$RACAdminSite = "https://$Domain-admin.sharepoint.com"
$RACIntranetSite = "https://$Domain.sharepoint.com"

#--- Site template config
#64 = Team site | 68 - Communication site
$TeamSiteId = "64"
$CommSiteId = "68"

$CommSitePreviewPic = "https://$Domain.sharepoint.com/SiteAssets/CommunicationSite.png"
$TeamSitePreviewPic = "https://$Domain.sharepoint.com/SiteAssets/TeamSite.png"

$CommSiteTemplateId = "51d8b763-813b-4652-99c3-3d21adf9cceb" #Add the Team site template ID here after Team site template has been created
$TeamSiteTemplateId = "f82e8e9c-8a8b-4950-a324-3e5d25e1557d" #Add the Team site template ID here after Team site template has been created

function addSiteTemplate ($TemplateTitle, $Description, $jsonScriptFile, $webTemplate, $previewImageUrl, $previewAltText)
{
	try 
	{	
		Write-Host "Creating template site for $TemplateTitle. Template : $webTemplate"
		$jsonFileContent =  Get-Content $jsonScriptFile -Raw
		$siteScript = Add-SPOSiteScript -Title $TemplateTitle -Content $jsonFileContent | Select -First 1 Id
		Add-SPOSiteDesign -SiteScripts $siteScript.Id -Title $TemplateTitle -webTemplate $webTemplate -Description $Description -PreviewImageUrl $previewImageUrl -PreviewImageAltText $previewAltText
		
		Write-Host -f green "Adding $TemplateTitle has been successful."
		Write-Host -f red "NOTE: Please record the ID of the $TemplateTitle site template into this script for rollback purpose if you need to delete this template. Also use Get-SPOSiteDesign PowerShell cmdlet."
	}
	catch {
		Write-Host "Error Message on adding site template! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

function removeSiteTemplate($TmpSiteId)
{
	try {
		Remove-SPOSiteDesign $TmpSiteId
		Write-Host -f green "Removing site design template ID: $TmpSiteId has been successful."
	}
	catch {
		Write-Host "Error Message on removing site template! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}


#------------ Main ---------------------------
cls

Write-Host -f yellow "The SPO site to add site template is $RACAdminSite - Is this correct [y|n]? :"
$confirmResponse = Read-Host

if ($confirmResponse.ToLower() -eq "n")
{
	Write-Host -f yellow "Enter the SharePoint  site URL:"
	$RACAdminSite = Read-Host

}

Connect-SPOService -Url $RACAdminSite
Write-Host "Connecting to $RACAdminSite ..."

Write-Host -f yellow "Do you want to delete a communication site template [y|n]? :"
$confirmResponse = Read-Host
if ($confirmResponse.ToLower() -eq "y")
{
	removeSiteTemplate $CommSiteTemplateId
}

Write-Host -f yellow "Do you want to delete a team site template [y|n]? :"
$confirmResponse = Read-Host
if ($confirmResponse.ToLower() -eq "y")
{
	removeSiteTemplate $TeamSiteTemplateId
}


Write-Host "Getting hub site info and exporting it to $tempFile ..."
Get-SPOHubSite > $tempFile

Write-Host -f yellow "The exported $tempFile has the Hub ID value that can be copy and paste into the $JSONFile & $TeamJSONFile  Have you done this [y|n]? :"
$confirmResponse = Read-Host
if ($confirmResponse.ToLower() -eq "y")
{
	Write-Host -f yellow "Are you ready to create a new communication site design template [y|n]? :"
	$confirmResponse = Read-Host
	if ($confirmResponse.ToLower() -eq "y")
	{
		addSiteTemplate "RAC Communication Site" "Use this communicatoin site template for sharing corporate news & events to the organisation." $JSONFile $CommSiteId $CommSitePreviewPic "RAC Communication Site preview"
	}
	else {
		Write-Host "Cancel creating a new communication site design template!"
	}
	
	Write-Host -f yellow "Are you ready to create a new team site design template [y|n]? :"
	$confirmResponse = Read-Host
	if ($confirmResponse.ToLower() -eq "y")
	{
		addSiteTemplate "RAC Team Site" "Use this team site template for department team collaborations and projects." $TeamJSONFile $TeamSiteId $TeamSitePreviewPic "RAC Teaam Site preview"
	}
	else {
		Write-Host "Cancel creating a new team site design template!"
	}
	
	
}
else {
	Write-Host "Cancel operation!"
}


