#-----------------------------------------------------------------------------------------------------------
# Description: This script will add RAC corporate theme to SPO intranet site
# Reference:
#	1. Go to https://fabricweb.z5.web.core.windows.net/pr-deploy-site/refs/heads/master/theming-designer/index.html to generate the PowerShell code
#-----------------------------------------------------------------------------------------------------------

$RACAdminSite = "https://racwa-admin.sharepoint.com"
$RACPrimaryTheme = "RAC Intranet Theme"
$RACDefaultTheme = "RAC Default Intranet Theme"
$RACTeamTheme = "RAC Team Theme"

$PrimaryColours  = @{
	"themePrimary" = "#ffd100";
	"themeLighterAlt" = "#fffdf5";
	"themeLighter" = "#fff8d6";
	"themeLight" = "#fff1b3";
	"themeTertiary" = "#ffe366";
	"themeSecondary" = "#ffd61f";
	"themeDarkAlt" = "#e6bb00";
	"themeDark" = "#c29e00";
	"themeDarker" = "#8f7500";
	"neutralLighterAlt" = "#f8f8f8";
	"neutralLighter" = "#f4f4f4";
	"neutralLight" = "#eaeaea";
	"neutralQuaternaryAlt" = "#dadada";
	"neutralQuaternary" = "#d0d0d0";
	"neutralTertiaryAlt" = "#c8c8c8";
	"neutralTertiary" = "#bcc8d0";
	"neutralSecondary" = "#8294a2";
	"neutralPrimaryAlt" = "#546876";
	"neutralPrimary" = "#425563";
	"neutralDark" = "#33414c";
	"black" = "#253038";
	"white" = "#ffffff";
}

$TeamColours = @{
	"themePrimary" = "#0078d4";
	"themeLighterAlt" = "#f3f9fd";
	"themeLighter" = "#d0e7f8";
	"themeLight" = "#a9d3f2";
	"themeTertiary" = "#5ca9e5";
	"themeSecondary" = "#1a86d9";
	"themeDarkAlt" = "#006cbe";
	"themeDark" = "#005ba1";
	"themeDarker" = "#004377";
	"neutralLighterAlt" = "#f8f8f8";
	"neutralLighter" = "#f4f4f4";
	"neutralLight" = "#eaeaea";
	"neutralQuaternaryAlt" = "#dadada";
	"neutralQuaternary" = "#d0d0d0";
	"neutralTertiaryAlt" = "#c8c8c8";
	"neutralTertiary" = "#bcc8d0";
	"neutralSecondary" = "#8294a2";
	"neutralPrimaryAlt" = "#546876";
	"neutralPrimary" = "#425563";
	"neutralDark" = "#33414c";
	"black" = "#253038";
	"white" = "#ffffff";
}

$DefaultColours = @{
	"themePrimary" = "#425563";
	"themeLighterAlt" = "#f5f7f9";
	"themeLighter" = "#dae1e6";
	"themeLight" = "#bcc8d0";
	"themeTertiary" = "#8294a2";
	"themeSecondary" = "#546876";
	"themeDarkAlt" = "#3c4d5a";
	"themeDark" = "#33414c";
	"themeDarker" = "#253038";
	"neutralLighterAlt" = "#f8f8f8";
	"neutralLighter" = "#f4f4f4";
	"neutralLight" = "#eaeaea";
	"neutralQuaternaryAlt" = "#dadada";
	"neutralQuaternary" = "#d0d0d0";
	"neutralTertiaryAlt" = "#c8c8c8";
	"neutralTertiary" = "#bcc8d0";
	"neutralSecondary" = "#8294a2";
	"neutralPrimaryAlt" = "#546876";
	"neutralPrimary" = "#425563";
	"neutralDark" = "#33414c";
	"black" = "#253038";
	"white" = "#ffffff";
}


function AddTheme($ThemeTitle, $ThemeColours)
{
	Write-Host -f yellow "Do you want to add $ThemeTitle [y|n] ?:"
	$confirmResponse = Read-Host
		
	if ($confirmResponse.ToLower() -eq "y")
	{
		try
		{			
			Add-SPOTheme -Identity $ThemeTitle -Palette $ThemeColours  -IsInverted $false
			Write-Host "Adding $ThemeTitle was successful"
		}
		catch {
			Write-Host "Error Message on adding theme! " + $Error[0].Exception.Message -ForegroundColor Red
		}
	}
	else {
		Write-Host "Cancel adding $ThemeTitle"
	}
}

function RemoveTheme($ThemeTitle)
{
	try {
	
		Write-Host -f yellow "Do you want to remove $ThemeTitle [y|n] ?:"
		$confirmResponse = Read-Host

		if ($confirmResponse.ToLower() -eq "y")
		{
			Write-Host "Removing theme ..."
		
			Remove-SPOTheme -Identity $ThemeTitle
			Write-Host "Theme has been removed"
		}
		else {
			Write-Host "Cancel removing theme"
		}
		
	}
	catch {
		Write-Host "Error Message on removing theme! " + $Error[0].Exception.Message -ForegroundColor Red
	}
}

#------------ Main ---------------------------
cls

Write-Host -f yellow "The SPO admin site to add theme is $RACAdminSite - Is this correct [y|n] ?:"
$confirmResponse = Read-Host

if ($confirmResponse.ToLower() -eq "n")
{
	Write-Host -f yellow "Enter the SharePoint Admin site URL:"
	$RACAdminSite = Read-Host

}

Connect-SPOService -Url $RACAdminSite
Write-Host "Connecting to $RACAdminSite ..."
		
RemoveTheme $RACDefaultTheme
AddTheme $RACDefaultTheme $DefaultColours


#RemoveTheme $RACTeamTheme
#AddTheme $RACTeamTheme $TeamColours
