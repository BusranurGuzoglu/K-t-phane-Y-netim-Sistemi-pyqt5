# 📚 Kütüphane Yönetim Sistemi (Library Management System)

Bu proje, bir kütüphanenin dijital envanterini tutmak, kitap kayıtlarını yönetmek ve gelişmiş sorgulamalar yapmak amacıyla geliştirilmiş bir masaüstü uygulamasıdır. **Python** dilinin gücü, **PyQt5**'in esnek arayüzü ve **MySQL**'in güvenilir veritabanı yapısı bir araya getirilmiştir.

## ✨ Öne Çıkan Özellikler

* **Tam CRUD Operasyonları:**
    * **Create (Ekleme):** Yeni kitap, yazar, kategori ve yayınevi kayıtlarını ilişkisel mantıkla ekleme.
    * **Read (Listeleme):** Veritabanındaki tüm kayıtları JOIN sorguları ile kullanıcıya anlamlı şekilde sunma.
    * **Update (Güncelleme):** Mevcut kayıtları tablo üzerinden anlık olarak revize etme.
    * **Delete (Silme):** Gereksiz kayıtları satır bazlı butonlar ve onay mekanizmasıyla güvenli şekilde kaldırma.
* **Dinamik Filtreleme:** Kitap adı, yazar veya tür bazında, uygulama içindeki verileri anlık olarak daraltan gelişmiş arama algoritması.
* **Profesyonel Arayüz:** **Qt Designer** kullanılarak tasarlanmış, kullanıcı dostu ve modern bir GUI.
* **Otomatik Veri Güncelleme:** Yeni bir kayıt eklendiğinde ComboBox ve listelerin otomatik olarak yenilenmesi.

## 🛠 Teknik Mimari

* **Programlama Dili:** Python 3.x
* **Arayüz Framework:** PyQt5
* **Tasarım Aracı:** Qt Designer (.ui dosyaları üzerinden dinamik dönüşüm)
* **Veritabanı:** MySQL (İlişkisel Veritabanı Yönetim Sistemi)
* **Veritabanı Bağlantısı:** `mysql-connector-python`

## 🚀 Kurulum ve Çalıştırma

1.  **Gereksinimleri Yükleyin:**
    ```bash
    pip install PyQt5 mysql-connector-python
    ```
2.  **Veritabanı Kurulumu:**
    * MySQL sunucunuzda `kutuphanem` adında bir veritabanı oluşturun.
    * `database_script.sql` dosyasını içe aktararak tablo yapılarını hazırlayın.
3.  **Uygulamayı Başlatın:**
    ```bash
    python main.py
    ```

## 📂 Proje Yapısı
* `main.py`: Uygulamanın temel mantığı ve veritabanı bağlantıları.
* `ui_file.ui`: Qt Designer ile hazırlanan arayüz dosyası.
* `database.sql`: Veritabanı şeması ve başlangıç verileri.
