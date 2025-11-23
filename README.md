# no1-multicharacter

Professional multicharacter system for FiveM PVP servers. This script allows players to create and manage multiple characters.

**Türkçe**: FiveM PVP sunucuları için geliştirilmiş profesyonel multicharacter (çoklu karakter) sistemi. Bu script, oyuncuların birden fazla karakter oluşturmasına ve yönetmesine olanak tanır.

---

## 📋 Features / Özellikler

- ✅ **Multi-Framework Support / Çoklu Framework Desteği**: Fully compatible with ESX, QB-Core, and QBX-Core frameworks
- ✅ **Automatic Character Management / Otomatik Karakter Yönetimi**: Automatic character creation and loading for players
- ✅ **Appearance System Integration / Görünüm Sistemi Entegrasyonu**: Compatible with many popular appearance/clothing systems
- ✅ **Customizable Configuration / Özelleştirilebilir Yapılandırma**: Easy configuration and customization options
- ✅ **Debug Mode / Debug Modu**: Detailed logging system for development and troubleshooting
- ✅ **Modern Code Structure / Modern Kod Yapısı**: Lua 5.4 support and clean code architecture

## 🎮 Supported Frameworks / Desteklenen Framework'ler

- **ESX (es_extended)**
- **QB-Core**
- **QBX-Core**

## 👕 Supported Appearance Systems / Desteklenen Görünüm Sistemleri

The script automatically integrates with the following appearance/clothing systems:

**Türkçe**: Script aşağıdaki görünüm/clothing sistemleri ile otomatik olarak entegre olur:

- `rcore_clothing`
- `illenium-appearance`
- `fivem-appearance`
- `crm-appearance`
- `bl_appearance`
- `qb-clothing`
- `skinchanger`
- `0r-clothing`

## 📦 Requirements / Gereksinimler

The following dependencies must be installed and running on your server for this script to work:

**Türkçe**: Bu script'in çalışması için aşağıdaki bağımlılıkların sunucunuzda kurulu ve çalışır durumda olması gerekir:

