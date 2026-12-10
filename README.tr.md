[English](README.md) · [Türkçe](README.tr.md)

# Claude Mascot

Windows'ta **Claude Code** için masaüstü anime maskotu. Ekranının köşesinde durur ve Claude Code her yanıtını bitirdiğinde sevinir. Taşıma ve sevinme animasyonları olan 21 karakter.

> Codex / ChatGPT sürümü için: [chatgpt-mascot](https://github.com/yusuft8/chatgpt-mascot)

## Kurulum

### [İndir — ZIP](https://github.com/yusuft8/claude-mascot/archive/refs/heads/main.zip)

1. ZIP dosyasını indir ve **Tümünü ayıkla** seçeneğini kullan.
2. Ayıklanan **claude-mascot-main** klasörünü aç ve **Install-Claude.cmd** dosyasına çift tıkla.
3. Maskotu açmak için **Start-Mascot.cmd** dosyasına çift tıkla.
4. Claude Code'u yeniden başlat.

Kurulum internet olmadan çalışır ve üç şey yapar:

- Karakterleri `%LOCALAPPDATA%\AnimeMascot\pets` klasörüne kopyalar.
- Maskot penceresini `%LOCALAPPDATA%\AnimeMascot` klasörüne kopyalar.
- `%USERPROFILE%\.claude\settings.json` dosyasına bir `Stop` hook'u ekler. Mevcut ayarların ve hook'ların korunur, dosyanın yedeği yanına kaydedilir.

## Kullanım

- Başka bir karakter seçmek ya da maskotu kapatmak için karaktere **sağ tıkla**.
- Yerini değiştirmek için **sürükle**. Sürüklerken taşıma animasyonu oynar.
- Claude Code bir yanıtı bitirdiğinde maskot birkaç saniye sevinir. Bunu görmek için maskot penceresinin açık olması gerekir.

## Anime Mascot Studio

Studio penceresi maskotla birlikte açılır. Maskota sağ tıklayıp **Anime Mascot Studio** seçeneğiyle de açabilirsin. Studio'da şunları yapabilirsin:

- Masaüstü karakterini seçmek. Seçimin bir sonraki açılışta hatırlanır.
- Bildirim sesini açıp kapatmak. Açıksa Claude Code bir yanıtı bitirdiğinde zil çalar.
- Kendi sesini seçmek (en fazla 10 MB, PCM WAV), dinlemek ya da varsayılan zile dönmek.
- Kurulu [Kaiwen Notify](https://github.com/ImtheKaiwen/kaiwen-notify) bağlantılarını dinlemek.
- Sevinme animasyonunu denemek.

Ayarlar `%LOCALAPPDATA%\AnimeMascot\studio.json` dosyasına kaydedilir.

## Güncelleme

En güncel ZIP'i indirip **Install-Claude.cmd** dosyasını yeniden çalıştır. Önceki karakter dosyaları `%LOCALAPPDATA%\AnimeMascot\pet-backups` klasörüne yedeklenir.

## Karakterler

| Karakter | Seri | Taşıma önizlemesi |
| --- | --- | --- |
| **Sora** | Özgün karakter | [GIF](assets/carry/gif/sora.gif) |
| **Roxy Migurdia** | *Mushoku Tensei* | [GIF](assets/carry/gif/roxy.gif) |
| **Sylphiette** | *Mushoku Tensei* | [GIF](assets/carry/gif/sylphiette.gif) |
| **Eris Boreas Greyrat** | *Mushoku Tensei* | [GIF](assets/carry/gif/eris.gif) |
| **Shinobu Kocho** | *Demon Slayer* | [GIF](assets/carry/gif/shinobu.gif) |
| **Kanao Tsuyuri** | *Demon Slayer* | [GIF](assets/carry/gif/kanao.gif) |
| **Nezuko Kamado** | *Demon Slayer* | [GIF](assets/carry/gif/nezuko.gif) |
| **Kanae Kocho** | *Demon Slayer* | [GIF](assets/carry/gif/kanae.gif) |
| **Suma** | *Demon Slayer* | [GIF](assets/carry/gif/suma.gif) |
| **Makio** | *Demon Slayer* | [GIF](assets/carry/gif/makio.gif) |
| **Mitsuri Kanroji** | *Demon Slayer* | [GIF](assets/carry/gif/mitsuri.gif) |
| **Hinatsuru** | *Demon Slayer* | [GIF](assets/carry/gif/hinatsuru.gif) |
| **Umi Asanagi** | *I Made Friends with the Second Prettiest Girl in My Class* | [GIF](assets/carry/gif/umi.gif) |
| **Yuu Amami** | *I Made Friends with the Second Prettiest Girl in My Class* | [GIF](assets/carry/gif/yuu.gif) |
| **Chinatsu Kano** | *Blue Box* | [GIF](assets/carry/gif/chinatsu.gif) |
| **Yor Forger** | *Spy × Family* | [GIF](assets/carry/gif/yor.gif) |
| **Nobara Kugisaki** | *Jujutsu Kaisen* | [GIF](assets/carry/gif/nobara.gif) |
| **Cha Hae-in** | *Solo Leveling* | [GIF](assets/carry/gif/cha-hae-in.gif) |
| **Hina Chono** | *Blue Box* | [GIF](assets/carry/gif/hina.gif) |
| **Maki Zenin (Awakened)** | *Jujutsu Kaisen* | [GIF](assets/carry/gif/maki.gif) |
| **Kaoruko Waguri** | *The Fragrant Flower Blooms with Dignity* | [GIF](assets/carry/gif/kaoruko.gif) |

## Proje hakkında

Özgün ve anime esinli maskotlardan oluşan bağımsız bir hayran projesi. Karakter adları ve tasarımları ilgili hak sahiplerine aittir. Sora özgün bir karakterdir.

Varsayılan bildirim zili, ImtheKaiwen'in [Kaiwen Notify](https://github.com/ImtheKaiwen/kaiwen-notify) projesinden alınmıştır ve MIT lisansıyla kullanılmaktadır (`companion/Kaiwen-LICENSE.txt`).
