import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─── Color palette (all values extracted from the HTML design) ────────────────
class AppColors {
  AppColors._();

  // Background gradient
  static const Color backgroundStart = Color(0xFF1E1B4B); // indigo-950
  static const Color backgroundEnd = Color(0xFF020617); // slate-950

  // Glassmorphism
  static const Color glassBackground = Color(0x14FFFFFF); // rgba(255,255,255,0.08)
  static const Color glassBorder = Color(0x26FFFFFF); // rgba(255,255,255,0.15)

  // Tooltip bubble
  static const Color tooltipBg = Color(0x33FFFFFF); // rgba(255,255,255,0.20)
  static const Color tooltipBorder = Color(0x4DFFFFFF); // rgba(255,255,255,0.30)

  // Bar chart
  static const Color barBackground = Color(0x1AFFFFFF); // rgba(255,255,255,0.10)
  static const Color goldBarStart = Color(0xFFFEF08A); // yellow-200
  static const Color goldBarEnd = Color(0xFFEA580C); // orange-600
  static const Color goldBarGlow = Color(0xCCEA580C); // orange-600 ~80%
  static const Color chartDivider = Color(0x33FFFFFF); // rgba(255,255,255,0.20)

  // Text
  static const Color textWhite = Colors.white;
  static const Color textSecondary = Color(0xFFE5E7EB); // gray-200
  static const Color textSubtitle = Color(0xFF6B7280); // gray-500
  static const Color textAmber = Color(0xFFF59E0B); // amber-500
  static const Color textBarInactive = Color(0xFF9CA3AF); // gray-400

  // Tabs
  static const Color tabDivider = Color(0x1AFFFFFF); // rgba(255,255,255,0.10)

  // ─── Leaderboard ─────────────────────────────────────────────────────────────
  // purple accent shared across badge, bottom nav, rank badge
  static const Color purple = Color(0xFF8255E2);
  static const Color purpleLight = Color(0xFF9C76F2);
  // gradient stops for the leaderboard page background
  static const Color lbGradStart = Color(0xFFA782E9);
  static const Color lbGradMid1 = Color(0xFFD4C1F4);
  static const Color lbGradMid2 = Color(0xFFFFFFFF);
  static const Color lbGradMid3 = Color(0xFFF4EFFD);
  static const Color lbGradEnd = Color(0xFF8255E2);
  // leaderboard list card
  static const Color lbCardBg = Color(0x14FFFFFF);   // glass white/8 — dark theme
  static const Color lbCardBorder = Color(0x26FFFFFF); // white/15 — glass border
  static const Color lbCardRank = Colors.white;        // white on dark bg
  static const Color lbCardTitle = Colors.white;       // white on dark bg
  static const Color lbCardSubtitle = Color(0xFFD1D5DB); // gray-300 — readable on dark
  // podium cube — dark-theme purple-indigo tones
  static const Color cubeFront1 = Color(0xFF6D5BC8); // indigo-500 front top
  static const Color cubeFront2 = Color(0x994338AB); // indigo-700/60 front bottom
  static const Color cubeSide   = Color(0xFF4A3A9E); // darker indigo side face
  static const Color cubeTop    = Color(0xFF8B7BD8); // lighter highlight top face
  // bottom nav
  static const Color navBg = Color(0xFF8255E2);
  static const Color navActive = Colors.white;
  static const Color navInactive = Color(0x99FFFFFF); // white/60

  // ─── Login Screen ─────────────────────────────────────────────────────────
  static const Color loginBgStart = Color(0xFF2A0B3A);      // #2a0b3a
  static const Color loginBgEnd = Color(0xFF0A030F);        // #0a030f
  static const Color loginNeonPink = Color(0xFFFF00D4);     // #ff00d4
  static const Color loginNeonPurple = Color(0xFF9D00FF);   // #9d00ff
  static const Color loginBtnStart = Color(0xFFFF007A);     // #ff007a
  static const Color loginBtnEnd = Color(0xFFA000FF);       // #a000ff
  static const Color loginLabelBg = Color(0x80281432);      // rgba(40,20,50,0.5)
  static const Color loginLabelBorder = Color(0x1AFFFFFF);  // white/10
  static const Color loginBodyText = Color(0xFF9CA3AF);     // gray-400
  static const Color loginPinkUnderline = Color(0xFFEC4899);// pink-500

