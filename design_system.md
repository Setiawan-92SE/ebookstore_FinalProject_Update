# Design System — *The Collector's Archive*
**Flutter Mobile App | Dark Library Aesthetic**

---

## 1. Landasan Desain

**Subject:** Aplikasi koleksi premium — buku langka, artefak, atau kurasi konten berkelas tinggi.  
**Audience:** Kolektor dan pembaca serius yang menghargai estetika tradisional dan material dunia nyata.  
**Single Job:** Memberi rasa bahwa setiap item yang disimpan adalah sesuatu yang *berharga untuk dijaga*.

**Inspirasi visual:** Perpustakaan tua berlampu lilin — bukan modern minimalis. Kayu gelap, emas kusam, cahaya yang datang dari satu titik seperti sumber pengetahuan tunggal.

**Anti-pattern yang dihindari:**
- Tidak ada card dengan border-radius besar ala Material 3 default
- Tidak ada warna accent yang terlalu vivid/neon
- Tidak ada gradient purple-pink yang generik
- Tidak ada animasi bounce yang terasa "startup"

---

## 2. Token Warna

```dart
// lib/core/theme/app_colors.dart

abstract class AppColors {
  // === FOUNDATION ===
  // Bukan hitam murni — ini warna kayu mahoni tua di ruang gelap
  static const Color inkDeep    = Color(0xFF0D0A07);  // background utama
  static const Color inkSurface = Color(0xFF161009);  // card/surface
  static const Color inkLift    = Color(0xFF1F1610);  // elevated surface

  // === GOLD SYSTEM ===
  // Bukan kuning — ini emas yang sudah dipakai, bukan dipoles
  static const Color goldBright  = Color(0xFFD4A843);  // judul, icon aktif
  static const Color goldMuted   = Color(0xFF8A6B2E);  // label sekunder
  static const Color goldGhost   = Color(0xFF3D2E14);  // divider, border halus

  // === CAHAYA / GLOW ===
  // Hanya satu titik cahaya — seperti lampu di tengah perpustakaan
  static const Color lightBurst  = Color(0xFFFFF3CC);  // titik cahaya center
  static const Color lightHalo   = Color(0x33D4A843);  // ambient glow (20% opacity)

  // === TEKS ===
  static const Color textPrimary   = Color(0xFFF2E8D0); // krem hangat, bukan putih
  static const Color textSecondary = Color(0xFF9E8B6E); // seperti tinta yang memudar
  static const Color textDisabled  = Color(0xFF4A3E2C); // hampir hilang ke background

  // === SEMANTIC ===
  static const Color success = Color(0xFF5C7A4E); // hijau daun tua, bukan mint
  static const Color warning = Color(0xFFA0732A); // amber gelap
  static const Color error   = Color(0xFF7A3333); // merah bata, bukan merah terang
}
```

---

## 3. Tipografi

**Filosofi:** Display face yang dramatis dengan body yang mudah dibaca — bukan kombinasi yang sama untuk semua brief.

| Role | Typeface | Alasan |
|---|---|---|
| **Display** | `Cormorant Garamond` (Italic) | Serif klasik dengan ligature yang kuat — seperti judul buku edisi pertama |
| **Heading** | `Cormorant Garamond` (Regular/SemiBold) | Konsisten dengan display, authority tanpa kesan modern |
| **Body** | `Literata` | Didesain untuk reading experience panjang, sangat terbaca di layar kecil |
| **Label/Caption** | `Spectral SC` (Small Caps) | Small caps untuk metadata — terasa seperti cetakan letterpress |
| **Monospace/Data** | `Courier Prime` | Untuk nomor koleksi, ISBN, tahun — menambah rasa dokumen asli |

