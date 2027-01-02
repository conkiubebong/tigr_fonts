# Tigr Fonts

Mã sinh font và các bộ font do Tigr tự vẽ dùng giấy phép [MIT](LICENSE).
Các bản dẫn xuất từ Selawik, Lato, DINish, Cousine và Noto dùng SIL Open Font
License 1.1, kèm thông báo của từng nguồn. Chữ Hán TigrCJK lấy từ AOSP Droid
Sans theo [Apache 2.0](data/NOTICE-AOSP-fonts.txt). Bản tương thích Lucide kèm
[giấy phép ISC và MIT của Feather](data/LICENSE-lucide.txt).
Font Windows được dùng làm đối chứng cài sẵn để đo. Gói ứng dụng chứa
đường nét Tigr hoặc đường nét từ các nguồn có giấy phép nêu trên.

The generator and original Tigr fonts use MIT. Derivatives of Selawik,
Lato, DINish, Cousine and Noto use SIL OFL 1.1. The Lucide-compatible font
includes the Lucide ISC and Feather MIT notices. The TigrCJK Han faces are
Apache-2.0 subsets of AOSP Droid Sans.

| Gói / package | Nội dung / contents |
|---|---|
| `tigr-fonts-text.zip` | 200 TTF: 5 độ đậm × 5 độ rộng × thẳng/nghiêng × 4 kiểu đầu nét |
| `tigr-fonts-icons.zip` | 20 TTF icon, mỗi file 933 hình gốc, 2.981 hình kể cả ghép dấu phụ (`names.txt` ghi mã) |
| `app-fonts.zip` | Gói ứng dụng: Tigr Sans, TigrUI, Mono, Digits, icon, các bản tương thích, Thái và Hán; giấy phép từng phần ghi trong `NOTICE-package.txt` |
| `TigrSans-{Light,Regular,Medium,Semibold,Bold}.ttf` | Chữ vẽ bằng đường Bézier (MIT), cũng nằm trong `app-fonts.zip` ở `fonts/sans/` |
| `TigrSans-{Italic,SemiboldItalic,BoldItalic}.ttf` | Bản nghiêng, a một tầng và f có đuôi (MIT) |
| `TigrSans-SemiboldTabular.ttf` | Semibold với chữ số đều cột (MIT) |
| `TigrSansMono-{Regular,Bold}.ttf` | Đơn cách 600 đơn vị, có box-drawing U+2500–259F và tiếng Việt (MIT) |
| `tigr-fonts-hinted.zip` | TTF giao diện khớp lưới điểm ảnh (cỡ 9–32) |
| `TigrApp-Icons.ttf` | mọi icon mà DaoMaiUI gọi theo tên Lucide, cùng số đo với lucide.ttf, để nhúng vào app |
| `TigrApp-Icons-Compatible.ttf` | toàn bộ 1.539 mã Lucide 0.460.0 và 847 mã riêng Tigr, có các bản 9–20 px |
| `TigrMono-Regular.ttf` | Font đơn cách Tigr tự vẽ cho console và nhật ký, ô chữ rộng đúng 1126/2048 em theo Consolas |
| `TigrDigits-Regular.ttf` | Chữ số tỷ lệ và dấu số, với bề rộng theo Bahnschrift ở cấu hình mặc định |
| `TigrDigits-Compatible.ttf` | Chữ số và dấu số từ DINish, với bề rộng chính xác theo Bahnschrift mặc định |
| `TigrMono-Compatible.ttf` | Console dùng nét ASCII của Cousine trong ô 1126/2048 em theo Consolas |

Tải ở mục **Releases**.

**Ngôn ngữ / languages:** tiếng Việt, Anh, Tây Ban Nha, Bồ Đào Nha, Hy Lạp, Cyrillic, Hangul (đủ 11172 âm tiết và 67 Jamo hiện đại đứng riêng), hiragana, katakana trong TigrUI; chữ Thái trong TigrThai-Regular/Bold.ttf;
chữ Hán trong TigrCJK-SC.ttf / TigrCJK-JP.ttf. Vietnamese, Latin, Greek, Cyrillic, Hangul and kana in TigrUI; Thai in TigrThai; Han in TigrCJK.

**TigrUI (font giao diện / interface faces).** Chọn `TigrUI-Regular.ttf` cho mức 400,
`TigrUI-Semibold.ttf` cho mức 600 và `TigrUI-Bold.ttf` cho mức 700. Ba bộ bề rộng
ASCII lần lượt theo Segoe UI Regular, Semibold và Bold. Hình nét và dấu được vẽ bằng mã Tigr.
Chữ `Q` tự vẽ của Tigr có một nhịp gấp nhẹ ở đuôi.
Nếu DaoMaiUI từng nạp `TigrUI-Bold.ttf` để thay Segoe UI Semibold, hãy đổi sang
`TigrUI-Semibold.ttf` để giữ độ đậm và bề rộng ASCII của bản cũ.

Ba độ đậm mặc định có cùng quy tắc kerning cho các cặp chữ Latin như `Tr`, `Av`
và `ve`. Quy tắc này điều chỉnh khoảng cách theo cặp, giữ bề rộng của từng
ký tự. Bản scalable và bản khớp điểm ảnh dùng cùng giá trị. Chữ số và
font console đơn cách giữ cách đặt ký tự hiện có.

**Bản khớp điểm ảnh / pixel-fitted faces.** Build từ mã nguồn sinh 72 bản chữ
trong `fonts/app/hint/`, gồm Regular, Semibold và Bold cho từng cỡ 9–32 px.
Chọn file theo cỡ pixel thực sau khi áp dụng DPI, ví dụ
`TigrUI-Semibold-15.ttf` cho chữ 12 px ở mức 125%. Ngoài dải này, dùng bản scalable.

Ở các cỡ 9, 11, 14 và 19 px, face Original có thêm 49 vị trí phụ âm Latin
trong `data/latin-optical.tsv` và dấu của 20 chữ Việt thường do Tigr tự vẽ.
Original Semibold còn chỉnh khoảng cách `Po` và `Tr` trên bản scalable và các
bản 9–32 px; các outline, cmap và advance không đổi. Trên tập holdout vai trò
Semibold, điểm dòng Original tăng từ 65,8% lên 73,4%. Riêng Semibold 12 px
dùng x-height 520 thay vì 500 đơn vị; ở cỡ này, điểm independent tăng
6,3–10,4 điểm phần trăm theo bốn ngôn ngữ Latin đã đo. Semibold 11 px
cũng dùng x-height 520 trong bản khớp pixel và giữ x-height của bản scalable;
hai cỡ 11 và 12 px không dùng lại vị trí Latin cũ. Khi build với font
Selawik để tạo face Compatible, `build.ps1` lưu ba face scalable và 36 face
Original chưa chỉnh ở
`work/vi-compatible-calibration`, tạo face Compatible từ bộ này, rồi sinh lại
face Original cuối. Vì vậy khoảng cách của Compatible giữ nguyên. Thư mục
hiệu chuẩn còn giữ bản Mono Original trước khi căn lại chiều cao, để kiểm
contour của Mono Compatible. Thư mục này chỉ dùng để kiểm thử, không nằm trong ZIP.
Chữ số Compatible cũng dùng mặt Original cũ trong bước hiệu chuẩn; bản MIT mới
chỉ được ghi ở lượt cuối. Nhờ đó các face Compatible giữ nguyên byte.
Sau khi giải nén ZIP vào `work/unpacked`, kiểm hai phần bằng:

```powershell
$paths = @('--path','src','--path','tools','--path','modules')
foreach ($m in Get-ChildItem modules -Directory) { $paths += @('--path',"modules/$($m.Name)") }
daomai run --native --mem-stats @paths tools/score.tg -- verify-optical-ui work/unpacked/fonts work/vi-compatible-calibration
daomai run --native --mem-stats @paths tools/score.tg -- verify-role-pixels work/unpacked/fonts work/vi-compatible-calibration
daomai run --native --mem-stats @paths tools/score.tg -- verify-ui-metrics work/unpacked/fonts/app
daomai run --native --mem-stats @paths tools/digits_original.tg -- work/unpacked/fonts/app
daomai run --native --mem-stats @paths tools/verify_vi_latin.tg -- work/vi-compatible-calibration work/unpacked/fonts data/latin-optical.tsv
```

Chạy `build.ps1` với các đối chứng Selawik đã ghim để tạo thư mục hiệu chuẩn
trước hai lệnh này. Nếu chỉ có ZIP, cần sinh lại thư mục đó từ cùng source;
ZIP không chứa các face hiệu chuẩn cũ. Điểm đo face Original vẫn dưới mục tiêu
95%, nên các chỉnh sửa này là bước cải thiện, chưa phải nghiệm thu cuối.

**Chỉnh contour Tigr bằng CLI.** `tools/glyph_editor.tg` làm việc với các face
`TigrUI-<Regular|Semibold|Bold>-9..20.ttf` do `src/main.tg` tự vẽ. Dùng mã Unicode
thập phân và tọa độ font unit (1000/em); `inspect` in contour, số điểm và cờ
on/off-curve, `points` xuất BMP phóng lớn có mã điểm, `set` ghi patch TSV.
Ví dụ với chữ `a` (U+0061 = 97) trong face Regular 11 px **chưa sửa**:

```powershell
$paths = @('--path','src','--path','tools','--path','modules')
foreach ($m in Get-ChildItem modules -Directory) { $paths += @('--path',"modules/$($m.Name)") }
$face = 'fonts/app/hint/TigrUI-Regular-11.ttf'
daomai run --native --mem-stats @paths tools/glyph_editor.tg -- inspect $face 97
daomai run --native --mem-stats @paths tools/glyph_editor.tg -- points $face 97 work/a11-points.bmp
daomai run --native --mem-stats @paths tools/glyph_editor.tg -- set data/glyph_edits.tsv $face Regular 11 97 0 0 100 464
```

`set` đọc tọa độ cũ, cờ điểm và SHA-256 của face chưa sửa; thay `100 464` bằng
tọa độ mong muốn trong khoảng int16. Mỗi điểm chỉ có một patch. Khi sinh lại
font, `src/main.tg` áp patch sau bước căn nét và trước khi ghi TTF. Sai SHA,
tọa độ cũ, cờ điểm hoặc contour làm build dừng; patch trống giữ byte TTF cũ.
Để xem kết quả ở bốn pha và điểm khớp vùng mực, chạy:

```powershell
$reference = 'C:/Windows/Fonts/segoeui.ttf' # dùng font đối chứng được cấp phép trên máy
daomai run --native --mem-stats @paths tools/glyph_editor.tg -- preview work/a11-preview $reference fonts/app/hint/TigrUI-Regular-11.ttf 11 97
```