  // ─── Community Screen ─────────────────────────────────────────────────────────
  static const Color communityBgStart = Color(0xFF1A1438);    // #1a1438
  static const Color communityBgEnd = Color(0xFF0F0A1E);      // #0f0a1e
  static const Color communityAccent = Color(0xFF3B82F6);     // blue-500
  static const Color communityBadgeBg = Color(0xFF2563EB);    // blue-600
  static const Color communityCardBorder = Color(0x1AFFFFFF); // white/10
  static const Color communityTabDivider = Color(0x1AFFFFFF); // white/10
  static const Color communityTabActive = Color(0xFF3B82F6);  // blue-500
  static const Color communityTabInactiveText = Color(0x66FFFFFF); // white/40
  static const Color communitySourceText = Color(0xCCFFFFFF); // white/80
  static const Color communityTimestamp = Color(0x66FFFFFF);  // white/40
  static const Color communityDotActive = Colors.white;
  static const Color communityDotInactive = Color(0x4DFFFFFF);// white/30
  static const Color communitySkeletonBg = Color(0x0DFFFFFF); // white/5
  static const Color communitySkeletonItem = Color(0x1AFFFFFF);// white/10
  static const Color communityTimeAgo = Color(0x99FFFFFF);    // white/60

  // ─── Profile Screen ───────────────────────────────────────────────────────────
  // page background
  static const Color profileBg = Color(0xFF0F1218);          // #0f1218
  // card / section background
  static const Color profileCardBg = Color(0xFF1A1E26);      // #1a1e26
  // secondary text (#8e95a1)
  static const Color profileSecondaryText = Color(0xFF8E95A1);
  // dark button / row background
  static const Color profileButtonBg = Color(0xFF21262F);    // #21262f
  // subtle border
  static const Color profileBorderSubtle = Color(0xFF2D343F); // #2d343f
  // icon color (gray-400 equiv for settings icons)
  static const Color profileIconColor = Color(0xFF9CA3AF);   // gray-400
  // verified badge (blue-500)
  static const Color profileVerifiedBlue = Color(0xFF3B82F6);
  // inbox badge (rose-500)
  static const Color profileInboxBadge = Color(0xFFEF4444);  // rose-500
  // upgrade pro indigo icon
  static const Color profileProIcon = Color(0xFF818CF8);     // indigo-400
  // upgrade pro text
  static const Color profileProText = Color(0xFFE0E7FF);     // indigo-100
  // card glow shadow: rgba(255,255,255,0.03)
  static const Color profileCardGlow = Color(0x08FFFFFF);
  // inner-border highlight: rgba(255,255,255,0.10)
  static const Color profileInnerBorder = Color(0x1AFFFFFF);

  // ─── Map Screen ─────────────────────────────────────────────────────────────
  // page background (#f9f9f9)
  static const Color mapBgColor = Color(0xFFF9F9F9);
  // header / status-bar
  static const Color mapHeaderBorder = Color(0xFFF3F4F6); // gray-100
  static const Color mapTitleColor = Color(0xFF111827);   // gray-900
  static const Color mapBackColor = Color(0xFF3B82F6);    // blue-500
  // map pin circle (#FACC15 = yellow-400)
  static const Color mapPinBg = Color(0xFFFACC15);
  static const Color mapPinIconColor = Color(0xFF333333);
  static const Color mapPinBorderColor = Color(0x33FFFFFF); // white/20
  // zoom controls
  static const Color mapZoomPlusBg = Color(0xFF34D399);   // emerald-400
  static const Color mapZoomDivider = Color(0xFFF3F4F6);  // gray-100
  static const Color mapZoomMinusBar = Color(0xFF9CA3AF); // gray-400
  // world-map painter
  static const Color mapOceanFill = Color(0xFFE8F0FE);    // light blue
  static const Color mapLandFill = Color(0xFFB0BEC5);     // blue-gray (slate-300 equiv)
  static const Color mapLandBorder = Color(0xFF90A4AE);   // darker border
}

