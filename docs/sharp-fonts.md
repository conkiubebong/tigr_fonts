# TigrSharp: font nét theo từng cỡ pixel

Mỗi file TigrSharp đã được ép lưới cho **đúng một cỡ pixel** (64 đơn vị/pixel).
Dùng nó ở cỡ khác thì không còn lợi gì.

## Build

```powershell
powershell -File tools\build-sharp-package.ps1                       # build cả nguồn (build-app-package.ps1)
powershell -File tools\build-sharp-package.ps1 -AppArchive app.zip   # dùng lại ZIP nguồn đã build
```

Kết quả trong `work\sharp-package\` (đổi bằng `-OutDir`):

| ZIP | Nội dung | Cỡ px |
|---|---|---|
| `TigrSharp-fonts.zip` | Chữ giao diện Regular, Thái Regular và các hệ chữ khác | 9–20 |
| `TigrSharp-CJK.zip` | Hán (SC, JP) | 12, 13, 14, 16, 18, 20 |

Giải nén cả hai vào cùng một thư mục gốc được: font nằm trong `fonts/sharp/`,
danh sách hash là `SHA256SUMS` và `SHA256SUMS-CJK`. Mọi file tải về đều được ghim SHA-256.
ZIP xác định: thứ tự mục và timestamp cố định.

## App chọn file

1. Tính cỡ pixel vật lý sau DPI: `px = round(cỡ_logic × dpi / 96)`.
2. Mở `fonts/sharp/<tên>-<px>.ttf` và vẽ đúng ở `px` (`dui_font_handle(id, px)`).
3. Không có file cho `px` đó: dùng font co giãn như cũ. Không lấy file của cỡ gần nhất.
4. Đổi DPI (kéo cửa sổ sang màn hình khác) thì tính lại `px` và chọn lại file.
5. Ghép các hệ chữ vào một family (`dui_font_family_add`): TigrSharp chính đứng đầu,
   sau đó đến các font hệ chữ cần dùng. Chỉ nạp font cần thiết: registry của DaoMaiUI
   chứa tối đa 192 face.

Bề rộng chữ được làm tròn giống cách DaoMaiUI làm tròn font nguồn, nên đo chữ không đổi.

## Hệ chữ

Tên file: `TigrSharp-Regular`, `TigrSharpThai-Regular`, `TigrSharp<Hệ>`,
`TigrSharpCJK-{SC,JP}`. Trong DaoMaiUI, truyền `sharp=True` cho `tigr_ui_label_family`.

| `<Hệ>` | Nguồn | Giấy phép |
|---|---|---|
| `-Regular` | TigrUI (không gồm âm tiết Hangul) | MIT |
| `LGC` | Noto Sans: Latin, Cyrillic, Greek mở rộng, IPA | OFL 1.1 |
| `Thai-Regular` | TigrThai (từ Noto Sans Thai) | OFL 1.1 |
| `Armenian`, `Georgian`, `Ethiopic`, `Cherokee`, `CanadianAboriginal`, `OlChiki`, `Tifinagh`, `Vai`, `Lisu`, `Bamum`, `Ogham`, `Runic`, `NewTaiLue`, `TaiLe`, `Yi`, `Coptic`, `Glagolitic` | Noto Sans tương ứng | OFL 1.1 |
| `CJK-SC`, `CJK-JP` | TigrCJK (từ Droid Sans, AOSP) | Apache 2.0 |

Các font Noto lấy từ `notofonts/notofonts.github.io`, revision
`e0ddd89f2ace818daaa29029b6f19374b8ce4d77`. Font dẫn xuất không mang tên Noto.
Văn bản giấy phép đi kèm: `LICENSE`, `OFL-NotoSharp.txt`, `NOTICE-AOSP-fonts.txt`.
Font hệ chữ (và Thái) được thêm ASCII của Noto Sans để ép lưới cùng chiều cao và độ đậm
với chữ Latin.

## Phần không phát hành vì không tốt hơn face cũ

So bằng ảnh qua DaoMaiUI, trên vài cỡ và chuỗi mẫu (không phải mọi glyph):

| Face ép lưới | Lỗi thấy được |
|---|---|
| Semibold, Bold | nét dày, chữ dính nhau (`dụng`, `minimum`), lòng chữ bị lấp |
| Digits | nhạt hơn, số `9` phình ở 12 px |
| Mono | ngang ngửa; ở 11 px khó phân biệt `l` và `I` hơn |
| Hangul | gần như không nét hơn, `택` hỏng ở 12 px |

Các vai trò này tiếp tục dùng face trong gói ứng dụng.

## Giới hạn đã thấy của face phát hành

- Khoảng cách giữa các chữ có thể lệch nửa pixel: DaoMaiUI đặt bút ở vị trí lẻ rồi
  làm tròn từng glyph. Sửa triệt để phải sửa bộ vẽ.
- CJK đậm và rõ hơn hẳn, nhưng ở 12 px chữ rậm (vd `置`) có thể dính nét.

## Chưa hỗ trợ

DaoMaiUI không có GSUB, GPOS hay bidi (chỉ có đặt dấu Thái riêng). Những hệ sau sẽ vẽ
sai nên **không** đóng gói:

| Hệ chữ | Lý do |
|---|---|
| Arabic, Syriac, N'Ko, Thaana, Adlam, Hebrew, Samaritan, Mandaic | viết phải sang trái; nhiều hệ còn phải nối chữ |
| Devanagari, Bengali, Gurmukhi, Gujarati, Oriya, Tamil, Telugu, Kannada, Malayalam, Sinhala | đảo vị trí nguyên âm, ghép phụ âm, đặt dấu |
| Khmer, Myanmar, Tibetan, Javanese, Balinese, Sundanese, Cham, Lepcha, Limbu, Buginese, Syloti Nagri | chồng chữ, đảo vị trí hoặc đặt dấu |
| Lao, Tai Viet, Tagalog, Hanunoo, Buhid, Tagbanwa, Meetei Mayek, Kayah Li, Rejang, Saurashtra | dấu cần neo/chồng (GPOS) |
| Mongolian, Phags-pa | nối chữ, viết dọc |
| Jamo Hangul rời ghép âm tiết | cần shaping (âm tiết dựng sẵn thì được) |
| Hệ chữ ngoài BMP (Osage, Gothic, …), emoji | công cụ `sharpen` chỉ ghi cmap BMP |

## Giới hạn

- Dấu kết hợp (Ethiopic, Coptic, Glagolitic, Tifinagh, LGC…) nằm ở vị trí mặc định trong
  font, không neo theo chữ cái; hai dấu trên cùng một chữ có thể đè nhau. Nên dùng chữ
  dựng sẵn (NFC) khi có.
- Tifinagh: phụ âm ghép đôi bằng U+2D7F hiện thành hai chữ rời.
- Mọi face chỉ có một độ đậm (Regular).
- Không có italic.
- `sharpen` lấy độ đậm nét chuẩn từ chữ H; font CJK không có H nên nét giữ gần độ rộng
  tự nhiên, nét ngang chính luôn 1 px.