```dart
// lib/core/theme/app_typography.dart

abstract class AppTypography {
  // Font families
  static const String display  = 'CormorantGaramond';
  static const String body     = 'Literata';
  static const String label    = 'SpectralSC';
  static const String mono     = 'CourierPrime';

  // === SCALE (menggunakan sp — responsif terhadap text scaling sistem) ===
  
  // Display — judul halaman, hero text
  static TextStyle heroTitle(BuildContext ctx) => TextStyle(
    fontFamily: display,
    fontSize: _scale(ctx, min: 32, base: 40, max: 52),
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.15,
    letterSpacing: -0.5,
  );

  // Heading 1 — section title
  static TextStyle h1(BuildContext ctx) => TextStyle(
    fontFamily: display,
    fontSize: _scale(ctx, min: 24, base: 28, max: 36),
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.2,
    letterSpacing: 0.2,
  );

  // Heading 2 — card title
  static TextStyle h2(BuildContext ctx) => TextStyle(
    fontFamily: display,
    fontSize: _scale(ctx, min: 18, base: 21, max: 26),
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  // Body — paragraf teks utama
  static TextStyle bodyRegular(BuildContext ctx) => TextStyle(
    fontFamily: body,
    fontSize: _scale(ctx, min: 14, base: 15, max: 17),
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.7,
    letterSpacing: 0.1,
  );

  // Caption — metadata, label kecil
  static TextStyle caption(BuildContext ctx) => TextStyle(
    fontFamily: label,
    fontSize: _scale(ctx, min: 10, base: 11, max: 12),
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: 1.4,  // small caps butuh tracking lebih lebar
    height: 1.4,
  );

  // Eyebrow — kategori di atas judul (seperti "THE COLLECTOR'S CHOICE" di referensi)
  static TextStyle eyebrow(BuildContext ctx) => TextStyle(
    fontFamily: label,
    fontSize: _scale(ctx, min: 9, base: 10, max: 11),
    fontWeight: FontWeight.w500,
    color: AppColors.goldMuted,
    letterSpacing: 2.5,
    height: 1.4,
  );

  // Mono — nomor, kode, ISBN
  static TextStyle mono(BuildContext ctx) => TextStyle(
    fontFamily: mono,
    fontSize: _scale(ctx, min: 11, base: 12, max: 13),
    color: AppColors.goldMuted,
    letterSpacing: 0.5,
  );

  // === HELPER: fluid type scale ===
  static double _scale(
    BuildContext ctx, {
    required double min,
    required double base,
    required double max,
  }) {
    final width = MediaQuery.of(ctx).size.width;
    // Linear interpolation antara 320px (min) dan 480px (max)
    final t = ((width - 320) / (480 - 320)).clamp(0.0, 1.0);
    return (min + (max - min) * t).clamp(min, max);
  }
}
```

---

## 4. Spacing & Layout

```dart
// lib/core/theme/app_spacing.dart

abstract class AppSpacing {
  // === GRID SYSTEM ===
  // Bukan 8px grid biasa — menggunakan 6px base karena lebih harmonis dengan
  // proporsi tipografi serif klasik (leading 1.2× dari 6 = 7.2, dll.)
  
  static const double unit = 6.0;

  static double get xs  => unit * 1;  // 6
  static double get sm  => unit * 2;  // 12
  static double get md  => unit * 3;  // 18
  static double get lg  => unit * 4;  // 24
  static double get xl  => unit * 6;  // 36
  static double get xxl => unit * 8;  // 48
  static double get hero => unit * 12; // 72

  // === RESPONSIVE HORIZONTAL PADDING ===
  // Screen < 360px: 16px padding (ketat tapi tidak sempit)
  // Screen 360–480px: 20–24px
  // Screen > 480px (tablet/foldable): 32–48px
  static double horizontalPadding(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 360) return 16;
    if (w < 480) return 16 + ((w - 360) / 120) * 8;
    return 32 + ((w - 480) / 320).clamp(0, 1) * 16;
  }

  // === CONTENT MAX WIDTH ===
  // Di tablet landscape, konten tidak boleh stretching penuh
  static double contentMaxWidth(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    return w > 600 ? 560 : double.infinity;
  }
}
```

---

## 5. Radius & Elevasi