Tạo thư mục `work/a11-preview` trước khi chạy. BMP có ba cột: đối chứng, bản
Tigr và vùng mực khác nhau; lệnh in advance và điểm từng pha. Font Windows
chỉ dùng để render/đo tại máy được cấp phép; công cụ không ghi outline đối
chứng vào patch. Bản MVP dùng tọa độ và BMP; kéo điểm trực tiếp trên UI là bước
tiếp theo. Chạy `tools/glyph_editor_test.tg` để kiểm parser và replay.

Khi build từ mã nguồn, `fonts/app/hint/` cũng có `TigrApp-Icons-9.ttf` đến
`TigrApp-Icons-20.ttf`. Chọn file theo cỡ pixel thực sau khi áp dụng DPI, ví dụ
`TigrApp-Icons-14.ttf` ở 14 px. Các bản này giữ mã ký tự và bề rộng của 987 icon.
Dùng `TigrApp-Icons.ttf` cho các cỡ còn lại.

Nét chữ và icon được vẽ riêng cho repo này (`src/glyphs.tg`, `src/icons.tg`). Một số icon dùng
cùng mã ký tự với Lucide để app cũ đổi font được ngay; hình vẽ không lấy từ Lucide.

![Chữ](preview/sample.png)
![Icon](preview/icons.png)

## Tigr Sans: chữ vẽ lại bằng đường Bézier

Regular, Semibold và Bold với chữ Latin, tiếng Việt, Hy Lạp hiện đại, Kirin, chữ số và dấu câu
vẽ lại thành đường viền khép kín, phóng to hay thu nhỏ không vỡ. Đã thêm chữ Latin của các
ngôn ngữ Âu, Thổ, châu Phi, Pinyin, ký hiệu tiền tệ, chữ Thái, hiragana, katakana, Armenia và
Gruzia Mkhedruli (các chữ này chưa có người bản ngữ duyệt). Xem
[docs/tigr-sans.md](docs/tigr-sans.md).

Từ v0.15.0 có thêm Light, Medium, Italic (400, 600, 700), Semibold chữ số đều cột và
Tigr Sans Mono Regular/Bold.

Từ v0.16.0 các mặt Tigr Sans (không gồm Mono) có thêm 759 chữ Hán giản thể và Nhật
của giao diện phần mềm, ghép từ bộ phận tự vẽ (MIT). Đây chưa phải bộ chữ Hán đầy đủ
và chưa có người bản ngữ duyệt; chữ còn thiếu cần TigrCJK làm dự phòng. Xem
[docs/han.md](docs/han.md).

![Tigr Sans Mono](preview/sans/face-TigrSansMono-Regular.png)

![Chữ Thái](preview/sans/thai.png)

![Hy Lạp và Kirin](preview/sans/greek-cyrillic-text.png)

![Segoe UI, TigrUI, Tigr Sans](preview/sans/compare.png)

## TigrSharp: face ép lưới theo cỡ pixel

`tools/sharpen.tg` sinh một face cho mỗi cỡ pixel vật lý, với nét thẳng nằm đúng
biên pixel. Gói riêng gồm chữ giao diện Regular, Thái Regular, Hán SC/JP và các hệ
chữ Noto không cần shaping; danh sách, cách chọn file, giấy phép và giới hạn nằm ở
[docs/sharp-fonts.md](docs/sharp-fonts.md). Truyền `sharp=True` cho
`tigr_ui_label_family`; độ đậm hoặc cỡ không có face sẽ giữ face cũ.

```powershell
.\tools\build-sharp-package.ps1
```

![Regular: Segoe, trước, sharp](preview/sharp/regular.png)
![Hán giản thể: trước, sharp](preview/sharp/cjk.png)

Số đo các cổng 95% hiện tại nằm ở
[docs/acceptance-report.md](docs/acceptance-report.md); **cổng chữ chưa đạt**.

## TigrApp-Icons

987 icon tự vẽ trên lưới 24, nét 2, đầu và góc tròn (`src/ui_app.tg`, `src/ui_more.tg`, `src/ui_new.tg`; cú pháp ở `src/ui_pen.tg`).
Cùng mã ký tự với các tên Lucide mà DaoMaiUI gọi; không chép đường vẽ của bộ icon nào.
All drawn here on a 24 grid; code points match the Lucide names DaoMaiUI asks for, no artwork is taken from any icon set.
Danh sách đầy đủ: `TigrApp-Icons.txt` trong release (mã thập phân và tên).

32 icon ảnh, âm thanh, video và công cụ phát triển được nối tiếp ở U+F1D1–U+F1F0.
Các mã icon đã công bố trước U+F2A0 vẫn giữ nguyên.

### Bốn mươi bộ icon theo chủ đề

| Bộ | Phạm vi | Mã |
|---|---|---|
| Capture | Chụp màn hình, vùng chọn, lưới pixel và xử lý ảnh | U+F200–U+F20B |
| Automation | Nút kích hoạt, rẽ nhánh, hàng đợi và chạy lại | U+F210–U+F21B |
| Monitor | CPU, RAM, thời gian khung hình, mạng và trạng thái hệ thống | U+F220–U+F22B |
| Imaging | Tìm ảnh mẫu, mặt nạ, khử nhiễu, kênh màu và biến dạng lưới | U+F230–U+F23B |
| Motion | Keyframe, tracking, ổn định, cắt ghép và xuất video | U+F240–U+F24B |
| Remote | Phiên điều khiển, clipboard, chất lượng mạng và chuyển màn hình | U+F250–U+F25B |
| Accessibility | Điều hướng bàn phím, chữ lớn, tương phản, phụ đề và đọc màn hình | U+F260–U+F26B |
| Data | Tensor, chọn hàng/cột, broadcasting, dữ liệu thưa và chuẩn hóa | U+F270–U+F27B |
| Audio | Đo đỉnh, noise gate, kênh mono/stereo, cắt khoảng lặng và phổ âm | U+F280–U+F28B |
| Geospatial | Điểm và tuyến đường, đo khoảng cách/diện tích, lớp bản đồ, vùng giới hạn và địa hình | U+F290–U+F29B |
| Color | Kênh màu, cân bằng trắng, đường sáng, độ tương phản, histogram và xuất profile | U+F2A0–U+F2AB |
| Streaming | Nguồn/đích, chuyển tiếp, bitrate, độ trễ, bộ đệm và khung đồng bộ | U+F2B0–U+F2BB |
| Typography | Baseline, chiều cao chữ, kerning, dấu kết hợp, ligature và font fallback | U+F2C0–U+F2CB |
| Storage | Snapshot, khử trùng lặp, mã hóa, bản sao, quota và xác minh dữ liệu | U+F2D0–U+F2DB |
| Verification | Kiểm glyph, vùng mực, baseline, advance, khoảng trống, fallback và DPI | U+F2E0–U+F2EB |
| Layout | Vùng an toàn, lưới, tự ngắt dòng, mật độ, điểm neo và phân bố phần tử | U+F2F0–U+F2FB |
| OCR | Chỉnh nghiêng, khoanh dòng và từ, thứ tự đọc, trích xuất chữ và bảng | U+F300–U+F30B |
| AI-Vision | Phân đoạn, đếm đối tượng, điểm đặc trưng, tư thế, độ sâu và phân loại | U+F310–U+F31B |
| VFX | Rotoscope, matte, tràn màu, hạt phim, biến dạng ống kính và ghép lớp | U+F320–U+F32B |
| Collaboration | Hiện diện, con trỏ chung, đồng biên tập, duyệt và bàn giao | U+F330–U+F33B |
| Privacy | Che nội dung, bí danh, phạm vi đồng ý, quyền truy cập và lưu giữ | U+F340–U+F34B |
| Charts | Khoảng tin cậy, biểu đồ hộp, thác nước, cột chồng và đường tham chiếu | U+F350–U+F35B |
| Devices | Màn hình, bản lề, đế cắm, cảm biến, bút và thiết bị ngoại vi | U+F360–U+F36B |
| Communication | Luồng tin nhắn, lịch gửi, biên nhận, dịch và chuyển cuộc gọi | U+F370–U+F37B |
| Video | Giải mã, mã hóa, mặt phẳng màu, nhịp khung hình, timestamp và bitrate | U+F380–U+F38B |
| Scene3D | Trục, lưới, camera, nguồn sáng, mesh, vật liệu và bộ xương | U+F390–U+F39B |
| Codec | Bitstream, lượng tử hóa, dự đoán chuyển động, lọc khối và đầu ra YUV | U+F3A0–U+F3AB |
| Captioning | Mốc phụ đề, người nói, ngôn ngữ, vùng an toàn và xuất tệp phụ | U+F3B0–U+F3BB |
| AssetPipeline | Nhập, kiểm hash, proxy, đồng bộ, đóng gói và xác minh tài sản | U+F3C0–U+F3CB |
| SceneAnimation | Rig, IK, đường cong, keyframe, retarget và xem trước hoạt hình | U+F3D0–U+F3DB |
| MobileUI | Chạm, vuốt, xoay màn hình, bàn phím, rung và chụp cuộn | U+F3E0–U+F3EB |
| Connectivity | Tuyến truyền, gói tin, retry, jitter, độ trễ và khôi phục mất gói | U+F3F0–U+F3FB |
| QualityControl | Độ nét, nhiễu, nhòe, tương phản, alpha, histogram và so khung hình | U+F400–U+F40B |
| Workspace | Bảng điều khiển, chia cửa sổ, tab, thanh công cụ, thước và tìm nhanh | U+F410–U+F41B |
| Localization | Chọn bộ chữ, font dự phòng, dấu, biến thể ký tự, khoảng cách và ngắt dòng | U+F420–U+F42B |
| Testing | Fixture, kiểm khẳng định, snapshot, benchmark, RAM và so sánh pixel | U+F430–U+F43B |
| Alerts | Hộp thư cảnh báo, ưu tiên, tạm hoãn, lọc, lịch sử và trạng thái xử lý | U+F440–U+F44B |
| Transfer | Tải lên/xuống, tiếp tục, kiểm hash, mã hóa, giới hạn băng thông và hàng đợi | U+F450–U+F45B |
| Math | Ma trận, vector, tensor, dữ liệu thưa, tích chập, FFT và bộ giải | U+F460–U+F46B |
| Security | Khóa, phiên, quyền, kiểm toán, kho bí mật, cách ly và khôi phục | U+F470–U+F47B |

