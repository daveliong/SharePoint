Connect-SPOService -Url https://racwa-admin.sharepoint.com  
Set-SPOSite -Identity https://racwa.sharepoint.com/sites/SMS-OpsMemberServiceCentres -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://racwa.sharepoint.com/sites/SMS-OperationsContactCentre -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://racwa.sharepoint.com/sites/SMS-Operations-ChangeLearning -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://racwa.sharepoint.com/sites/SMS-Operations -DenyAddAndCustomizePages 0
