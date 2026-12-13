import Foundation

enum Translation {
    static let ru: [String: String] = [
        // Clean
        "Clean Your Mac": "Очистка Mac",
        "Dry Run Mode, Preview only, no deletions": "ПРОБНЫЙ РЕЖИМ, Только предпросмотр, без удаления",
        "System caches need sudo, run sudo -v && mo clean --dry-run for full preview": "Системные кеши требуют sudo, выполните sudo -v && mo clean --dry-run для полного предпросмотра",
        "Apple Silicon | Free space": "Apple Silicon | Свободно",
        "Whitelist:": "Белый список:",
        "core patterns active": "основных шаблонов активно",
        "User essentials": "Пользовательские основные",
        "User app cache": "Кеш приложений пользователя",
        "User app logs": "Логи приложений пользователя",
        "Trash": "Корзина",
        "skipped, grant Full Disk Access to your terminal": "пропущено, выдайте Full Disk Access терминалу",
        "App caches": "Кеши приложений",
        "Crash reporter data": "Данные отчётов о сбоях",
        "macOS Help system cache": "Кеш справочной системы macOS",
        "Maps geo tile cache": "Кеш тайлов карт",
        "Apple Media Services cache": "Кеш Apple Media Services",
        "Parsecd cache": "Кеш Parsecd",
        "Browsers": "Браузеры",
        "GoogleUpdater CRX cache": "Кеш CRX GoogleUpdater",
        "GoogleUpdater old files": "Старые файлы GoogleUpdater",
        "Yandex Dawn cache": "Кеш Yandex Dawn",
        "Yandex GPU cache": "Кеш GPU Yandex",
        "Cloud & Office": "Облако и офис",
        "Nothing to clean": "Нечего чистить",
        "Developer tools": "Инструменты разработчика",
        "Dry run interrupted": "Пробный запуск прерван",
        "Cancelled:": "Отменено:",
        "was interrupted (exit 134). Remaining cleanup was skipped.": "был прерван (exit 134). Оставшаяся очистка пропущена.",
        "Potential space:": "Потенциальное место:",
        "Detailed file list:": "Подробный список файлов:",
        "Skipped in this preview": "Пропущено в этом предпросмотре",
        "items": "элементов",
        "dry": "пробный",
        // Optimize
        "Optimize": "Оптимизация",
        "DRY RUN MODE, No files will be modified": "ПРОБНЫЙ РЕЖИМ, Файлы не будут изменены",
        "Performance diagnosis": "Диагностика производительности",
        "No sustained high-CPU bottleneck detected": "Устойчивых узких мест CPU не обнаружено",
        "Finder Cache Refresh": "Обновление кеша Finder",
        "QuickLook thumbnails refreshed": "Миниатюры QuickLook обновлены",
        "Icon services cache rebuilt": "Кеш иконок пересобран",
        "App State Cleanup": "Очистка состояния приложений",
        "App saved states optimized": "Сохранённые состояния приложений оптимизированы",
        "Broken Config Repair": "Исправление повреждённых конфигов",
        "All preference files valid": "Все файлы настроек корректны",
        "Network Cache Refresh": "Обновление сетевого кеша",
        "DNS cache refresh skipped, active VPN detected": "Обновление DNS пропущено, обнаружен активный VPN",
        "Database Optimization": "Оптимизация баз данных",
        "No databases found to optimize": "Базы данных для оптимизации не найдены",
        "Prevent Finder .DS_Store": "Предотвращение .DS_Store",
        ".DS_Store prevention enabled on network & USB volumes": "Предотвращение .DS_Store включено для сетевых и USB-томов",
        "Legacy Overrides": "Устаревшие переопределения",
        "No legacy App Nap or disk-image overrides found": "Устаревшие переопределения App Nap или образов дисков не найдены",
        "Network Stack Refresh": "Обновление сетевого стека",
        "Network stack refresh skipped, active VPN detected": "Обновление сетевого стека пропущено, обнаружен активный VPN",
        "Permission Repair": "Исправление прав",
        "User directory permissions already optimal": "Права каталога пользователя уже оптимальны",
        "Spotlight Optimization": "Оптимизация Spotlight",
        "Spotlight index already optimal": "Индекс Spotlight уже оптимален",
        "Spotlight Orphan Rules": "Осиротевшие правила Spotlight",
        "Spotlight search rules already clean": "Правила поиска Spotlight уже чисты",
        "Periodic Maintenance": "Периодическое обслуживание",
        "Periodic maintenance skipped (not available on this macOS version)": "Периодическое обслуживание пропущено (недоступно в этой версии macOS)",
        "Shared File Lists": "Общие списки файлов",
        "Shared file lists not readable (check directory permissions and Full Disk Access)": "Общие списки файлов недоступны для чтения (проверьте права каталога и Full Disk Access)",
        "Disk Health": "Здоровье диска",
        "Disk verify skipped": "Проверка диска пропущена",
        "Login Items": "Элементы входа",
    ]

    static func translate(_ text: String) -> String {
        guard L10n.currentLanguage == "ru" else { return text }
        var result = text
        // Sort by length descending to replace longer phrases first
        let sorted = ru.sorted { $0.key.count > $1.key.count }
        for (en, ruStr) in sorted {
            result = result.replacingOccurrences(of: en, with: ruStr)
        }
        return result
    }
}