Mỗi bộ có 12 icon, tệp TTF và danh sách mã riêng trong `fonts/app/sets/`.
Cả 480 icon cũng có trong `TigrApp-Icons.ttf`, bản tương thích Lucide và các bản khớp pixel 9–20 px.
Ở 9–12 px, các icon nhiều chi tiết có bản vẽ gọn hơn để giữ khoảng hở giữa
các nét. Dùng tệp theo cỡ pixel thực trong `fonts/app/hint/` để nhận các bản này.
Riêng tại 9 px, một số icon có nét vẽ mở rộng vùng rỗng bên trong. Lệnh
`readability.exe icon-sets` kiểm từng vùng rỗng này ở ngưỡng phủ nửa pixel;
số icon có vùng rỗng ở 20 px nhưng mất ở 9 px giảm từ 19 xuống 0.
Nạp bộ riêng bằng `dui_icon_font_load(path)`, rồi vẽ mã trong danh sách bằng
`dui_icon_glyph`. Lệnh `readability.exe icon-sets <out_dir> fonts/app`
kiểm bản riêng, bản tổng và dựng bảng mẫu ở 9, 12, 20 px.

### Bản tương thích Lucide

Chạy `daomai install -y tigr_daomaiui`, sau đó chạy `./build.ps1 -CompatibleIcons`
để tạo `fonts/app/TigrApp-Icons-Compatible.ttf` và các cỡ 9–20 px trong
`fonts/app/hint/`. Nếu bản DaoMaiUI đã đổi tài sản, truyền
`-LucideReference <đường-dẫn/lucide.ttf>` từ [lucide-static 0.460.0](https://www.npmjs.com/package/lucide-static/v/0.460.0).
Bộ tạo kiểm tra SHA-256 ở lần đọc đầu tiên.

Nạp một bộ icon bằng `dui_icon_font_load(path)`. Với cỡ thực 9–20 px sau
khi áp dụng DPI, chọn `TigrApp-Icons-Compatible-<px>.ttf`. Ở các cỡ khác,
nạp `TigrApp-Icons-Compatible.ttf`. Các tên Lucide do DaoMaiUI hỗ trợ tiếp tục
dùng `dui_icon_name`. Tra mã của icon riêng hoặc tên cũ trong
`TigrApp-Icons-Compatible.txt` rồi dùng `dui_icon_glyph`.

Font tương thích giữ đường nét Lucide 0.460.0 và đường nét Tigr ở các mã
riêng. Khi phân phối, kèm `LICENSE` và
[`LICENSE-lucide.txt`](data/LICENSE-lucide.txt), gồm thông báo ISC của Lucide
và MIT của Feather. Bộ `TigrApp-Icons.ttf` vẫn dùng toàn bộ hình do Tigr vẽ.

### 209 icon mới / new icons (U+F100+)

`phone-rotate-left` U+F100 · `phone-rotate-right` U+F101 · `phone-screenshot` U+F102 · `phone-record` U+F103  
`phone-off` U+F104 · `phone-check` U+F105 · `phone-x` U+F106 · `phone-plus` U+F107  
`phone-download` U+F108 · `phone-upload` U+F109 · `phone-lock` U+F10A · `phone-unlock` U+F10B  
`phone-charging` U+F10C · `phone-wifi` U+F10D · `phone-usb` U+F10E · `phone-cast` U+F10F  
`phone-mirror` U+F110 · `phone-fold` U+F111 · `phone-landscape` U+F112 · `phone-pair` U+F113  
`nav-back` U+F114 · `nav-home` U+F115 · `nav-recents` U+F116 · `nav-drawer` U+F117  
`volume-up` U+F118 · `volume-down` U+F119 · `power-button` U+F11A · `tap` U+F11B  
`swipe-up` U+F11C · `swipe-down` U+F11D · `swipe-left` U+F11E · `swipe-right` U+F11F  
`pinch` U+F120 · `screen-off` U+F121 · `screen-on` U+F122 · `screen-record` U+F123  
`screen-share` U+F124 · `cast` U+F125 · `aspect-ratio` U+F126 · `rotate-screen` U+F127  
`brightness-up` U+F128 · `brightness-down` U+F129 · `contrast` U+F12A · `play-pause` U+F12B  
`stop` U+F12C · `record` U+F12D · `step-back` U+F12E · `step-forward` U+F12F  
`rewind-10` U+F130 · `forward-10` U+F131 · `repeat-one` U+F132 · `mic-off` U+F133  
`video-off` U+F134 · `camera-off` U+F135 · `camera-switch` U+F136 · `headphones` U+F137  
`speaker` U+F138 · `image-plus` U+F139 · `images` U+F13A · `film` U+F13B  
`subtitles` U+F13C · `file-download` U+F13D · `file-upload` U+F13E · `file-check` U+F13F  
`file-x` U+F140 · `file-search` U+F141 · `file-code` U+F142 · `file-image` U+F143  
`file-audio` U+F144 · `file-video` U+F145 · `file-archive` U+F146 · `file-lock` U+F147  
`file-apk` U+F148 · `folder-download` U+F149 · `folder-upload` U+F14A · `folder-check` U+F14B  
`folder-x` U+F14C · `folder-minus` U+F14D · `folder-search` U+F14E · `folder-lock` U+F14F  
`folder-sync` U+F150 · `folder-tree` U+F151 · `clipboard-check` U+F152 · `clipboard-list` U+F153  
`select-all` U+F154 · `sort-ascending` U+F155 · `sort-descending` U+F156 · `package-check` U+F157  
`package-x` U+F158 · `drive` U+F159 · `sd-card` U+F15A · `cloud-download` U+F15B  
`cloud-upload` U+F15C · `cloud-off` U+F15D · `cloud-check` U+F15E · `ethernet` U+F15F  
`router` U+F160 · `hotspot` U+F161 · `antenna` U+F162 · `signal-off` U+F163  
`signal-weak` U+F164 · `airplane` U+F165 · `bluetooth-connected` U+F166 · `bluetooth-off` U+F167  
`vpn` U+F168 · `proxy` U+F169 · `dns` U+F16A · `globe-off` U+F16B  
`sync` U+F16C · `sync-off` U+F16D · `link-off` U+F16E · `qr-code` U+F16F  
`scan` U+F170 · `fingerprint` U+F171 · `shield-off` U+F172 · `shield-alert` U+F173  
`shield-x` U+F174 · `chip` U+F175 · `memory` U+F176 · `desktop` U+F177  
`television-off` U+F178 · `watch-off` U+F179 · `plug-off` U+F17A · `battery-charging` U+F17B  
`battery-medium` U+F17C · `battery-warning` U+F17D · `thermometer` U+F17E · `gauge` U+F17F  
`fan` U+F180 · `circle-arrow-down` U+F181 · `circle-arrow-left` U+F182 · `circle-arrow-right` U+F183  
`square-minus` U+F184 · `square-dashed` U+F185 · `circle-dashed` U+F186 · `circle-slash` U+F187  
`square-alert` U+F188 · `square-help` U+F189 · `square-info` U+F18A · `badge-check` U+F18B  
`bell-off` U+F18C · `bell-plus` U+F18D · `star-off` U+F18E · `star-half` U+F18F  
`heart-off` U+F190 · `eye-check` U+F191 · `lock-open` U+F192 · `hourglass-done` U+F193  
`corner-up-left` U+F194 · `corner-up-right` U+F195 · `corner-down-left` U+F196 · `corner-down-right` U+F197  
`arrow-left-right` U+F198 · `arrow-up-down` U+F199 · `arrow-left-to-line` U+F19A · `arrow-up-to-line` U+F19B  
`arrow-down-to-line` U+F19C · `arrow-down-from-line` U+F19D · `arrow-big-up` U+F19E · `arrow-big-down` U+F19F  
`arrow-big-left` U+F1A0 · `arrow-big-right` U+F1A1 · `expand` U+F1A2 · `shrink` U+F1A3  
`split-horizontal` U+F1A4 · `split-vertical` U+F1A5 · `panel-left` U+F1A6 · `panel-right` U+F1A7  
`panel-bottom` U+F1A8 · `picture-in-picture` U+F1A9 · `layout-list` U+F1AA · `layout-rows` U+F1AB  
`message-plus` U+F1AC · `message-check` U+F1AD · `message-x` U+F1AE · `message-text` U+F1AF  
`message-dots` U+F1B0 · `messages` U+F1B1 · `reply` U+F1B2 · `forward` U+F1B3  
`send-horizontal` U+F1B4 · `at-sign` U+F1B5 · `smile` U+F1B6 · `frown` U+F1B7  
`mail-open` U+F1B8 · `notification` U+F1B9 · `megaphone` U+F1BA · `rss-off` U+F1BB  
`translate` U+F1BC · `keyboard-off` U+F1BD · `text-size` U+F1BE · `wand` U+F1BF  
`tool` U+F1C0 · `wrench-screwdriver` U+F1C1 · `flask` U+F1C2 · `puzzle` U+F1C3  
`key-square` U+F1C4 · `user-check` U+F1C5 · `user-minus` U+F1C6 · `user-x` U+F1C7  
`user-circle` U+F1C8 · `log` U+F1C9 · `console` U+F1CA · `speedometer` U+F1CB  
`calendar-check` U+F1CC · `calendar-x` U+F1CD · `clock-alert` U+F1CE · `bookmark-plus` U+F1CF  
`map-pin-dot` U+F1D0

![Icon mới](preview/app-icons-new-1.png)
![Icon mới](preview/app-icons-new-2.png)

## So với font cũ / Closeness to the replaced faces

`tools/score.tg` vẽ font đối chứng và Tigr bằng cùng renderer DaoMaiUI; điểm vùng mực
= 1 − Σ|a−b| / Σmax(a,b). Trên tập holdout 9–20 px của face **Original**,
điểm dòng trung bình hiện là Regular 70,3%, Semibold 73,4%, Bold 70,6%,
chữ số 60,0% và console 58,8%. Đây là điểm gần hình đối chứng, không phải
điểm đọc được, và còn xa cổng 95%. Bộ icon **Compatible** dùng Lucide đã ghim
đạt 100% ở phép so cùng font, gồm 1.539 mã; icon do Tigr tự thiết kế được
kiểm độ rõ riêng. Dùng DaoMaiUI v0.4.15 để tái lập các phép đo này.

![Tiếng Việt](preview/vietnamese.png)
![Ngôn ngữ](preview/languages.png)

## Thái, Hàn, kana, chữ Hán

- **Tự vẽ trong repo này** (MIT): kana (`src/kana_art.tg`), Hangul ghép từ jamo (`src/hangul.tg`), dấu câu CJK.
  Kana kiểu `か゚` giữ dấu tổ hợp sau NFC. TigrUI vẽ dakuten U+3099 và handakuten U+309A
  trong ô kana trước đó, với chiều rộng bằng 0. Bài kiểm `canonical-labels` đo vị trí dấu,
  độ rộng, ngắt dòng và rút gọn ở 9, 12, 16 và 20 px cho cả ba độ đậm.
- **Chữ Thái lấy từ Noto Sans Thai** (SIL OFL 1.1, `data/OFL-NotoSansThai.txt`): `TigrThai-Regular.ttf`, `TigrThai-Bold.ttf`,
  chỉ khối Thái, đổi tên, kèm các dạng dấu đặt sẵn ở U+F700-F71A; công cụ `tools/thai_font.tg`.
  Cần `tigr_daomaiui` v0.4.10 trở lên để dấu đặt đúng (renderer không có GPOS). App phải nhúng thêm hai file này
  và thêm làm font dự phòng sau TigrUI (Regular sau Regular, Bold sau Bold). The app must embed these two files too.
- **Chữ Hán từ [AOSP Droid Sans](https://android.googlesource.com/platform/frameworks/base/+/dba35c09e3456af1a58a33e60ae04c32d106f6b3/data/fonts/)**
  (Apache-2.0, [README nguồn](https://android.googlesource.com/platform/frameworks/base/+/dba35c09e3456af1a58a33e60ae04c32d106f6b3/data/fonts/README.txt), `data/NOTICE-AOSP-fonts.txt`).
  SC dùng Droid Sans Fallback; JP dùng Droid Sans Japanese, đúng hình chữ theo vùng.
  `TigrCJK-SC.ttf` có 6.763 chữ Hán GB2312 cấp 1 và 2, cộng `語` để giữ tương thích.
  `TigrCJK-JP.ttf` có 6.355 chữ Hán JIS X 0208 cấp 1 và 2.
  `build.ps1` ghim commit và kiểm SHA-256 từng tệp nguồn; `tools/subset_droid.tg` lấy đường nét TrueType, giữ tỷ lệ và advance rồi đổi tên.
  Các thành phần khác trong gói vẫn dùng OFL; đổi nguồn CJK không làm cả gói thành Apache-2.0.
- Chọn TigrCJK-JP cho tiếng Nhật và TigrCJK-SC cho tiếng Trung giản thể. Phạm vi chữ Hán là hai bộ ký tự đã công bố.
  Mã `zh-Hant` và các locale vùng Đài Loan, Hồng Kông, Ma Cao không chỉ rõ `Hans`
  trả về `0`, kể cả khi có phần mở rộng locale.

`data/cjk-{sc,jp}.txt` chứa tập ký tự đã sắp xếp, sinh bằng `tools/cjk_charset.tg`
từ bảng [GB18030 của WHATWG](https://encoding.spec.whatwg.org/index-gb18030.txt) và
[JIS0208 của WHATWG](https://encoding.spec.whatwg.org/index-jis0208.txt) ngày 2024-09-18.
Công cụ lọc đúng hai cấp chữ Hán và giữ thêm các ký tự đã khai báo trước đó.
[Giấy phép nguồn WHATWG](https://github.com/whatwg/encoding/blob/main/LICENSE).

### Nạp font cho nhãn đa ngôn ngữ trong DaoMaiUI

Thêm `src` vào đường dẫn import. Chọn mã ngôn ngữ `en`, `vi`, `zh`
(giản thể), `ja`, `ko`, `th`, `pt` hoặc `es`. Truyền cỡ pixel thực sau DPI.
Hàm nhận cả thẻ BCP 47 (`zh-CN`, `ja-JP`) và tên locale POSIX
(`zh_CN.UTF-8`, `ja_JP.UTF-8`, `th_TH.UTF-8`). `zh-TW`, `zh_TW.UTF-8`
và dạng `@hant` trả về `0` vì gói hiện chỉ có font Hán giản thể và Nhật.

```tigr
from daomaiui.text.font_registry import dui_font_family_handle
from display_text import tigr_display_text
from ui_font_family import tigr_ui_label_family

family = tigr_ui_label_family("fonts", "vi", 400, 14)
if family > 0:
    font = dui_font_family_handle(family, 14)
    label = tigr_display_text("Đường dẫn")
    ui.paint_text(x, y, label, font, color)
```

Chọn family khi đổi cỡ, độ đậm hoặc ngôn ngữ. Bản chữ khớp điểm ảnh đứng
trước bản scalable cùng độ đậm. Bản scalable cung cấp kana và Hangul.
Family thêm font SC, JP hoặc Thái theo ngôn ngữ. Thái dùng Regular ở mức
400 và 600, Bold ở mức 700. Family trả 0 khi thiếu tệp bắt buộc hoặc
registry không thể nạp một tệp khớp điểm ảnh đang có. Kiểm giới hạn
192 face bằng `daomai run --native --mem-stats --path src --path tools`
`--path modules/tigr_daomaiui tools/registry_capacity.tg -- fonts`
(thêm đường dẫn các module khác nếu dự án cần).

### Bản Bold tương thích tùy chọn

Lấy `selawkb.ttf` từ [Selawik 1.01 của Microsoft](https://github.com/microsoft/Selawik/releases/tag/1.01),
sau đó chạy `./build.ps1 -SelawikBold <đường-dẫn/selawkb.ttf>` với
`tigr_daomaiui` đã cài. Công cụ xác nhận checksum trước khi sinh
`fonts/app/TigrUI-Compatible-Bold.ttf`. File này dùng hình nét Latin của
Selawik nơi có glyph phù hợp, giữ bề rộng, kerning và những glyph tiếng
Việt còn thiếu từ TigrUI Bold.

Để chọn bản này, truyền `compatible_bold=True` khi tạo family mức 700.
Bản scalable TigrUI Bold vẫn được dùng trong family cho Hangul và kana.
Phân phối font dẫn xuất theo OFL 1.1, kèm
[`OFL-Selawik.txt`](data/OFL-Selawik.txt) và thông báo MIT của Tigr.
Điểm so hình ở 9–20 px có thể xem bằng
`score.exe corpus <system_font_dir> fonts/app holdout compatible-bold`.

### Bản giao diện tương thích theo cỡ pixel

Ba độ đậm có bản tương thích riêng ở 9–20 px. Dùng ba tệp từ cùng
[Selawik 1.01](https://github.com/microsoft/Selawik/releases/tag/1.01) để tạo
trọn bộ, hoặc chỉ truyền tệp của độ đậm cần dùng.

```powershell
.\build.ps1 -SelawikRegular <selawk.ttf> -SelawikSemibold <selawksb.ttf> -SelawikBold <selawkb.ttf> -LatoRegular <Lato-Regular.ttf>
```

Lấy `Lato-Regular.ttf` từ [Google Fonts tại commit đã ghim](https://github.com/google/fonts/blob/d50d12f162efc7bde4ce60f64b03949c56c9f317/ofl/lato/Lato-Regular.ttf).
Bộ sinh kiểm SHA-256 của tệp này. Bản Regular 19 px dùng nét Lato cho thân
chữ `ả`; bản Regular 20 px dùng cho `a`, `à`, `ạ` và `ả`. Những chữ `á`,
`ã`, `ă`, `â` giữ nét đã căn trước đó. Các tệp dẫn xuất 19–20 px này mang
giấy phép SIL OFL 1.1 và kèm
[`OFL-Lato.txt`](data/OFL-Lato.txt) trong gói. Đây là một cải thiện có đo kiểm;
các vai trò chữ chưa đạt mục tiêu giống 95–97%.

Ứng dụng truyền `compatible_text=True` vào `tigr_ui_label_family` để ưu tiên
`TigrUI-Compatible-<Weight>-<px>.ttf` theo cỡ pixel vật lý. Các glyph đã chọn
dùng đường nét OFL của Selawik hoặc nét Tigr đã căn lại hộp glyph. Một số
chữ Việt dựng sẵn được căn riêng thân chữ và vị trí cụm dấu. Với các biến
thể được chọn qua phép đo vùng mực, bộ sinh đưa thân chữ Latin tương ứng
vào đúng hộp thân hiện có. Bộ sinh căn vị trí, bề ngang và chiều cao của
một số dấu thanh, gồm dấu đơn, dấu nặng và dấu nằm trên dấu mũ hoặc dấu
trăng. Các phép căn dùng bốn pha ngang, giữ thứ tự điểm và kiểm khoảng hở
với thân, dấu liền kề và giới hạn dòng.
Có thể căn riêng từng dấu rời ở 9–20 px, kể cả dấu hình và dấu thanh
trong cùng một glyph. Bộ sinh chỉnh vị trí, tỷ lệ và độ dày nét của dấu
được chọn, sau đó kiểm khoảng hở với thân và dấu còn lại.
Các hiệu chỉnh dấu rời Semibold có thể kiểm bằng
`score.exe verify-final-vietnamese-marks <fonts_trước> <fonts_sau> semibold`.
Chế độ `corpus <system_font_dir> fonts/app semibold-mark-holdout optical placement`
đo trên nhãn độc lập và đối chiếu riêng sai khác do vị trí đặt glyph.
Để tìm glyph gây sai khác nhiều nhất trong một tệp nhãn UTF-8, dùng
`score.exe glyph-profile <reference.ttf> <candidate.ttf> <px> <labels.txt>`.
Công cụ in điểm cả dòng rồi xếp từng mã ký tự theo tổng sai khác vùng mực
nhân với số lần xuất hiện ở bốn pha DaoMaiUI. Cột `weighted_error_share_bp`
là phần vạn của tổng lỗi glyph riêng lẻ; nó giúp chọn nét cần sửa, không
phải phép phân rã cộng được của điểm ảnh cả dòng. Các cột vùng mực, lòng
chữ và advance giúp phân biệt lệch hình với lệch cách chữ.
Hai face phải có đủ glyph cho tệp nhãn; với font chữ số hãy dùng nhãn chỉ
gồm số và dấu. Kiểm fallback tám ngôn ngữ vẫn dùng bộ kiểm gói ứng dụng.
`data/labels-original-ui-vi.txt` ghim bốn dòng nhãn để tìm nét cần ưu tiên
trên face Original. Với Regular 12 px của gói `a95d111`, phép đo này cho
`i` và `g` lần lượt chiếm 14,69% và 13,17% tổng lỗi glyph có trọng số;
đây là chỉ dẫn chọn nét, không phải điểm giống của cả câu.
Một số thân chữ Việt còn được căn độ dày và nét bên trong ở 9–20 px,
hoặc lấy thân Latin tương ứng từ Tigr hay Selawik. Bước này giữ hộp thân,
bề rộng ký tự, vị trí và đường nét của các dấu rời.
Với Semibold, `à` và `á` ở 10, 12–14 và 18 px, cùng `ã` ở 13 và 18 px, dùng trực tiếp nét thân
`a` Tigr đã căn mà không ép lại vào hộp chữ có dấu cũ. Dấu rời và advance
giữ nguyên; `verify-optical-ui` kiểm thân, dấu và lòng chữ ở bốn pha.
Các cỡ còn lại giữ nét cũ vì phép thử thấy lòng chữ có thể bị kín hoặc
có nhãn độc lập giảm điểm. Điểm chữ nhỏ vẫn dưới mục tiêu 95%.
Riêng ở 11 px, Semibold `à`, `á`, `ã` giữ thân và dấu hiện có, chỉ căn lại
thân theo hình hiển thị DaoMaiUI. Bốn pha đều giữ lòng chữ mở; sáu tập câu
kiểm độc lập không giảm điểm. `ớ` còn được căn lại chiều ngang mà vẫn giữ
khe chữ và dấu rời ở bốn pha. Nhãn tiếng Việt tăng từ 83,5% lên 84,1%; bảy
tập câu thử không giảm điểm so với bản trước. Mức này vẫn dưới mục tiêu 95%.
Chữ `h` Semibold 11 px dùng nét Selawik OFL đã căn theo hộp chữ Tigr;
thử riêng bảy tập câu không giảm điểm, còn nét Selawik cho `n` bị loại.
Dấu móc của `ơ` và `ư` giữ hình nét Tigr. Ở một số cỡ 9–20 px, bộ sinh
lấy thân `O/U/o/u` tương ứng đã căn nét và dời móc tới vai chữ mới. Dấu
thanh rời được căn theo thân, còn advance và baseline giữ nguyên. Kiểm
bốn pha ngang để xác nhận móc vẫn liền, dấu vẫn rời và lòng chữ vẫn mở. Fallback cho kana,
Hangul, chữ Hán và Thái tiếp tục qua TigrUI.

Regular, Semibold và Bold có hiệu chỉnh riêng ở từng cỡ 9–20 px. Phép đo
dùng bốn vị trí ngang cách nhau 1/4 pixel của DaoMaiUI để chọn hộp nét Tigr
hoặc Selawik. Phép đo Regular ở 9–12 px tính cả bước tăng độ phủ của bộ vẽ.
Font Segoe UI cài trên máy chỉ dùng để đo. Các tệp xuất ra giữ nguyên
advance và baseline. Kerning Latin của các bản 9–20 px có hiệu chỉnh riêng
cho từng độ đậm, từ số đo cặp chữ ở 11, 15 và 20 px qua DaoMaiUI. Các bản
TigrUI mặc định và bản tương thích Bold scalable vẫn dùng kerning gốc.
Nhóm chữ thường có dấu bổ sung các cặp như `tê`, `pá`, `ré`, `ró`, `óa` và
`óx`. Dùng `corpus ... kerning optical per-size` để đo trên các nhãn khác
với các cặp được dùng lúc tinh chỉnh.

Ở Regular 15 px, `ế` dùng dấu mũ gọn hơn và `ữ` dùng dấu ngã do Tigr vẽ
để giữ khe với thân có móc. `verify-optical-ui` kiểm dấu `ữ` vẫn tách rời
ở bốn pha và ba ngưỡng phủ. Trên nhãn tiếng Việt độc lập tại cỡ này,
điểm trung bình/thấp nhất tăng từ 85,6/83,9% lên 85,7/84,2%; toàn bộ
vai trò Regular vẫn chưa đạt mục tiêu 95%.

Các bản tương thích còn có hiệu chỉnh theo cỡ cho các cặp Latin đã đo.
Khi locale là `es` hoặc một biến thể như `es-MX`, Semibold tương thích
ưu tiên tệp `TigrUI-Compatible-Semibold-<px>-es.ttf` nếu có. Bản này chỉ
điều chỉnh thêm một số cặp với `t` và `v`; các locale khác dùng bản chung.
Advance từng glyph giữ nguyên, còn độ dài cả dòng có thể đổi theo kerning.
`score.exe verify-spacing-refinements <before_fonts_dir> <after_fonts_dir>`
kiểm các cặp đã đổi, đo qua DaoMaiUI và đối chiếu bảng outline, cmap,
advance và số đo dòng.

Locale `vi` hoặc `vi-VN` chọn bản tương thích `-vi.ttf` ở mọi cỡ 9–20 px
cho Regular và Semibold. Bold dùng bản tương thích chung.
Bản tiếng Việt tính bước đặt giữa hai glyph từ số đo advance, khoảng cách
cặp và độ tròn của lưới pixel. Hiệu chỉnh mới từ 1/16 đến 1/2 px cho
chữ Latin, chữ Việt, dấu câu và dấu cách thông thường. Face tiếng Việt
và face chung dùng cùng outline, advance từng glyph và các quy tắc
khoảng cách đặc biệt cho dấu cách liên tiếp, chữ số và NBSP.
Dùng `score.exe verify-spacing-refinements <before_fonts_dir> <after_fonts_dir> vi`
để đối chiếu hai gói liên tiếp. Chế độ `corpus ... placement-holdout optical per-size`
đo ảnh cả dòng và độ trôi của tiền tố trên nhãn tiếng Việt ngoài tập hiệu chỉnh.

Ở Semibold tương thích 11 px, chữ `ề` dùng dấu mũ hẹp hơn và dấu huyền
đặt về bên trái. Phép kiểm ở bốn pha ngang yêu cầu thân chữ và hai dấu
tạo thành ba vùng mực rời tại ngưỡng phủ 50%. Thân chữ và advance giữ nguyên.
`ầ`, `ề`, `ồ`, `Ề` và `Ồ` còn có 29 hiệu chỉnh cụm dấu ở các cỡ đã đo
trong khoảng 9–20 px. Thêm `grave` vào cuối lệnh `verify-mark-refinements`
để kiểm riêng các hiệu chỉnh này với gói ngay trước đó. Công cụ kiểm tọa độ
thân chữ, advance, thứ tự contour và khoảng âm trong ảnh ở bốn pha ngang.

Regular có 24 hiệu chỉnh dấu hỏi ở các cỡ 9–20 px, gồm `ỉ` ở mọi cỡ
trong khoảng này. Thêm `hook` vào cuối lệnh `verify-mark-refinements`
để kiểm riêng các thay đổi với gói trước. Phép kiểm yêu cầu dấu hỏi và thân
tạo thành hai vùng mực rời ở cả bốn pha ngang tại ngưỡng phủ 50%.

Ở các cỡ Regular 12, 19 và 20 px, một số chữ có móc thuộc nhóm `ơ`
được căn tỉ lệ quanh đường cơ sở. Phép căn áp dụng cho cả cụm thân, móc
và dấu để giữ chỗ nối. `verify-optical-position <before> <after> horns`
kiểm điểm điều khiển, thứ tự contour và advance. `verify-optical-ui`
kiểm số vùng mực và lòng chữ trong bốn pha ngang.

Các bản tương thích Regular, Semibold và Bold còn có 222 hiệu chỉnh
đầu móc của chữ thuộc nhóm `Ơ/Ư/ơ/ư` ở 9–20 px. Điểm ở chỗ nối được
giữ cố định. Chuyển động tăng dần về đầu móc và giữ nguyên thân,
dấu thanh và chiều rộng khi đặt chữ. Chạy `verify-horn-tips <before> <after>`
để so đường nét với gói liền trước và `verify-optical-ui` để kiểm các
vùng mực và lòng chữ ở bốn pha ngang.

Các chữ có dấu thanh thuộc nhóm này còn có 296 hiệu chỉnh vị trí và tỉ lệ
dấu ở ba độ đậm. Bước này chạy sau khi căn đầu móc và kiểm tiếp xúc giữa
contour dấu với contour móc riêng. `verify-horn-tones <before> <after>`
đọc lại hai TTF để xác nhận mọi điểm ngoài contour dấu, thứ tự contour
và advance giữ nguyên.

Nhóm `Ắ/Ằ/Ẳ/Ẵ/Ặ` và chữ thường tương ứng có 113 hiệu chỉnh dấu trăng
và dấu thanh trong ba độ đậm. `verify-breve-marks <before> <after>`
đối chiếu tọa độ thân, thứ tự contour và advance giữa hai TTF. Ở cả
bốn pha ngang, thân và hai dấu phải là ba vùng mực riêng, với số lòng
chữ giữ nguyên. Dấu nặng vẫn nằm dưới đường cơ sở.

Regular và Semibold có thêm hiệu chỉnh độ dày cho một số glyph ASCII.
Bộ sinh dịch cạnh nét rồi đưa hộp điểm điều khiển về kích thước ban đầu.
Các ứng viên được đo ở bốn pha ngang và giữ số vùng mực rời cùng số khoang
trắng kín tại ngưỡng phủ 50%. `score.exe verify-stroke-fit <before_fonts_dir>
<after_fonts_dir>` kiểm hộp điểm điều khiển và cấu trúc contour của các
glyph đã hiệu chỉnh.

Một số glyph UI còn được căn độ rộng, chiều cao và khoảng lề trái quanh
đường cơ sở. Bước này giữ advance, kerning và khoảng dòng. Dùng
`score.exe verify-optical-position <before_fonts_dir> <after_fonts_dir>`
để đối chiếu các glyph đã căn.
Thêm `refinements` khi so với gói ngay trước đợt căn lại các glyph Latin
ở 9–20 px. Phép kiểm đối chiếu contour, advance, số vùng mực và lòng chữ
ở bốn pha ngang.

`score.exe verify-local-interior <before_fonts_dir> <after_fonts_dir>`
so các nét thân đã căn trong một vùng giới hạn của glyph. Bộ sinh giữ
nguyên hộp bao, điểm tại baseline, advance và hướng contour. Phép kiểm
đối chiếu vùng mực và lòng chữ ở bốn pha ngang.

`score.exe verify-mark-refinements <before_fonts_dir> <after_fonts_dir>`
so với gói trước khi căn lại từng dấu tiếng Việt. Bộ sinh chỉnh vị trí, kích
thước hoặc độ dày của một contour dấu ở cỡ đã đo, giữ nguyên thân, các dấu
còn lại và advance. Phép kiểm so cả tọa độ nét lẫn vùng mực ở bốn pha ngang.

Các bản 9–20 px còn căn riêng một số nét bên trong chữ Latin và chữ số.
Bộ sinh dời mốc bên trong glyph, giữ biên ngoài, advance và hướng contour.
Các cấu hình được chọn qua bốn pha ngang của bộ vẽ, giữ số vùng mực rời và
khoang trắng kín tại ngưỡng phủ 50%. Dùng `score.exe verify-stroke-fit
<before_fonts_dir> <after_fonts_dir> interior` để kiểm các bản có hiệu chỉnh này.

`score.exe verify-optical-ui fonts` kiểm cmap, advance, kerning và việc chọn
font. `score.exe corpus <system_font_dir> fonts/app independent optical`
đo nhóm nhãn kiểm độc lập ở 9–20 px. Thêm `per-size` ở cuối lệnh để xem
kết quả riêng theo độ đậm, ngôn ngữ và cỡ. Font dẫn xuất kèm OFL của Selawik và
thông báo MIT của Tigr.
`score.exe optical-phases <system_font_dir> fonts/app` đo glyph Latin và
tiếng Việt ở bốn pha ngang. Cột `raw` chỉ tắt căn lưới ở font Tigr, giữ
cùng đối chứng và chế độ độ phủ. Dùng cột này để chẩn đoán, và dùng
`corpus` để nghiệm thu điểm cả dòng.
Thay `independent` bằng `vietnamese` để đo thêm 12 nhãn giàu dấu tiếng Việt.
Dùng `score.exe corpus <system_font_dir> fonts/app ui-labels optical per-size`
để kiểm riêng 32 nhãn tác vụ tiếng Anh, Việt, Bồ Đào Nha và Tây Ban Nha. Tập này
có nhãn chứa kích thước, số lớp, chữ hoa, dấu câu và câu dài. Mỗi độ đậm có
384 phép đo ở cỡ 9–20 px. Thay `per-size` bằng `placement` để đo thêm ảnh hưởng
của advance và kerning bằng phép phát lại vị trí.
Trong các font giao diện, `¿` và `¡` dùng cùng advance với `?` và `!` tương ứng.
Các face tương thích cỡ 9–20 px dùng hiệu chỉnh kerning Latin theo độ đậm
và cỡ vật lý, gồm các chữ có dấu dùng trong tiếng Bồ Đào Nha và Tây Ban Nha.
Bảng số được ghim trong mã nguồn, nên quá trình build dùng cùng dữ liệu trên
máy phát hành. Advance từng ký tự và đường nét giữ nguyên. Các face VI riêng
tiếp tục dùng hiệu chỉnh khoảng cách tiếng Việt.

### Bản số và console tương thích tùy chọn

Tải `DINish-Medium.ttf` từ [DINish v4.007](https://github.com/playbeing/dinish/releases/tag/v4.007)
và `Cousine-Regular.ttf` từ [bản Cousine đã ghim](https://github.com/google/fonts/tree/e7c22d9f3e219cfd9a1a994a1ba672675034d5a4/ofl/cousine).
Có thể sinh từng bản riêng, hoặc cả hai bằng lệnh sau khi cài DaoMaiUI.

```powershell
.\build.ps1 -DINishMedium <DINish-Medium.ttf> -CousineRegular <Cousine-Regular.ttf>
```

Dùng `TigrDigits-Compatible.ttf` cho chuỗi số và
`TigrMono-Compatible.ttf` cho log, terminal và vùng mã nguồn. Hai bản dùng
2048 đơn vị mỗi em. Bản số chứa thêm `H` và `x` để bộ vẽ DaoMaiUI xác định
các mốc khớp lưới. Bản console giữ các ký tự ngoài ASCII của Tigr, dùng
cùng một bề rộng cho từng ký tự và có gạch chéo bên trong số `0`.

Mỗi vai trò có thêm bản khớp pixel 9–20 px trong `fonts/app/hint`. Truyền
cỡ pixel sau DPI vào `tigr_ui_role_font` và dùng cùng cỡ để tạo handle.
Hàm chọn lần lượt bản khớp pixel, bản tương thích scalable rồi bản Regular.
Với số Original tự vẽ theo MIT, truyền `compatible=False`: bản
`TigrDigits-Regular.ttf` dùng ở mọi cỡ, riêng 14 px chọn
`hint/TigrDigits-Original-14.ttf` có hai lòng dấu `%` còn mở ở bốn pha và
ngưỡng phủ 32/64/128. Tính `px = dui_fonts_size_px(pt, scale_permille)` trước,
rồi dùng **cùng** `px` cho `tigr_ui_role_font` và `dui_font_handle`; 7 pt tại
100/125/150/200% DPI tương ứng 9/12/14/19 px. Bản Compatible vẫn là mặc định.
Ở gói `combined-v3`, trên cùng tập 9–20 px, Original đạt 58,4% độc lập,
56,1% holdout và 59,2% fresh. Số `4` mở ở gói sau cải thiện cả 36 ô cỡ × tập;
các điểm này còn thấp hơn bản Compatible nên chưa phải mục tiêu cuối.
Ở 12 px và 15–20 px, bản console dùng `g` hai tầng do Tigr vẽ.
Ở các cỡ được chọn qua phép đo, console dùng nét Tigr cho vai của `r`,
móc và thanh ngang của `f`, cùng đường cong của `s` và `S`.
Một số cỡ cũng dùng nét riêng cho `W` và `?`. Bản số có số `7` với nét móc
ngắn ở đầu thanh ngang tại những cỡ có kết quả đo tốt hơn. Các thiết kế này
giữ bề rộng ký tự và được kiểm tra ở bốn vị trí dưới pixel.
Dấu phẩy và chấm phẩy
dùng đuôi cong do Tigr vẽ ở các cỡ qua kiểm tra hình nét. Bài kiểm đếm lòng
chữ và kiểm chấm tách khỏi đuôi ở cả bốn pha ngang.
Bản console theo cỡ dùng thân chữ tương thích cho một số ký tự Latin có dấu.
Các contour dấu Tigr giữ nguyên hình. Một số dấu dịch vị trí theo thân chữ mới.
Ở một số cỡ của họ `ơ` và `ư`, bộ sinh nội suy thân chữ rồi dịch nguyên khối
móc và dấu thanh. Bài kiểm xác nhận móc liền thân và dấu thanh tách rời ở bốn
pha ngang. Các ký tự chưa qua hiệu chỉnh giữ bản Tigr hiện hành.
Các ô Ơ/Ư/ơ/ư được chọn tiếp tục dùng thân O/U/o/u đã căn nét và móc,
dấu thanh do Tigr vẽ. Bộ sinh căn riêng chỗ nối móc và vị trí dấu thanh.
`verify-role-pixels` kiểm công thức ráp và số vùng nét, lòng chữ ở bốn pha
ngang. Chế độ `console-horn-holdout optical` đo riêng các dòng log có nhiều
chữ mang dấu móc.

Bản `TigrMono-Regular.ttf` tự vẽ được căn lại chiều cao và phân biệt nét của
`1`, `l`, `I`. Một số nét ASCII được thu nhẹ trong ô đơn cách 1126 đơn vị;
`n` được căn riêng để giữ điểm tiếng Việt 11 px. Trên tập console holdout
9–20 px, độ giống dòng tăng từ 46,2% lên 55,4%; tập độc lập tăng từ 48,7%
lên 57,6%, tập fresh đạt 59,9%. Các điểm này vẫn dưới mục tiêu
95%, nên bản Compatible tiếp tục là lựa chọn khi cần độ giống cao hơn.
Các bản khớp pixel căn độ dày nét, vị trí thanh ngang và lòng chữ trong khung
glyph. Một số glyph được căn thêm vị trí vùng mực trong ô sau khi đo qua bốn
pha ngang. Bề rộng ký tự, baseline và dấu chéo của số `0` console giữ nguyên.
Một số glyph số và console có thêm hiệu chỉnh độ dày và vị trí nét bên trong
hộp bao theo từng cỡ. Lệnh `score.exe verify-role-ink <fonts_trước> <fonts_sau>`
kiểm bề rộng, hộp bao, nét liền và lòng chữ ở bốn vị trí dưới pixel.
Bản số căn hai vòng cong của `3` riêng, vẽ lại thanh ngang của `4` và đầu nét
`7` ở các cỡ đã thử. Hai vòng và gạch chéo của `%` được kiểm khoảng hở.
Ở 9–20 px, dấu `%` của bộ chữ số dùng hai vòng và nét chéo do Tigr vẽ.
Bộ sinh căn từng phần, giữ hai lòng vòng, khe giữa vòng và nét chéo, cùng
bề rộng ký tự của bản scalable.

```tigr
from daomaiui.text.labels import dui_font_handle
from ui_font_family import tigr_ui_role_font

font_id = tigr_ui_role_font("fonts", "console", px)
handle = dui_font_handle(font_id, px)
```

`score.exe verify-role-pixels fonts work/vi-compatible-calibration` kiểm các tệp trong gói, gồm bề rộng,
baseline, ô console và dấu gạch ở `0`. Lệnh
`score.exe numeric-console <system_font_dir> fonts/app independent optical`
đo chuỗi số, log và độ lệch cột trên tập độc lập với các bản theo cỡ.
Ở 17 px, số `2` của bản compatible được mở rộng trong cùng advance;
`verify-role-pixels` kiểm khung và bốn pha raster. Tập số độc lập đạt
95,6% trung bình, 93,7% thấp nhất sau khi căn lại đáy số `5` ở 18 px.
Điểm dòng độc lập ở 18 px tăng từ 94,2% lên 94,5%; mức 95% tối thiểu
vẫn chưa đạt.
`score.exe verify-stroke-fit <before_fonts_dir> <after_fonts_dir> roles`
đối chiếu khung ngoài, contour và advance ngay sau bước căn nét.
`score.exe verify-role-alignment <before_fonts_dir> <after_fonts_dir>` kiểm
vị trí vùng mực, contour và advance của bước căn vị trí sau đó. Chế độ
`punctuation optical` của `numeric-console` đo thêm các dòng có dấu câu và toán tử.
`console-shapes optical` đo riêng các dòng có `g`, dấu phẩy và chấm phẩy.
`accented-logs optical` báo điểm riêng cho log tiếng Việt, Bồ Đào Nha và Tây Ban Nha.
`horn-logs optical` kiểm thêm các dòng tiếng Việt giàu nguyên âm có móc.
Ở một số cỡ 9–20 px, bản console dùng contour Cousine cho các chữ Latin
được chọn, giữ bề rộng ô và baseline của bản scalable. Các cỡ đã ráp dấu
bằng nét Tigr vẫn dùng bản ráp dấu. Chế độ `donor-logs optical` kiểm thêm
các dòng log có chữ hoa và dấu bằng tiếng Việt, Bồ Đào Nha và Tây Ban Nha.
Một số ô chữ ASCII và chữ Đ/đ ở 9–20 px dùng nét hiện hành hoặc contour
Noto Sans Mono/Cousine theo OFL, được căn riêng ở từng cỡ. Dùng
`score.exe verify-console-cells <fonts_trước> <fonts_sau> <Noto.ttf> <Cousine.ttf>`
để kiểm cách sinh glyph, bề rộng và số vùng nét, lòng chữ ở bốn pha ngang.
Dùng `score.exe numeric-console <system_font_dir> fonts/app console-render-holdout optical`
để đo tập log độc lập ở bốn ngôn ngữ và kiểm cột 80/132.
Nhóm nguyên âm có dấu dùng Noto Sans Mono hoặc Cousine ở các ô đã qua kiểm
tra. Bộ sinh giữ đường chân chữ và kiểm số vùng nét, lòng chữ ở cả bốn pha.
Thêm `vietnamese` vào cuối lệnh `verify-console-cells` để kiểm bước này.
Chạy `numeric-console` với `console-vietnamese-holdout optical` để đo riêng
dòng log tiếng Việt. Lệnh `score.exe ink-profile <system_font_dir> fonts/app console`
xuất sai số vùng mực theo từng cỡ và vị trí dưới pixel, chia theo dải thân
nguyên âm đối chứng và hai dải trên/dưới. Các dải có thể chứa một phần dấu
đi qua ranh giới và điểm này dùng để chẩn đoán sai khác hình dạng.
Sau các bước căn nét, glyph ghép Latin trong bản console 9–20 px dùng lại
thân nguyên âm cuối cùng đã căn, giữ các contour dấu Tigr và độ rộng ô.
Chạy `score.exe verify-console-bodies <fonts_trước> <fonts_sau> <Consolas.ttf>`
để kiểm từng glyph đổi, dấu, advance và raster ở bốn vị trí dưới pixel.
Trên gói DaoMai 0.2.70, tập `independent optical` của console tăng từ
88,7%/77,0% lên 89,2%/80,9% (trung bình/dòng thấp nhất); tập
`console-vietnamese-holdout optical` tăng từ 79,6%/70,1% lên 83,3%/76,3%.
Glyph `ừ` ở 13 px được căn lại trong ô đơn cách mà vẫn giữ contour thân và dấu;
`verify-console-cells` kiểm vùng mực ở bốn pha dưới pixel và advance không đổi.
Các số này vẫn dưới mục tiêu 95% cho chữ nhỏ.
`score.exe verify-percent fonts` kiểm hai vòng và advance của dấu phần
trăm. Dùng chế độ `percent optical` của `numeric-console` để đo các dòng
số có dấu phần trăm ở vị trí đầu, giữa và cuối dãy.
Khi phân phối, kèm OFL của
[DINish](data/OFL-DINish.txt), [Cousine](data/OFL-Cousine.txt) và giấy phép MIT
của Tigr.

### Chuẩn hóa Unicode cho nhãn

`tigr_display_text` tạo bản NFC theo Unicode 17 để đo, ngắt dòng và vẽ.
Hàm ghép dấu tổ hợp Latin, dakuten tiếng Nhật và Jamo tiếng Hàn, đồng thời
giữ các dạng tương thích như kana halfwidth. Giữ chuỗi gốc và chỉ số con
trỏ trong ô chỉnh sửa. Mã chuyển đổi và bảng dữ liệu chạy bằng Tigr trên
các nền tảng, với [giấy phép dữ liệu Unicode](data/LICENSE-unicode.txt).

Tạo lại bảng bằng `tools/generate_nfc.tg` từ `UnicodeData.txt` và
`DerivedNormalizationProps.txt` của [Unicode 17.0.0](https://www.unicode.org/Public/17.0.0/ucd/).
Lệnh `readability.exe unicode-nfc <NormalizationTest.txt>` dùng bộ kiểm chuẩn
cùng phiên bản. Lệnh `readability.exe canonical-labels <out_dir> fonts`
so pixel và bề rộng của các nhãn tương đương qua DaoMaiUI.

### Xuống dòng và rút gọn nhãn

Truyền cùng font cho `tigr_wrap_label(text, font, max_px)` hoặc
`tigr_ellipsize_label(text, font, max_px)` trong `src/label_layout.tg` và
hàm vẽ. Hai hàm chuẩn hóa NFC và dùng `tigr_label_width(text, font)` để đo theo cách DaoMaiUI làm tròn từng nhóm ký tự dùng chung một font.
`max_px` là bề rộng khả dụng theo pixel vật lý.

Xuống dòng ưu tiên khoảng trắng, dấu nối và ranh giới giữa chữ Hán hoặc kana.
Khi phải chia từ dài, hàm giữ nguyên cụm Unicode, khoảng trắng không ngắt,
kana halfwidth có dấu và cụm nguyên âm trước với phụ âm Thái. Dấu câu mở
đi cùng phần sau, dấu câu đóng CJK và kana nhỏ đi cùng phần trước. Một nhóm
bất khả phân có thể rộng hơn ô. Hàm rút gọn bỏ cả nhóm để dành chỗ cho dấu
ba chấm. Cách ngắt tiếng Thái dựa trên cụm chữ và khoảng trắng.

`readability.exe unicode-graphemes <GraphemeBreakTest.txt>` kiểm bảng phân
cụm theo [UAX #29](https://www.unicode.org/reports/tr29/).
`readability.exe label-layout <out_dir> fonts` kiểm xuống dòng và rút gọn
trên tám ngôn ngữ, dùng quy tắc xuống dòng cho nhãn theo phạm vi ở trên.
Với tiếng Thái, phép thử kiểm thứ tự dấu, vùng mực của tầng thanh và biên
cụm chữ khi ngắt dòng hoặc thêm dấu ba chấm ở DPI 100–200%.
Bảng `src/grapheme_data.tg` có thể tạo lại bằng `tools/generate_graphemes.tg`
từ ba tệp `GraphemeBreakProperty.txt`, `DerivedCoreProperties.txt` và
`emoji-data.txt` của [Unicode 17.0.0](https://www.unicode.org/Public/17.0.0/ucd/).

## Build

Windows, cần DaoMai (Tigr):

```powershell
daomai install -y tigr_fs
.\build.ps1
```

Kiểm tra chữ nhỏ / small-text check: `tools/readability.tg` draws Vietnamese and Spanish at 9-14 px through tigr_daomaiui's
own text path, beside a reference face. Build it with `--path tools` and tigr_daomaiui, then
`readability.exe <out_dir> TigrUI-Regular.ttf TigrUI-Bold.ttf <ref.ttf> <ref-bold.ttf>`.

Để so hai bộ font xuất ra từ `fonts/app`, chạy
`readability.exe <out_dir> <before_app_dir> <after_app_dir>`. Bài kiểm vẽ ở 9–20 px
và in tỷ lệ lượng mực nằm trong pixel có độ phủ ít nhất 224/255, kèm tổng lượng mực.
Tệp `small-faces.bmp` đặt bản trước ở trái, bản sau ở phải, ở kích thước hiển thị thật.

Các phép đo theo vai trò dùng bộ vẽ DaoMaiUI ở 9–20 px. Thêm `src`, `tools` và
các thư mục module vào đường dẫn khi chạy với DaoMai.

```text
score.exe roles C:/Windows/Fonts fonts/app
score.exe app-icons <lucide.ttf> fonts/app
readability.exe locales <out_dir> fonts
readability.exe cjk-coverage <out_dir> fonts data
```

`roles` báo độ giống vùng mực riêng cho từng ký tự và cả câu cùng tỷ lệ bề rộng.
Thêm `scalable` ở cuối lệnh `roles` để đo bản scalable, hoặc `holdout` để đo
các dòng kiểm riêng cho Regular, Semibold và Bold. Báo cáo gồm điểm bình quân
từng glyph, sai số advance trung bình/lớn nhất theo phần nghìn em và sai lệch
bề rộng lớn nhất của các tiền tố theo đơn vị 1/64 px.
`app-icons` đo 140 mã Lucide tương thích, dùng file từ [DaoMaiUI](https://github.com/conkiubebong/tigr_daomaiui/blob/f983decb3afe0bea32aff8ac6fbd05e925832cc7/daomaiui/resources/lucide.ttf)
có SHA-256 `55e868f053500d4e4298fac5515f2d4f63a10aa7b263b022ff96c126cd9e95dc`.
Chạy `score.exe compatible-icons <lucide.ttf> fonts/app` để kiểm từng glyph
Lucide đạt ít nhất 97% ở cỡ 9–20 px và đối chiếu pixel của từng icon riêng Tigr.
`readability.exe icon-compat <out_dir> <lucide.ttf> fonts/app` đi qua hàm nạp
và vẽ icon của DaoMaiUI ở DPI 100%, 125%, 150% và 200%.
`readability.exe glyph-compare <out_dir> <reference.ttf> <candidate.ttf> <9..20> <ký_tự>`
ghi bốn ảnh `glyph-phase-0.bmp` đến `glyph-phase-3.bmp`. Mỗi ảnh đặt glyph
đối chứng và glyph Tigr cạnh nhau; cột cuối tô xanh phần mực chỉ có ở đối
chứng, đỏ phần chỉ có ở Tigr và đen phần chung. Lệnh dùng cùng gốc vẽ,
baseline, hinting và bốn pha vật lý như `score.exe glyph-profile`.
Các font đối chứng chữ Windows chỉ được nạp để đo.

`score.exe corpus <system_font_dir> <fonts_app_dir> [holdout]` đo từng nhóm
tiếng Anh, Việt, Bồ Đào Nha và Tây Ban Nha trong 12 cỡ. Mỗi nhóm báo điểm
vùng mực trung bình/thấp nhất và sai lệch bề rộng tiền tố trung bình/lớn nhất.
Thêm `holdout` để dùng bộ nhãn độc lập. Lệnh `verify-ui-metrics` kiểm tra
thêm thứ tự bảng kerning, giá trị từng cặp và tính nhất quán giữa các bản.

`score.exe corpus <system_font_dir> <fonts_app_dir> holdout optical placement`
giữ nét Tigr và phát lại cùng dòng theo bề rộng ký tự của font đối chứng, theo
kerning của đối chứng, rồi theo cả hai. Khi dùng cùng một font cho cả ba vai
trò, ảnh phát lại phải trùng từng pixel với ảnh vẽ thông thường. Các điểm phát
lại giúp chọn phần cần chỉnh. Cổng nghiệm thu vẫn dùng điểm dòng thông thường.

`locales` vẽ ba câu thực tế cho mỗi ngôn ngữ English, Tiếng Việt, 中文, 日本語,
한국어, ไทย, Português và Español ở 10, 12 và 14 px với Regular/Bold và font
dự phòng tiếng Trung giản thể,
tiếng Nhật và tiếng Thái. Mẫu tiếng Nhật kiểm tra thêm katakana halfwidth và
dấu đục/bán đục dạng rời dành cho halfwidth.
Thêm `optical` sau đường dẫn `fonts` để kiểm đúng font tương thích của cả ba
độ đậm ở DPI 100%, 125%, 150% và 200% (7 pt, tương ứng 9, 12, 14 và 19 px),
kèm một mẫu 11 px cho nét nhỏ Semibold.
Thêm `stress` sau `optical` để vẽ lại 120 tổ hợp ngôn ngữ/độ đậm/cỡ
trong 32 vòng bằng cùng family và handle. Lệnh kiểm fallback, advance và
raster không đổi giữa các vòng; CI chạy trên gói đã đóng và dùng
`--mem-stats` để phát hiện phân bổ còn sống. Ảnh preview giữ nguyên.
Ca tổ hợp Unicode ngoài tập mẫu và chất lượng dấu theo từng cụm vẫn cần kiểm riêng.
`cjk-coverage` kiểm mã glyph và advance cho toàn bộ hai bộ chữ Hán, vẽ mẫu ngoài tập cũ,
kiểm font SC/JP được chọn đúng theo locale và so các mẫu hình vùng ở 9, 12, 16, 20 px
bằng bộ vẽ DaoMaiUI. Nét của cả hai nguồn AOSP có thể khác nhau kể cả ở chữ ngoài nhóm mẫu vùng.

Mốc kiểm `efa84d9` với DaoMai 0.2.71: gói ứng dụng có SHA-256
`D11EC9FE9DC522CAB6A31934270B2BD042CC31184DEC8698E74B79A4CE0CB052`, trùng bản
build bằng 0.2.70. `verify-optical-ui`, `verify-role-pixels`, `cjk-coverage`,
`canonical-labels` và `locales optical stress` đều đạt; stress 32 vòng × 120 ca
giữ nguyên handle, fallback, advance và raster, với `live=0`. Font tương thích
khớp 1.539 icon Lucide ở từng cỡ 9–20 px. Trong tập chữ độc lập, digits tương
thích đạt trung bình/thấp nhất 95,6%/93,7%, console 89,2%/80,9%; Regular tiếng
Việt 87,6%/81,7%, Bold tiếng Việt 11 px 87,7%/83,2%. Các điểm chữ còn dưới
mục tiêu 95% và cần tiếp tục sửa nét. Bộ 408 icon Tigr riêng giữ hình khác nhau
ở 9–20 px; 137 icon có nhiều mảnh ở 20 px nhập thành một tại 9 px, đang được
rà soát độ rõ theo từng hình.

Gói Windows kết hợp chữ số Original, Mono Original và Semibold 12 px có
SHA-256 `EA2D8B6F6FEFE473EB68AFBD4886ED2CF9B00ED87BE700081AEA75DE6449F4E4`.
Manifest khớp 298/298 tệp; so với gói `012f87b`, chỉ ba face được thay và
thêm một face chữ số 14 px. Kiểm `verify-optical-ui`, `verify-role-pixels`,
`verify-ui-metrics`, dấu Việt, tám locale ở bốn mức DPI và stress 32 vòng đều
đạt `live=0`. Đây là kết quả build cục bộ; điểm chữ Original vẫn dưới 95%.

Gói tiếp theo chỉnh nét dấu trừ của Digits, chân chữ `i` của Mono và
Semibold 11 px có SHA-256
`804123A60B637D5606C922610138E8AADC39EC069801AD095FCADC6ACF6A3C82`.
Trên tập holdout 9–20 px, Digits Original tăng 58,4% lên 59,4%, Mono
Original 57,9% lên 58,6%; Regular và Bold giữ nguyên. Cả 60 ô vai trò × cỡ
đều không giảm. Bản Compatible giữ nguyên số đo và chỉ bốn face trong gói
thay đổi so với gói trước. Xem log và phép đo tại `work/evidence/combined-v3`.

Gói `combined-v4` chỉnh số `4` Original, số `0` Mono Original, thân chữ
Regular 20 px và 49 icon Tigr riêng ở 9 px. ZIP có SHA-256
`481FEB41BA9E564F9048A5AA2A45F404C9589A2F4492FB4BFE20C088E16677E9`;
manifest khớp 298/298 tệp. So với v3, đúng sáu face đổi: hai Digits,
một Mono, một Regular 20 px và hai face icon 9 px (Original/Compatible).
Trên tập role holdout, Regular 69,8→70,3%, Digits 59,4→60,0%, Mono
58,6→58,8%; Semibold và Bold giữ nguyên. Bộ icon giữ đủ 1.539 glyph Lucide
khớp contour trên 13 face; 480 icon themed qua 5.760 raster. Số icon cũ
nhập hết mảnh ở 9 px giảm 137→88, còn cần chỉnh tiếp. Kiểm tám ngôn ngữ,
dấu Thái, Jamo, CJK, layout và stress 32 × 120 lượt đạt `live=0` trên Windows.
Bằng chứng nằm ở `work/evidence/combined-v4`; chữ Original vẫn dưới 95%.
Regular 20 px dùng thân mảnh hơn cho `a/e/c/g`; một số thân chữ `e`, `ả`, `ạ`
được căn cùng, nhưng `á/à/ã` giữ nét cũ vì các biến thể đã thử giảm điểm
trên nhãn kiểm. Chênh độ dày này còn cần xử lý ở vòng tiếp theo.

### Tạo và kiểm gói font ứng dụng

Trên Windows, cài các module cần cho DaoMai rồi tạo gói ZIP mới từ các bản
font đầu vào đã ghim. Lệnh in SHA-256 của gói sau khi build. ZIP dùng thứ tự
tệp và dấu thời gian cố định. Giấy phép trong gói dùng UTF-8 và xuống dòng
LF. Artifact `app-fonts` trên GitHub Actions đi kèm `app-fonts.zip.sha256`.

```powershell
daomai install -y tigr_fs
daomai install -y tigr_win32
daomai install -y tigr_daomaiui
.\tools\build-app-package.ps1 -Archive work/app-fonts.zip -CalibrationOut work/ci-calibration
```

Gói ứng dụng dùng lại tệp nguồn trong `work/noto/`: AOSP Droid Sans cho chữ Hán,
Noto cho chữ Thái và mono. Bản dựng kiểm tra SHA-256 từng tệp trước khi tạo font;
các URL tải trỏ tới commit cố định của upstream. Gói vẫn có thành phần OFL khác.

Các glyph console được chọn từ [Noto Sans Mono](https://github.com/google/fonts/tree/d50d12f162efc7bde4ce60f64b03949c56c9f317/ofl/notosansmono) giữ độ rộng ô Tigr và mang theo giấy phép SIL OFL 1.1 trong gói.

Trên Linux hoặc macOS, chuẩn bị `tigr_fs` và `tigr_daomaiui` trong `modules/`
rồi chạy từ thư mục mã nguồn. Với DaoMai 0.2.71, dùng Windows hoặc Linux x64
để cài module trước khi chép sang macOS. Dùng SHA-256 nhận từ nơi phát hành gói.

```bash
bash tools/verify-app-package.sh /path/to/app-fonts.zip "$package_sha256" work/font-preview work/ci-calibration
```

Bài kiểm xác minh checksum gói và các tệp bên trong, rồi dùng DaoMaiUI để
kiểm chữ, cách xuống dòng và icon. Thư mục ảnh có `PREVIEW-SHA256SUMS` để
đối chiếu kết quả giữa các máy. Có thể đặt `DAOMAI` thành đường dẫn tuyệt đối
đến trình biên dịch cần dùng.

### Kiểm gói font trên Linux

Giải nén gói ứng dụng vào `release-check` rồi chạy `sha256sum -c SHA256SUMS`
trong thư mục đó. Từ thư mục mã nguồn, dùng DaoMai và module đã cài để chạy
hai công cụ với thư mục `fonts` vừa giải nén. Tạo thư mục ảnh trước khi chạy
`readability` với tính năng `font-existing-output`.
Các lệnh dùng `run --native`. Trên DaoMai 0.2.62 Linux, tệp thực thi độc lập
tạo bằng `build` đã mở thư mục gốc thay cho đường dẫn TTF khi chạy phép kiểm.

```bash
mkdir -p release-check/preview
paths=(--path src --path tools)
for path in modules/*/; do paths+=(--path "$path"); done
daomai run --native --mem-stats "${paths[@]}" tools/score.tg -- \
    verify-optical-ui release-check/fonts
daomai run --native --mem-stats --features font-existing-output "${paths[@]}" \
    tools/readability.tg -- locales release-check/preview release-check/fonts optical
daomai run --native --mem-stats --features font-existing-output "${paths[@]}" \
    tools/readability.tg -- cjk-coverage release-check/preview release-check/fonts data
```

Để phân tích vùng mực của chữ nhỏ, chạy `score ink-profile <thư_mục_font_Windows> <fonts/app>`
với DaoMaiUI. Công cụ dùng cùng gốc vẽ và baseline cho bốn pha ngang ở các cỡ
9–20 px của Regular, Semibold và Bold, rồi in hai bảng phân biệt bằng cột đầu
`glyph` và `stem`. Hàng `glyph` báo điểm chồng mực và tổng alpha của từng font
cho toàn chữ và ba dải. Biên của các dải lấy theo chữ cơ sở trong font đối chứng.
Dải giữa có thể gồm một phần dấu. Dấu dưới thân được đo cả trong dải dưới.
Hàng `stem` báo độ rộng theo tổng alpha của nét trái chữ H (đơn vị 1/100 px)
và số pixel có alpha 10–90% trên cùng một hàng cắt nét. Số pixel trung gian
mô tả mép nét thẳng tại hàng đó. Điểm chồng mực của cả nhãn vẫn lấy từ `score corpus`.

### Kiểm gói font trên Android

Với DaoMai 0.2.70 và DaoMaiUI 0.4.12, build `tools/score.tg` và
`tools/readability.tg` với `--target android-arm64` hoặc `android-armv7`.
Truyền cùng các đường dẫn module như ở phần Linux và bật
`--features font-existing-output` cho `readability`. Bảng NFC được khởi tạo
theo từng nhóm tối đa 128 dòng để bộ biên dịch ARM64 xử lý được toàn bộ dữ liệu.

Trong thư mục làm việc ghi được trên thiết bị, giải nén gói và kiểm
`SHA256SUMS`. Tạo thư mục `preview` trước khi chạy. Dùng tệp Lucide đã ghim
trong phần tương thích ở trên, chép hai danh sách CJK từ `data/` vào
`data/` trên thiết bị và chuyển kèm thư mục hiệu chuẩn từ cùng lượt build.

```sh
./score verify-optical-ui fonts
./score verify-role-pixels fonts work/vi-compatible-calibration
./score compatible-icons lucide.ttf fonts/app
./readability locales preview fonts optical
./readability canonical-labels preview fonts
./readability console-preview preview fonts
./readability label-layout preview fonts
./readability cjk-coverage preview fonts data
./readability icon-compat preview lucide.ttf fonts/app
./readability icon-sets preview fonts/app
sha256sum preview/*.bmp
```

Đối chiếu SHA-256 của ảnh với lần dựng từ cùng gói trên máy đối chứng.
`locales` dùng bộ vẽ CPU của DaoMaiUI để kiểm tám ngôn ngữ ở DPI 100%,
125%, 150% và 200%.

Các bản chữ nhỏ dùng cùng hình thân chữ và bề rộng với bản scalable TigrUI.
Chúng căn đường cơ sở, x-height và cap height vào hàng pixel của cỡ danh định.
Advance của các glyph UI trong vùng đến U+1FFF có thể kiểm lại bằng
`score.exe verify-ui-metrics <fonts_app_dir>` cho tất cả cỡ 9–32 px.