- **[ox_lib](https://github.com/overextended/ox_lib)** - For UI and helper functions / UI ve yardımcı fonksiyonlar için
- **[oxmysql](https://github.com/overextended/oxmysql)** - For database operations / Veritabanı işlemleri için
- One of the supported frameworks (ESX, QB-Core, or QBX-Core) / Desteklenen framework'lerden biri (ESX, QB-Core veya QBX-Core)

## 🚀 Installation / Kurulum

### 1. Download Files / Dosyaları İndirin

Download or clone the script from GitHub:

**Türkçe**: Script'i GitHub'dan indirin veya klonlayın:

```bash
cd resources/[no1]
git clone https://github.com/kullaniciadi/no1-multicharacter.git
```

### 2. Database Configuration / Veritabanı Yapılandırması

The script uses your existing framework database structure. You don't need to create any additional database tables.

**Türkçe**: Script, mevcut framework veritabanı yapınızı kullanır. Herhangi bir ekstra veritabanı tablosu oluşturmanıza gerek yoktur.

### 3. Add to server.cfg / server.cfg'ye Ekleyin

Add the following line to your `server.cfg` file:

**Türkçe**: `server.cfg` dosyanıza aşağıdaki satırı ekleyin:

```cfg
ensure ox_lib
ensure oxmysql
ensure no1-multicharacter
```

**⚠️ IMPORTANT / ÖNEMLİ**: It is recommended to start `no1-multicharacter` **BEFORE** your framework.

**Türkçe**: `no1-multicharacter` script'ini framework'ünüzden **ÖNCE** başlatmanız önerilir.

### 4. Configuration / Yapılandırma

Open the `config/main.lua` file to configure the script according to your needs:

**Türkçe**: `config/main.lua` dosyasını açarak script'i ihtiyaçlarınıza göre yapılandırabilirsiniz:

```lua
return {
    -- Enable/Disable debug messages / Debug mesajlarını aç/kapat
    Debug = true,
    
    -- Language setting (currently only 'en' is supported) / Dil ayarı (şu an için sadece 'en' destekleniyor)
    Locale = 'en',
    
    -- Database table and column settings / Veritabanı tablo ve sütun ayarları
    PlayersTableName = 'players',
    PlayerIdentifierColumn = 'license',
    PlayerCitizenIDColumn = 'citizenid',
    
    -- Default spawn location (x, y, z, heading) / Varsayılan spawn konumu (x, y, z, heading)
    DefaultSpawn = vec4(39.61, -1094.72, 28.32, 172.93),
    
    -- Revive event (for QB-Core) / Revive event'i (QB-Core için)
    ReviveEvent = 'hospital:client:Revive',
    
    -- Character creation export function / Karakter oluşturma export fonksiyonu
    CreateCharacterExports = function()
        -- Automatically detects your appearance system / Otomatik olarak görünüm sisteminizi algılar
    end
}
```

## ⚙️ Configuration Details / Yapılandırma Detayları

### Database Settings / Veritabanı Ayarları

If your database table or column names are different, you can change the following values in the `config/main.lua` file:

**Türkçe**: Eğer veritabanı tablo veya sütun isimleriniz farklıysa, `config/main.lua` dosyasında aşağıdaki değerleri değiştirebilirsiniz:

- `PlayersTableName`: Table name where player data is stored / Oyuncu verilerinin saklandığı tablo adı
- `PlayerIdentifierColumn`: Column name where license identifier is stored / License identifier'ın saklandığı sütun adı
- `PlayerCitizenIDColumn`: Column name where CitizenID is stored / CitizenID'nin saklandığı sütun adı

### Spawn Location / Spawn Konumu

You can set the spawn location for new characters by changing the `DefaultSpawn` value:

**Türkçe**: `DefaultSpawn` değerini değiştirerek yeni karakterlerin spawn olacağı konumu ayarlayabilirsiniz:

```lua
DefaultSpawn = vec4(x, y, z, heading)
```

### Debug Mode / Debug Modu

Set `Debug = true` during development or troubleshooting. This will print detailed log messages to the console.

**Türkçe**: Geliştirme aşamasında veya sorun giderme için `Debug = true` olarak ayarlayın. Bu, konsola detaylı log mesajları yazdırır.

## 🔧 Usage / Kullanım

The script starts working automatically after installation. When players connect to the server:

**Türkçe**: Script kurulumdan sonra otomatik olarak çalışmaya başlar. Oyuncular sunucuya bağlandığında:

1. The script checks if the player has a character from before / Script, oyuncunun daha önce bir karakteri olup olmadığını kontrol eder
2. If a character exists, it is automatically loaded / Eğer karakter varsa, karakter otomatik olarak yüklenir
3. If no character exists, the new character creation process is started / Eğer karakter yoksa, yeni karakter oluşturma süreci başlatılır
4. Appearance system integration is automatically detected and appropriate events are triggered / Görünüm sistemi entegrasyonu otomatik olarak algılanır ve uygun event'ler tetiklenir

## 📝 Events / Event'ler

### Client Events

- `no1-multicharacter:client:loadCharacter` - Loads existing character / Mevcut karakteri yükler
- `no1-multicharacter:client:firstLogin` - Starts character creation process for first login / İlk giriş için karakter oluşturma sürecini başlatır

### Server Events

- `no1-multicharacter:server:checkPlayerData` - Checks player data and creates character if necessary / Oyuncu verilerini kontrol eder ve gerekirse karakter oluşturur

## 🐛 Troubleshooting / Sorun Giderme

### Character Not Loading / Karakter Yüklenmiyor

1. Set `Debug = true` in the `config/main.lua` file / `config/main.lua` dosyasında `Debug = true` yapın
2. Check console logs / Konsol loglarını kontrol edin
3. Make sure your database connection is working / Veritabanı bağlantınızın çalıştığından emin olun
4. Make sure your framework is loaded correctly / Framework'ünüzün doğru şekilde yüklendiğinden emin olun

### Appearance System Not Working / Görünüm Sistemi Çalışmıyor

1. Make sure your appearance system is supported in the script / Görünüm sisteminizin script'te desteklendiğinden emin olun
2. Make sure your appearance system can be detected with `GetResourceState()` / Görünüm sisteminizin `GetResourceState()` ile algılanabildiğinden emin olun
3. If necessary, customize the `CreateCharacterExports` function in `config/main.lua` / Gerekirse `config/main.lua` dosyasındaki `CreateCharacterExports` fonksiyonunu özelleştirin

### Framework Not Detected / Framework Algılanmıyor

1. Make sure your framework is installed correctly / Framework'ünüzün doğru şekilde kurulduğundan emin olun
2. Make sure the relevant file in `modules/framework/` detects the correct framework / `modules/framework/` klasöründeki ilgili dosyanın doğru framework'ü algıladığından emin olun

## 📄 License / Lisans

This project is subject to the conditions specified in the license file. See the `LICENSE` file for details.

**Türkçe**: Bu proje lisans dosyasında belirtilen koşullara tabidir. Detaylar için `LICENSE` dosyasına bakın.

## 👨‍💻 Developer / Geliştirici

**No.1 (vezironi)**

## 🤝 Contributing / Katkıda Bulunma

We welcome your contributions! Please:

**Türkçe**: Katkılarınızı bekliyoruz! Lütfen:

1. Fork this repository / Bu repository'yi fork edin
2. Create a new branch (`git checkout -b feature/new-feature`) / Yeni bir branch oluşturun (`git checkout -b feature/yeni-ozellik`)
3. Commit your changes (`git commit -am 'Add new feature'`) / Değişikliklerinizi commit edin (`git commit -am 'Yeni özellik eklendi'`)
4. Push to the branch (`git push origin feature/new-feature`) / Branch'inizi push edin (`git push origin feature/yeni-ozellik`)
5. Create a Pull Request / Bir Pull Request oluşturun

## 📞 Support / Destek

For questions or issues:

**Türkçe**: Sorularınız veya sorunlarınız için:

- Use the GitHub Issues section / GitHub Issues bölümünü kullanın
- Contact support channels / Destek kanallarına başvurun
- Authorized person: **@vezironi (no.1)** / Yetkili kişi: **@vezironi (no.1)**

## 🔄 Updates / Güncellemeler

The script is regularly updated. Don't forget to follow the repository for new features and fixes.

**Türkçe**: Script düzenli olarak güncellenmektedir. Yeni özellikler ve düzeltmeler için repository'yi takip etmeyi unutmayın.

## ⚠️ Important Notes / Önemli Notlar

- This script is optimized for PVP servers / Bu script PVP sunucuları için optimize edilmiştir
- Always test after initial installation / İlk kurulumdan sonra mutlaka test edin
- Set `Debug = false` before using in production / Production ortamında kullanmadan önce `Debug = false` yapın
- Don't change config files without backing up / Yedekleme yapmadan config dosyalarını değiştirmeyin

## 🌍 Translation Support / Çeviri Desteği

To add new language translations:

**Türkçe**: Yeni dil çevirileri eklemek için:

1. Create a new JSON file in the `locales/` folder (e.g., `tr.json`) / `locales/` klasörüne yeni bir JSON dosyası oluşturun (örn: `tr.json`)
2. Update the `Locale` value in `config/main.lua` / `config/main.lua` dosyasındaki `Locale` değerini güncelleyin
3. Contact support channels or **@vezironi** to share your translation file / Destek kanallarına veya **@vezironi**'ye ulaşarak çeviri dosyanızı paylaşın

---

**Note / Not**: This script is open source and developed with community support. Please share any issues or suggestions you have!

**Türkçe**: Bu script açık kaynak kodludur ve topluluk desteği ile geliştirilmektedir. Herhangi bir sorun veya öneriniz varsa lütfen paylaşın!