// ─── Theme & reusable decorations ─────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  // Decorations (const where possible)
  static const BoxDecoration dashboardGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.backgroundStart, AppColors.backgroundEnd],
    ),
  );

  static const BoxDecoration glassCardDecoration = BoxDecoration(
    color: AppColors.glassBackground,
    borderRadius: BorderRadius.all(Radius.circular(24)),
    border: Border.fromBorderSide(BorderSide(color: AppColors.glassBorder)),
  );

  static const BoxDecoration tooltipDecoration = BoxDecoration(
    color: AppColors.tooltipBg,
    borderRadius: BorderRadius.all(Radius.circular(8)),
    border: Border.fromBorderSide(BorderSide(color: AppColors.tooltipBorder)),
  );

  static const BoxDecoration glowBarDecoration = BoxDecoration(
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
    ),
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.goldBarStart, AppColors.goldBarEnd],
    ),
    boxShadow: [
      BoxShadow(color: AppColors.goldBarGlow, blurRadius: 35),
    ],
  );

  static const BoxDecoration inactiveBarDecoration = BoxDecoration(
    color: AppColors.barBackground,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(12),
    ),
  );

  // ─── Text styles (font sizes match Tailwind scale used in the HTML) ──────────
  // text-xl font-medium tracking-wide → header "Home"
  static TextStyle get displayTitle => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
        letterSpacing: 0.5,
      );

  // text-lg font-medium text-gray-200 → "Monthly Engagement"
  static TextStyle get sectionTitle => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      );

  // text-xl font-semibold → "Upcoming Actions"
  static TextStyle get cardTitle => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textWhite,
      );

  // text-lg font-medium → action item title
  static TextStyle get actionTitle => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
      );

  // text-sm text-gray-500 → action item subtitle
  static TextStyle get actionSubtitle => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textSubtitle,
      );

  // text-xl font-bold tracking-wide → price
  static TextStyle get priceText => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
        letterSpacing: 0.5,
      );

  // text-sm font-medium text-gray-500 → month label (inactive)
  static TextStyle get barLabel => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textSubtitle,
      );

  // text-sm font-bold text-amber-500 → month label (active)
  static TextStyle get barLabelActive => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.textAmber,
      );

  // text-sm text-gray-400 → bar percentage (inactive)
  static TextStyle get barPercentage => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textBarInactive,
      );

  // text-sm font-bold text-white → bar percentage (active)
  static TextStyle get barPercentageActive => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
      );

  // text-sm font-bold → tooltip price bubble
  static TextStyle get tooltipText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
      );

  // text-lg font-medium → active tab
  static TextStyle get tabActive => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
      );

  // text-lg text-gray-500 → inactive tab
  static TextStyle get tabInactive => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: AppColors.textSubtitle,
      );

  // ─── Leaderboard gradient background ───────────────────────────────────────
  static const BoxDecoration leaderboardGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: [0.0, 0.40, 0.60, 0.80, 1.0],
      colors: [
        AppColors.lbGradStart,
        AppColors.lbGradMid1,
        AppColors.lbGradMid2,
        AppColors.lbGradMid3,
        AppColors.lbGradEnd,
      ],
    ),
  );

  // ─── Leaderboard list card ────────────────────────────────────────────────
  static const BoxDecoration lbCardDecoration = BoxDecoration(
    color: AppColors.lbCardBg,
    borderRadius: BorderRadius.all(Radius.circular(20)),
    border: Border.fromBorderSide(
        BorderSide(color: AppColors.lbCardBorder)),
    boxShadow: [
      BoxShadow(
          color: Color(0x1AFFFFFF), blurRadius: 8, offset: Offset(0, 2)),
    ],
  );

  // ─── Leaderboard text styles ──────────────────────────────────────────────
  // header welcome subtitle
  static TextStyle get lbWelcomeLabel => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.navActive.withValues(alpha: 0.8),
      );

  // header user name
  static TextStyle get lbUserName => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
        letterSpacing: -0.3,
      );

  // rank number on list card
  static TextStyle get lbRank => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.lbCardRank,
      );

  // name on list card
  static TextStyle get lbCardName => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.lbCardTitle,
      );

  // country / subtitle on list card
  static TextStyle get lbCardCountry => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.lbCardSubtitle,
      );

  // points on list card
  static TextStyle get lbPoints => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.lbCardRank,
      );

  // bottom nav label
  static TextStyle get navLabel => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.3,
      );

  // ─── Login Screen decorations ─────────────────────────────────────────────
  static const BoxDecoration loginGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.loginBgStart, AppColors.loginBgEnd],
    ),
  );

  static const BoxDecoration loginButtonDecoration = BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(50)),
    gradient: LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [AppColors.loginBtnStart, AppColors.loginBtnEnd],
    ),
  );

  static const BoxDecoration loginLabelDecoration = BoxDecoration(
    color: AppColors.loginLabelBg,
    borderRadius: BorderRadius.all(Radius.circular(100)),
    border: Border.fromBorderSide(
      BorderSide(color: AppColors.loginLabelBorder),
    ),
  );

  static BoxDecoration loginNeonPinkGlow() => BoxDecoration(
        borderRadius: BorderRadius.circular(150),
        boxShadow: const [
          BoxShadow(
              color: Color(0x99FF00D4), blurRadius: 40, spreadRadius: 10),
          BoxShadow(
              color: Color(0x669D00FF), blurRadius: 80, spreadRadius: 20),
        ],
      );

  static BoxDecoration loginNeonPurpleGlow() => BoxDecoration(
        borderRadius: BorderRadius.circular(150),
        boxShadow: const [
          BoxShadow(
              color: Color(0x99FF00D4), blurRadius: 40, spreadRadius: 10),
          BoxShadow(
              color: Color(0x669D00FF), blurRadius: 80, spreadRadius: 20),
        ],
      );

  // ─── Login Screen text styles ─────────────────────────────────────────────
  // "9:41" status bar
  static TextStyle get loginStatusText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textWhite,
      );

  // "Dating" app name header — text-2xl font-medium tracking-wide
  static TextStyle get loginAppTitle => GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
        letterSpacing: 0.5,
      );

  // "Meet, Match, Connect..." — text-[28px] font-bold
  static TextStyle get loginHeadline => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
        height: 1.2,
        letterSpacing: -0.5,
      );

  // Subtitle paragraph — text-gray-400 text-sm
  static TextStyle get loginSubtitleText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.loginBodyText,
        height: 1.6,
      );

  // "Already have an account?" footer note
  static TextStyle get loginFooterNote => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.loginBodyText,
        height: 1.4,
      );

  // "Log in" link — text-white underline decoration-pink-500
  static TextStyle get loginLinkText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textWhite,
        decoration: TextDecoration.underline,
        decorationColor: AppColors.loginPinkUnderline,
      );

  // "Get Started" button — font-semibold text-lg
  static TextStyle get loginButtonLabel => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textWhite,
      );

  // Floating glass labels ("❤️ Chats", etc.) — text-sm
  static TextStyle get loginFloatingLabel => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textWhite,
      );

  // ─── Community Screen decorations ────────────────────────────────────────────
  static const BoxDecoration communityGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.communityBgStart, AppColors.communityBgEnd],
    ),
  );

  static const BoxDecoration communityFeaturedCardOverlay = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: [0.0, 0.5, 1.0],
      colors: [Color(0x00000000), Color(0x66000000), Color(0xE5000000)],
    ),
  );

  static const BoxDecoration communityBadgeDecoration = BoxDecoration(
    color: AppColors.communityBadgeBg,
    borderRadius: BorderRadius.all(Radius.circular(6)),
  );

  // ─── Community Screen text styles ─────────────────────────────────────────────
  // "News" app bar title — text-xl font-semibold tracking-wide
  static TextStyle get communityAppBarTitle => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textWhite,
        letterSpacing: 0.5,
      );

  // "Latest News" badge — text-[10px] font-bold italic uppercase tracking-wider
  static TextStyle get communityBadgeText => GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        fontStyle: FontStyle.italic,
        color: AppColors.textWhite,
        letterSpacing: 1.2,
      );

  // Featured headline — text-3xl font-black italic uppercase
  static TextStyle get communityFeaturedHeadline => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        color: AppColors.textWhite,
        height: 1.1,
        letterSpacing: -0.5,
        shadows: [
          const Shadow(
              color: Color(0xCC000000), blurRadius: 4, offset: Offset(0, 2))
        ],
      );

  // Source name — text-yellow-400 font-black text-lg italic
  static TextStyle get communitySourceBrand => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        color: Color(0xFFFACC15), // yellow-400
      );

  // Timestamp on featured card — text-white/60 text-sm
  static TextStyle get communityFeaturedTime => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.communityTimeAgo,
      );

  // Tab active — text-lg font-black italic tracking-wider
  static TextStyle get communityTabActive => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        color: AppColors.textWhite,
        letterSpacing: 0.8,
      );

  // Tab inactive
  static TextStyle get communityTabInactive => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        color: AppColors.communityTabInactiveText,
        letterSpacing: 0.8,
      );

  // News list item headline — text-lg font-black italic uppercase
  static TextStyle get communityItemHeadline => GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        color: AppColors.textWhite,
        height: 1.2,
        letterSpacing: -0.2,
      );

  // Source text on list item
  static TextStyle get communityItemSource => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.communitySourceText,
      );

  // Timestamp on list item
  static TextStyle get communityItemTime => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.communityTimestamp,
      );

  // ─── Map Screen text styles ───────────────────────────────────────────────────
  // "9:41" — font-semibold text-sm
  static TextStyle get mapStatusBarText => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      );

  // "Global Locations Map Dashboard" — text-[17px] font-bold text-gray-900
  static TextStyle get mapNavTitle => GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.mapTitleColor,
      );

  // ─── Profile Screen decorations ───────────────────────────────────────────────
  // Card with glow + subtle white/5 border (used by plan card & settings groups)
  static BoxDecoration profileCardDecoration({double radius = 32}) =>
      BoxDecoration(
        color: AppColors.profileCardBg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
            color: const Color(0x0DFFFFFF)), // white/5
        boxShadow: const [
          BoxShadow(
            color: AppColors.profileCardGlow,
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      );

  // Dark action button (Get paid / Upgrade)
  static const BoxDecoration profileButtonDecoration = BoxDecoration(
    color: AppColors.profileButtonBg,
    borderRadius: BorderRadius.all(Radius.circular(12)),
    border: Border.fromBorderSide(
      BorderSide(color: AppColors.profileBorderSubtle),
    ),
  );

  // ─── Profile Screen text styles ────────────────────────────────────────────
  // "Madison Lee" — text-3xl font-bold
  static TextStyle get profileName => GoogleFonts.inter(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
      );

  // "@mad_lee" — text-lg text-secondary
  static TextStyle get profileUsername => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: AppColors.profileSecondaryText,
      );

  // Button text — text-[15px] font-medium
  static TextStyle get profileButtonText => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
      );

  // "Upgrade to PRO" button text — indigo-100
  static TextStyle get profileProButtonText => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.profileProText,
      );

  // Plan card title — text-xl font-semibold
  static TextStyle get profilePlanTitle => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textWhite,
      );

  // Plan card subtitle — text-sm text-secondary
  static TextStyle get profilePlanSubtitle => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.profileSecondaryText,
      );

  // Settings row label — text-lg font-medium
  static TextStyle get profileSettingsLabel => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textWhite,
      );

  // Inbox badge number — text-xs font-bold
  static TextStyle get profileBadgeText => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.textWhite,
      );

  // ─── Material ThemeData ───────────────────────────────────────────────────────
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A73E8)),
        textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A73E8),
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
      );
}