```dart
// lib/core/theme/app_shape.dart

abstract class AppShape {
  // Filosofi: radius kecil atau nol — bukan rounded yang terlalu "app-ish"
  // Buku tidak punya sudut melengkung. Pigura foto tidak punya sudut melengkung.
  
  static const double none   = 0;
  static const double subtle = 2.0;  // default card — hampir sharp
  static const double soft   = 4.0;  // input field, chip
  static const double button = 2.0;  // tombol tetap tajam, berkarakter

  static BorderRadius get cardRadius    => BorderRadius.circular(subtle);
  static BorderRadius get inputRadius   => BorderRadius.circular(soft);
  static BorderRadius get buttonRadius  => BorderRadius.circular(button);
}

abstract class AppElevation {
  // Shadow tidak putih/abu biasa — shadow berwarna coklat tua
  // agar terasa seperti bayangan di atas permukaan kayu
  
  static List<BoxShadow> card() => [
    BoxShadow(
      color: Colors.black.withOpacity(0.4),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: AppColors.goldGhost.withOpacity(0.15),
      blurRadius: 24,
      offset: const Offset(0, 0),
      spreadRadius: -4,
    ),
  ];

  static List<BoxShadow> glow() => [
    BoxShadow(
      color: AppColors.lightHalo,
      blurRadius: 40,
      spreadRadius: 0,
      offset: Offset.zero,
    ),
  ];
}
```

---

## 6. Komponen Utama

### 6.1 HeroHeader — Repro dari referensi gambar

```dart
// Komponen ini adalah signature element desain ini.
// Satu titik cahaya (light burst) dari tengah — semua elemen lain mengorbit cahaya itu.

class HeroHeader extends StatelessWidget {
  final String eyebrowText;  // "THE COLLECTOR'S CHOICE"
  final String titleLine1;   // "The Art of"
  final String titleLine2;   // "Silent"
  final String titleLine3;   // "Architecture"
  final Widget backgroundImage;

  const HeroHeader({
    super.key,
    required this.eyebrowText,
    required this.titleLine1,
    required this.titleLine2,
    required this.titleLine3,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext ctx) {
    final h = MediaQuery.of(ctx).size.height;
    final heroH = (h * 0.55).clamp(320.0, 500.0);  // responsif vertikal

    return SizedBox(
      height: heroH,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Layer 1: foto background (rak buku, perpustakaan)
          backgroundImage,

          // Layer 2: gradient gelap dari tepi ke tengah (vignette)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 0.85,
                colors: [
                  Colors.transparent,
                  AppColors.inkDeep.withOpacity(0.6),
                  AppColors.inkDeep.withOpacity(0.92),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Layer 3: cahaya burst dari tengah — SIGNATURE ELEMENT
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.lightBurst.withOpacity(0.6),
                    AppColors.goldBright.withOpacity(0.2),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
          ),

          // Layer 4: konten teks — eyebrow + judul
          Positioned(
            left: AppSpacing.horizontalPadding(ctx),
            right: AppSpacing.horizontalPadding(ctx),
            bottom: AppSpacing.xl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Eyebrow — small caps, spasi lebar
                Text(eyebrowText, style: AppTypography.eyebrow(ctx)),
                SizedBox(height: AppSpacing.xs),
                // Divider tipis emas sebelum judul
                Container(
                  width: 32,
                  height: 1,
                  color: AppColors.goldMuted.withOpacity(0.6),
                ),
                SizedBox(height: AppSpacing.sm),
                // Judul italic dramatis
                Text(
                  '$titleLine1\n$titleLine2\n$titleLine3',
                  style: AppTypography.heroTitle(ctx),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### 6.2 CollectionCard — Card item koleksi

```dart
// Bukan card putih dengan shadow abu. Ini surface gelap dengan border emas samar.
// Foto item ada di atas, metadata di bawah — seperti label museum.

class CollectionCard extends StatelessWidget {
  final String imageUrl;
  final String category;
  final String title;
  final String year;
  final String collectionId;

