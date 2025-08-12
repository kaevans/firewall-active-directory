Connect-AzAccount
Select-AzSubscription -Subscription "67b654bd-3326-4664-a82d-addd4c711698"

# Variable definition
$ResourceGroupName = "rg-connectivity"
$Location = "centralus"

# Run the deployment
New-AzResourceGroupDeployment -ResourceGroupName $ResourceGroupName -Location $Location -TemplateFile ".\ad-firewall-rules.json" -TemplateParameterFile ".\ad-firewall-rules.parameters.json" -Verbose

# Once completed, review all the Policy settings and rules, then associate to an existing Firewall: #

#$fwpolicyname = "<<<Your AVD Firewall Policy Name>>>"
#$fwpolicyresourcegroup = "<<<Resource Group where the Policy has been created>>>"
#$fwname = "<<<Your Firewall Name>>>"
#$fwresourcegroup = "<<<Resource Group where the Azure Firewall is located>>>"

#$azFw = Get-AzFirewall -Name $fwname -ResourceGroupName $fwresourcegroup
#$azPolicy = Get-AzFirewallPolicy -Name $fwpolicyname -ResourceGroupName $fwpolicyresourcegroup

#$azFw.FirewallPolicy = $azPolicy.Id
#$azFw | Set-AzFirewall


