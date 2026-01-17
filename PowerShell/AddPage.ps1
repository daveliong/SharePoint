# ---------------------------------------------------------------------------------------------------

#Reference:
#	1. 
# ---------------------------------------------------------------------------------------------------
Add-Type -Path "C:\Projects\Intranet\SMS\Assemblies\Microsoft.SharePoint.dll"
Add-Type -Path "C:\Projects\Intranet\SMS\Assemblies\Microsoft.SharePoint.Client.ServerRuntime.dll"


$url = "https://racwa.sharepoint.com/sites/sharedservices"
[Microsoft.SharePoint.Client.ClientContext] $ctx = New-Object Microsoft.SharePoint.Client.ClientContext($url)

$UserName = "saliong0d@rac.com.au"
Write-Host -f yellow "Please enter your password :"
$Password = Read-Host

function getLogin()
{
	$securePassword = ConvertTo-SecureString $Password -AsPlainText -Force
	$ctx.Credentials = New-Object Microsoft.SharePoint.Client.SharePointOnlineCredentials($UserName, $securePassword)
}


$securePassword = ConvertTo-SecureString $Password -AsPlainText -Force
$creds = New-Object Microsoft.SharePoint.Client.SharePointOnlineCredentials($UserName, $securePassword)  
$ctx.credentials = $creds 


$site = $ctx.Site
Write-Host "$site "
$web = $site.RootWeb
$ctx.Load($web)
$ctx.ExecuteQuery()

Write-Host "program ended."