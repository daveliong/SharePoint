#-----------------------------------------------------------------------------------------------------------
# Description: This script will create a mega menu for RAC intranet site in SPO.
# Reference:
#	* Install pnp module https://docs.microsoft.com/en-us/powershell/sharepoint/sharepoint-pnp/sharepoint-pnp-cmdlets?view=sharepoint-ps 
#	* https://docs.microsoft.com/en-us/powershell/module/sharepoint-pnp/add-pnpnavigationnode?view=sharepoint-ps#examples
#	* https://mattipaukkonen.com/2018/08/22/manage-sharepoint-communication-sites-megamenu-with-csom-and-powershell/
#	* https://dev.to/uisce/pnp-powershell-adding-navigation-links-37nl
#	* https://www.comparitech.com/net-admin/powershell-cheat-sheet/
#-----------------------------------------------------------------------------------------------------------

#Variables
$IntranetSite =   "https://asggroupcrm.sharepoint.com"
$IntranetUrl =  $IntranetSite  #"enter URL"
$HRUrl = "$IntranetSite/sites/HR"
$AboutUsUrl = "$IntranetSite/sites/AboutUs"
$GoingWhereUrl = "$IntranetSite/sites/wherewearegoing"
$SharedServicesUrl = "$IntranetSite/sites/sharedservices"
$isMegaMenuDeleted = 'n'
$isAddMegaMenu = 'n'

#get accces to site
#Connect-SPOService -url $RACSite

function clearMegaMenu
{
	Write-Host -f yellow "Do you want to delete mega menu [y|n] ?:"
	$isMegaMenuDeleted = Read-Host
	
	try
	{
		if ($isMegaMenuDeleted.ToLower() -eq "y")
		{
			Write-Host "Clearing mega menu ..."
			#config links for mega menu
			$web = Get-PnPWeb
			$web.MegaMenuEnabled = $true #$false to disable, $true to enable
			$web.Update()
			Invoke-PnPQuery

			#clear links of any mega menu
			$nodes = Get-PnPNavigationNode -Location "QuickLaunch"
			foreach($node in $nodes) {  
				Remove-PnPNavigationNode -Force $node
			}
			
			Write-Host "Clearning menu done"
		}  
		else {
			Write-Host "Clearing mega menu has been cancel!"
		}
	}
	catch {
			Write-Host "Error Message on deleting mega menu! " + $Error[0].Exception.Message -ForegroundColor Red
	}
	
}

function addMegaMenu
{
	Write-Host -f yellow "Do you want to add mega menu [y|n] ?:"
	$isAddMegaMenu = Read-Host
	
	try
	{
		if ($isAddMegaMenu.ToLower() -eq "y")
		{
			#config links for mega menu
			$web = Get-PnPWeb
			$web.MegaMenuEnabled = $true #$false to disable, $true to enable
			$web.Update()
			Invoke-PnPQuery
			
			Write-Host "Adding quick launch menu links..."
			Add-PnPNavigationNode -Title "Home" -Url $IntranetUrl -Location "QuickLaunch"
			
			Write-Host "Adding link: $HRUrl"
			Add-PnPNavigationNode -Title "HR" -Url "https://asggroupcrm.sharepoint.com/sites/HR" -Location "QuickLaunch"
			#Add HR child menu links
			#[int]$intParentHR = $ParentHR  --NOT working
			#Write-Host "HR Parent ID: $ParentHR"
			#Add-PnPNavigationNode -Title "The Servo" -Url "https://servo.rac.com.au" -Location "QuickLaunch" -Parent <manually add number>
			
			
			#$ParentAbout = Add-PnPNavigationNode -Title "About RAC" -Url $AboutUsUrl -Location "QuickLaunch"
			#Write-Host "About Us Parent ID: $ParentAbout"
			
													
			Write-Host "Adding menu done"
		}
		else {
			Write-Host "Adding mega menu has been cancel!"
		}
	}
	catch {
		Write-Host "Error Message on adding mega menu! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

cls

Write-Host -f yellow "The SPO intranet site to add mega menu is $IntranetUrl - Is this correct [y|n] ?:"
$confirmResponse = Read-Host

if ($confirmResponse.ToLower() -eq "n")
{
	Write-Host -f yellow "Enter the SharePoint site URL:"
	$IntranetUrl = Read-Host

}

Connect-PnPOnline -Url $IntranetUrl -UseWebLogin
Write-Host "Connecting to $IntranetUrl ..."

clearMegaMenu
addMegaMenu








   





