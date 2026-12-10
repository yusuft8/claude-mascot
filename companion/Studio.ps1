# Loaded by Mascot.ps1 in the same WPF dispatcher as the desktop companion.
$studio = [Windows.Markup.XamlReader]::Parse(@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" Title="Anime Mascot Studio" SizeToContent="Height" Width="430" ResizeMode="CanMinimize" WindowStartupLocation="CenterScreen" Background="#171724" Foreground="#F6F1FF" FontFamily="Segoe UI">
  <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="26">
    <TextBlock Text="Anime Mascot Studio" FontSize="27" FontWeight="SemiBold" Margin="0,0,0,16"/>
    <Border Background="#302C46" CornerRadius="14" Padding="12">
      <StackPanel><Image Name="Portrait" Height="154" Stretch="Uniform"/><TextBlock Name="CharacterName" FontSize="19" FontWeight="SemiBold" HorizontalAlignment="Center"/></StackPanel>
    </Border>
    <Label Name="CharacterLabel" Foreground="#D5CDEB" Padding="0,14,0,5"/>
    <ComboBox Name="Character" DisplayMemberPath="Name" Padding="8,5"/>
    <Separator Margin="0,16"/>
    <TextBlock Name="SoundHeading" FontSize="17" FontWeight="SemiBold"/>
    <CheckBox Name="Sound" Foreground="#F6F1FF" Margin="0,10,0,6"/>
    <TextBlock Name="SoundName" Foreground="#D5CDEB" TextTrimming="CharacterEllipsis"/>
    <WrapPanel Margin="0,6,0,10">
      <Button Name="ChooseSound" Padding="8,4" Margin="0,0,5,2"/>
      <Button Name="ListenSound" Padding="8,4" Margin="0,0,5,2"/>
      <Button Name="ResetSound" Padding="8,4" Margin="0,0,0,2"/>
    </WrapPanel>
    <CheckBox Name="Receive" Foreground="#F6F1FF" Margin="0,0,0,10"/>
    <TextBlock Name="Feedback" Foreground="#F4BCBD" TextWrapping="Wrap"/>
    <Button Name="Preview" Padding="10,7" Background="#DBCEFF" Foreground="#211B30"/>
  </StackPanel></ScrollViewer>
</Window>
'@)
$tr = [Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName -eq 'tr'
function Studio-Text($english,$turkish) { if ($tr) { $turkish } else { $english } }
$picker = $studio.FindName('Character')
$portrait = $studio.FindName('Portrait')
$sound = $studio.FindName('Sound')
$receive = $studio.FindName('Receive')
$feedback = $studio.FindName('Feedback')
$studio.FindName('CharacterLabel').Content = Studio-Text 'Desktop character' 'Masaüstü karakteri'
$studio.FindName('CharacterLabel').Target = $picker
$studio.MaxHeight = [Windows.SystemParameters]::WorkArea.Height
$studio.FindName('SoundHeading').Text = Studio-Text 'Notification sound' 'Bildirim sesi'
$sound.Content = Studio-Text 'Play on completion' 'Tur bitince çal'
$chooseSound = $studio.FindName('ChooseSound')
$listenSound = $studio.FindName('ListenSound')
$resetSound = $studio.FindName('ResetSound')
$chooseSound.Content = Studio-Text 'Choose WAV…' 'WAV seç…'
$listenSound.Content = Studio-Text 'Listen' 'Dinle'
$resetSound.Content = Studio-Text 'Use default' 'Varsayılana dön'
$receive.Content = Studio-Text 'Listen to installed Kaiwen hooks' 'Kurulu Kaiwen bağlantılarını dinle'
$preview = $studio.FindName('Preview')
$preview.Content = Studio-Text 'Preview celebration' 'Sevinme animasyonunu dene'
$prefPath = Join-Path $eventRoot 'studio.json'
$prefs = $null
try { $prefs = [IO.File]::ReadAllText($prefPath) | ConvertFrom-Json } catch {}
$defaultAudio = [Convert]::FromBase64String([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Kaiwen.wav.b64')))
function Set-StudioSound([string]$path) {
    $bytes = $defaultAudio
    $label = Studio-Text 'Default chime · Kaiwen Notify' 'Varsayılan zil · Kaiwen Notify'
    if ($path) {
        $file = Get-Item -LiteralPath $path -ErrorAction Stop
        if ($file.Extension -ine '.wav' -or $file.Length -gt 10MB) { throw 'Unsupported file' }
        $bytes = [IO.File]::ReadAllBytes($file.FullName)
        $label = $file.Name
        if ($bytes.Length -lt 44 -or [Text.Encoding]::ASCII.GetString($bytes,0,4) -ne 'RIFF' -or [Text.Encoding]::ASCII.GetString($bytes,8,4) -ne 'WAVE') { throw 'Invalid WAV' }
        $pcm = $false
        $hasData = $false
        for ($offset = 12; $offset + 8 -le $bytes.Length;) {
            $chunk = [Text.Encoding]::ASCII.GetString($bytes,$offset,4)
            $size = [long][BitConverter]::ToUInt32($bytes,$offset+4)
            $offset += 8
            if ($offset + $size -gt $bytes.Length) { throw 'Truncated WAV' }
            if ($chunk -eq 'fmt ' -and $size -ge 16) { $pcm = [BitConverter]::ToUInt16($bytes,$offset) -eq 1 }
            if ($chunk -eq 'data' -and $size -gt 0) { $hasData = $true }
            $offset += $size + ($size % 2)
        }
        if (!$pcm -or !$hasData) { throw 'Expected PCM WAV' }
    }
    $nextStream = [IO.MemoryStream]::new($bytes)
    $nextPlayer = [Media.SoundPlayer]::new($nextStream)
    try { $nextPlayer.Load() } catch { $nextPlayer.Dispose(); $nextStream.Dispose(); throw }
    if ($script:player) { $script:player.Stop(); $script:player.Dispose(); $script:stream.Dispose() }
    $script:player = $nextPlayer
    $script:stream = $nextStream
    $script:soundPath = $path
    $studio.FindName('SoundName').Text = $label
    $resetSound.IsEnabled = [bool]$path
}
function Play-StudioSound {
    try { $player.Play() } catch { $feedback.Text = Studio-Text 'Could not play this sound.' 'Bu ses çalınamadı.' }
}
$script:listener = $null
$script:recentKaiwen = @{}
function Save-Studio {
    $temp = $prefPath + '.' + [guid]::NewGuid() + '.tmp'
    try {
        $state = @{character=$picker.SelectedItem.Name; sound=$sound.IsChecked; receive=$receive.IsChecked; soundPath=$script:soundPath}
        [IO.File]::WriteAllText($temp, ($state | ConvertTo-Json -Compress))
        if ([IO.File]::Exists($prefPath)) { [IO.File]::Replace($temp,$prefPath,[NullString]::Value) }
        else { [IO.File]::Move($temp,$prefPath) }
    } catch { $feedback.Text = Studio-Text 'Could not save preferences.' 'Tercihler kaydedilemedi.' }
    finally { if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) } }
}
function Invoke-Celebration([bool]$playSound) {
    $script:celebrateUntil = [DateTime]::UtcNow.AddSeconds(3)
    $script:frame = 0
    if ($playSound -and $sound.IsChecked) { Play-StudioSound }
}
function Set-KaiwenListener {
    if ($script:listener) { $script:listener.Dispose(); $script:listener = $null }
    $feedback.Text = ''
    if ($receive.IsChecked) {
        $socket = [Net.Sockets.UdpClient]::new()
        try {
            $socket.ExclusiveAddressUse = $true
            $port = if ($SelfTest) { 0 } else { 47451 }
            $socket.Client.Bind([Net.IPEndPoint]::new([Net.IPAddress]::Loopback,$port))
            $script:listener = $socket
        } catch {
            $socket.Dispose()
            $receive.IsChecked = $false
            $feedback.Text = Studio-Text 'The listener is busy. Exit Kaiwen Notify in the tray and try again.' 'Bildirim bağlantısı kullanımda. Kaiwen Notify uygulamasını sistem tepsisinden kapatıp tekrar dene.'
        }
    }
}
function Read-KaiwenEvents {
    if (!$script:listener) { return }
    $from = [Net.IPEndPoint]::new([Net.IPAddress]::Any,0)
    for ($i=0; $i -lt 16 -and $script:listener.Available; $i++) {
        try {
            $bytes = $script:listener.Receive([ref]$from)
            if ($bytes.Length -gt 2048) { continue }
            $msg = [Text.Encoding]::UTF8.GetString($bytes) | ConvertFrom-Json -ErrorAction Stop
            if ($msg.source -notin 'claude','codex','antigravity' -or $msg.kind -ne 'completed' -or $msg.agent -or ($msg.hook -and $msg.hook -ne 'Stop')) { continue }
            $now = [DateTime]::UtcNow
            $last = $script:recentKaiwen[$msg.source]
            if ($last -and ($now - $last).TotalMilliseconds -lt 650) { continue }
            $script:recentKaiwen[$msg.source] = $now
            Invoke-Celebration $true
        } catch { continue }
    }
}
$picker.ItemsSource = $pets
$picker.SelectedIndex = 0
foreach ($candidate in $pets) { if ($candidate.Name -eq $prefs.character) { $picker.SelectedItem = $candidate; break } }
$sound.IsChecked = [bool]$prefs.sound
$receive.IsChecked = [bool]$prefs.receive
Set-KaiwenListener
try { Set-StudioSound $prefs.soundPath } catch {
    Set-StudioSound ''
    $feedback.Text = Studio-Text 'Saved sound unavailable. Using the default chime.' 'Kayıtlı ses açılamadı. Varsayılan zil kullanılıyor.'
}
$chooseSound.Add_Click({
    $dialog = [Microsoft.Win32.OpenFileDialog]::new()
    $dialog.Filter = 'PCM WAV (*.wav)|*.wav'
    if ($dialog.ShowDialog($studio) -ne $true) { return }
    try {
        Set-StudioSound $dialog.FileName
        $feedback.Text = ''
        Save-Studio
    } catch {
        $feedback.Text = Studio-Text 'Choose a readable PCM WAV file up to 10 MB.' 'En fazla 10 MB boyutunda, okunabilir bir PCM WAV dosyası seç.'
    }
})
$listenSound.Add_Click({ Play-StudioSound })
$resetSound.Add_Click({ Set-StudioSound ''; $feedback.Text = ''; Save-Studio })
$picker.Add_SelectionChanged({ if ($picker.SelectedItem) { Set-Pet $picker.SelectedItem; Save-Studio } })
$sound.Add_Click({ Save-Studio })
$receive.Add_Click({ Set-KaiwenListener; Save-Studio })
$preview.Add_Click({ Invoke-Celebration $true })
$studio.Add_Closing({ param($sender,$e) if (!$script:closingMascot) { $e.Cancel=$true; $studio.Hide() } })