  @override
  Widget build(BuildContext ctx) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inkSurface,
        borderRadius: AppShape.cardRadius,
        border: Border.all(color: AppColors.goldGhost, width: 0.5),
        boxShadow: AppElevation.card(),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar item — rasio 3:4 untuk buku/portrait
          AspectRatio(
            aspectRatio: 3 / 4,
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),
          // Metadata area
          Padding(
            padding: EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.toUpperCase(), style: AppTypography.eyebrow(ctx)),
                SizedBox(height: AppSpacing.xs),
                Text(title, style: AppTypography.h2(ctx), maxLines: 2),
                SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(year, style: AppTypography.mono(ctx)),
                    Text('#$collectionId', style: AppTypography.mono(ctx)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### 6.3 GoldDivider — Divider berkarakter

```dart
class GoldDivider extends StatelessWidget {
  final double indent;
  const GoldDivider({this.indent = 0});

  @override
  Widget build(BuildContext ctx) {
    return Row(
      children: [
        if (indent > 0) SizedBox(width: indent),
        Expanded(
          child: Container(
            height: 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.goldMuted.withOpacity(0.5),
                  AppColors.goldBright.withOpacity(0.3),
                  AppColors.goldMuted.withOpacity(0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
```

---

### 6.4 PrimaryButton & GhostButton

```dart
// Primary: emas gelap — bukan mengkilap
// Ghost: border emas tipis — terasa seperti pilihan sekunder yang elegan

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext ctx) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.goldBright,
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(borderRadius: AppShape.buttonRadius),
        ),
        child: Text(
          label.toUpperCase(),
          style: AppTypography.eyebrow(ctx).copyWith(
            color: AppColors.inkDeep,
            letterSpacing: 2.0,
          ),
        ),
      ),
    );
  }
}

class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext ctx) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.goldMuted, width: 0.8),
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(borderRadius: AppShape.buttonRadius),
        ),
        child: Text(
          label.toUpperCase(),
          style: AppTypography.eyebrow(ctx).copyWith(
            color: AppColors.goldMuted,
            letterSpacing: 2.0,
          ),
        ),
      ),
    );
  }
}
```

---

### 6.5 ArchiveTextField — Input field

```dart
// Input field yang terasa seperti mengisi formulir perpustakaan tua.
// Label di atas (tidak floating), border bawah saja — bukan box penuh.

class ArchiveTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext ctx) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: AppTypography.caption(ctx)),
        SizedBox(height: AppSpacing.xs),
        TextField(
          controller: controller,
          style: AppTypography.bodyRegular(ctx),
          cursorColor: AppColors.goldBright,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.bodyRegular(ctx).copyWith(
              color: AppColors.textDisabled,
            ),
            filled: true,
            fillColor: AppColors.inkLift,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide: BorderSide(color: AppColors.goldGhost, width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppShape.inputRadius,
              borderSide: BorderSide(color: AppColors.goldBright, width: 1.0),
            ),
          ),
        ),
      ],
    );
  }
}
```

---

## 7. Responsivitas: Strategi Layar

```dart
// lib/core/utils/screen_utils.dart

enum ScreenSize { compact, medium, expanded }

class ScreenUtils {
  static ScreenSize of(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 360) return ScreenSize.compact;    // HP kecil lama
    if (w < 600) return ScreenSize.medium;     // HP normal
    return ScreenSize.expanded;                 // Tablet / foldable
  }

  // Grid kolom untuk daftar koleksi
  static int gridColumns(BuildContext ctx) {
    switch (of(ctx)) {
      case ScreenSize.compact:  return 1;
      case ScreenSize.medium:   return 2;
      case ScreenSize.expanded: return 3;
    }
  }

  // Apakah bottom nav visible atau diganti rail (tablet)
  static bool useNavRail(BuildContext ctx) {
    return MediaQuery.of(ctx).size.width >= 600;
  }
}
```

**Breakpoint Visual:**

```
┌────────────────────────────────────────────────┐
│ < 360px (compact)                              │
│ - 1 kolom grid                                 │
│ - Padding horizontal: 16px                     │
│ - HeroHeader: 55vh, judul scale min            │
│ - Bottom navigation bar                        │
├────────────────────────────────────────────────┤
│ 360–599px (medium) — TARGET UTAMA              │
│ - 2 kolom grid                                 │
│ - Padding horizontal: 16–24px (fluid)          │
│ - HeroHeader: 55vh, judul scale base           │
│ - Bottom navigation bar                        │
├────────────────────────────────────────────────┤
│ ≥ 600px (expanded — tablet/foldable)           │
│ - 3 kolom grid                                 │
│ - Padding horizontal: 32–48px (fluid)          │
│ - HeroHeader: 45vh, judul scale max            │
│ - Navigation rail (kiri), konten max-width 560 │
└────────────────────────────────────────────────┘
```

---

## 8. Animasi & Motion

```dart
// lib/core/theme/app_motion.dart

abstract class AppMotion {
  // Filosofi: lambat, intentional — bukan bounce atau spring agresif
  // Seperti membalik halaman buku, bukan like button yang meledak

  static const Duration instant  = Duration(milliseconds: 100);
  static const Duration fast     = Duration(milliseconds: 220);
  static const Duration standard = Duration(milliseconds: 350);
  static const Duration slow     = Duration(milliseconds: 550);
  static const Duration dramatic = Duration(milliseconds: 900); // untuk page transition

  // Curve default — ease keluar, lambat di akhir
  static const Curve defaultCurve  = Curves.easeOutCubic;
  static const Curve enterCurve    = Curves.easeOut;
  static const Curve exitCurve     = Curves.easeIn;

  // Page transition: fade + slide ke atas, lambat dan elegan
  static PageRouteBuilder<T> pageRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: dramatic,
      reverseTransitionDuration: standard,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: enterCurve),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04), // sedikit ke atas — subtle
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: defaultCurve)),
            child: child,
          ),
        );
      },
    );
  }

  // Respect reduced motion
  static Duration adaptive(BuildContext ctx, Duration d) {
    final reduce = MediaQuery.of(ctx).disableAnimations;
    return reduce ? Duration.zero : d;
  }
}
```

---

## 9. ThemeData Flutter (Ringkasan)

```dart
// lib/core/theme/app_theme.dart

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.inkDeep,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.goldBright,
      secondary: AppColors.goldMuted,
      surface: AppColors.inkSurface,
      onPrimary: AppColors.inkDeep,
      onSurface: AppColors.textPrimary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.inkDeep,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: AppTypography.display,
        fontSize: 20,
        fontStyle: FontStyle.italic,
        color: AppColors.textPrimary,
      ),
      iconTheme: IconThemeData(color: AppColors.goldMuted),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.inkSurface,
      selectedItemColor: AppColors.goldBright,
      unselectedItemColor: AppColors.textDisabled,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(
        fontFamily: AppTypography.label,
        fontSize: 10,
        letterSpacing: 1.2,
      ),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.goldGhost,
      thickness: 0.5,
    ),
    iconTheme: IconThemeData(color: AppColors.goldMuted, size: 22),
  );
}
```

---

## 10. pubspec.yaml — Font Dependencies

```yaml
flutter:
  fonts:
    - family: CormorantGaramond
      fonts:
        - asset: assets/fonts/CormorantGaramond-Regular.ttf
        - asset: assets/fonts/CormorantGaramond-Italic.ttf
          style: italic
        - asset: assets/fonts/CormorantGaramond-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/CormorantGaramond-SemiBoldItalic.ttf
          weight: 600
          style: italic

    - family: Literata
      fonts:
        - asset: assets/fonts/Literata-Regular.ttf
        - asset: assets/fonts/Literata-Italic.ttf
          style: italic

    - family: SpectralSC
      fonts:
        - asset: assets/fonts/SpectralSC-Regular.ttf
        - asset: assets/fonts/SpectralSC-Medium.ttf
          weight: 500

    - family: CourierPrime
      fonts:
        - asset: assets/fonts/CourierPrime-Regular.ttf
```

> Semua font di atas tersedia gratis di **Google Fonts** dan dapat diunduh atau digunakan via paket `google_fonts`.

---

## 11. Aturan "Jangan Lakukan"

| ❌ Hindari | ✅ Gantinya |
|---|---|
| `Colors.white` sebagai teks | `AppColors.textPrimary` (#F2E8D0) |
| `BorderRadius.circular(12)` pada card | `AppShape.cardRadius` (2px) |
| Shadow hitam solid | `AppElevation.card()` dengan shadow berwarna |
| Gradient ungu/biru generik | Radial gradient emas ke transparan |
| `FontWeight.bold` di semua heading | Gunakan italic sebagai emphasis, bukan bold |
| Animasi spring/bounce | `Curves.easeOutCubic` + durasi 350ms+ |
| Accent hijau/merah terang | `AppColors.success/warning/error` yang sudah disesuaikan |
| Margin/padding hardcoded angka random | Selalu pakai `AppSpacing.*` |

---

*Design System v1.0 — The Collector's Archive*  
*Dibuat untuk: Flutter Mobile App, dark library aesthetic*
