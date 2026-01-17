$domain = "xxx" #Enter domain here
Connect-SPOService -Url https://xxx-admin.sharepoint.com  
Set-SPOSite -Identity https://xxx.sharepoint.com/sites/SMS-OpsMemberServiceCentres -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://xxx.sharepoint.com/sites/SMS-OperationsContactCentre -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://xxx.sharepoint.com/sites/SMS-Operations-ChangeLearning -DenyAddAndCustomizePages 0
Set-SPOSite -Identity https://xxx.sharepoint.com/sites/SMS-Operations -DenyAddAndCustomizePages 0
