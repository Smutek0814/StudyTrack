package com.repea.studytrack.ui.theme

import android.app.Activity
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.ui.graphics.luminance
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalView
import androidx.core.view.WindowCompat
import com.repea.studytrack.repository.AppThemeStyle

val LocalAppThemeStyle = staticCompositionLocalOf { AppThemeStyle.PURE_WHITE }

private val LightColorScheme = lightColorScheme(
    primary = Purple40,
    secondary = PurpleGrey40,
    tertiary = Pink40,
    background = Color.White,
    surface = SurfaceLight,
    surfaceVariant = SurfaceMutedLight,
    onBackground = Color(0xFF111827),
    onSurface = Color(0xFF202634),
    onSurfaceVariant = Color(0xFF7B8497),
    outline = Color(0xFFD7DEEB),
    error = ErrorLight
)

@Composable
fun StudyTrackTheme(
    themeStyle: AppThemeStyle = AppThemeStyle.PURE_WHITE,
    displayMode: String = "system",
    accentHex: String = "#4A66E8",
    content: @Composable () -> Unit
) {
    val dark = displayMode == "dark" || (displayMode == "system" && isSystemInDarkTheme())
    val accent = runCatching { Color(android.graphics.Color.parseColor(accentHex)) }.getOrDefault(Purple40)
    val scheme = if (dark) darkColorScheme(primary = accent, onPrimary = if (accent.luminance() > 0.179f) Color.Black else Color.White,
        background = Color(0xFF141821), surface = Color(0xFF202632), surfaceVariant = Color(0xFF2B3444),
        onSurface = Color(0xFFF4F6FB), onSurfaceVariant = Color(0xFFBCC7D9), outline = Color(0xFF63718A))
    else LightColorScheme.copy(primary = accent, onPrimary = if (accent.luminance() > 0.179f) Color.Black else Color.White,
        background = Color(0xFFF1F4FA), surface = Color.White, surfaceVariant = Color(0xFFE3E9F5), onSurface = Color(0xFF182338), onSurfaceVariant = Color(0xFF46546B))
    val view = LocalView.current
    if (!view.isInEditMode) {
        SideEffect {
            val window = (view.context as Activity).window
            WindowCompat.setDecorFitsSystemWindows(window, false)
            val controller = WindowCompat.getInsetsController(window, view)
            controller.isAppearanceLightStatusBars = !dark
            controller.isAppearanceLightNavigationBars = !dark
        }
    }

    CompositionLocalProvider(LocalAppThemeStyle provides themeStyle) {
        MaterialTheme(
            colorScheme = scheme,
            typography = Typography,
            content = content
        )
    }
}
