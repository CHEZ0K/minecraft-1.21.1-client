# CHEZ0K — Minecraft 1.21.1 Client (NeoForge 21.1.230)

Полная готовая сборка клиента **Minecraft 1.21.1 / NeoForge 21.1.230** (**649 модов**) со **всеми моими настройками**, раскладкой клавиш, графикой, активными ресурспаками, шейдерами, оружейными паками (`tacz`) и списком серверов.

---

## Быстрая установка (рекомендуется — Prism Launcher)

1. Скачай **[Prism Launcher](https://prismlauncher.org/)** (Windows / Linux / macOS) и добавь свой аккаунт (Microsoft или оффлайн).
2. Перейди в **[Releases](../../releases/latest)** и скачай **один файл**:
   - `CHEZ0K-1.21.1-PrismInstance.zip`
3. В Prism Launcher нажми **«Добавить сборку»** (`Add Instance`) → **«Импорт»** (`Import`) → выбери скачанный `CHEZ0K-1.21.1-PrismInstance.zip` → **ОК**.
4. Запусти сборку (Prism Launcher сам скачает **Minecraft 1.21.1**, **NeoForge 21.1.230** и нужную **Java 21**).

> **Примечание:** первый запуск может занять ~2–4 минуты, так как в сборке 649 модов и ресурспаки.

---

## Установка в 1 клик (скрипты)

- **Windows:** скачай и запусти [`install.bat`](./install.bat) — скрипт сам скачает последний архив из Releases и распакует в `%APPDATA%\PrismLauncher\instances\CHEZ0K-1.21.1` (или рядом в папку `CHEZ0K-1.21.1`).
- **Linux:**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/CHEZ0K/minecraft-1.21.1-client/main/install.sh | bash
  ```

---

## Ручная установка (другой лаунчер: Modrinth / Legacy / TLauncher / etc.)

1. Создай профиль **Minecraft 1.21.1** с загрузчиком **NeoForge 21.1.230** и **Java 21**.
2. Выдели **6–8 ГБ ОЗУ** (в `instance.cfg` стоит `4096–8144 МБ`).
3. Скачай `CHEZ0K-1.21.1-PrismInstance.zip` из **[Releases](../../releases/latest)** и скопируй содержимое папки `minecraft/` в папку твоего инстанса с заменой.

---

## Что сохранено в сборке

- `mods/` — все **649 `.jar`** модов (точный список и SHA-256 лежат в [`mods-list.txt`](./mods-list.txt) и [`mods-sha256.txt`](./mods-sha256.txt))
- `config/` — полные настройки всех модов
- `options.txt` — все бинды, графика, звук, язык и порядок ресурспаков
- `servers.dat` — сохранённые адреса серверов (включая `starboard-policies.tun.ply.gg` и `192.168.1.104`)
- `resourcepacks/`, `shaderpacks/`, `tacz/`, `datapacks/`, `kubejs/`, `global_packs/`, `emi.json`
- `mmc-pack.json` и портативный `instance.cfg` (с флагами G1GC и ОЗУ)

## Что НЕ включено (чистота и безопасность)

- Локальные сохранения (`saves/`), скриншоты, реплеи, логи, краш-репорты
- Временные кэши (`mcef-libraries`, `mcef-cache`, `.connector`, `Distant_Horizons_server_data`, `spark` профили)
- Токены, аккаунты и приватные пути (каждый игрок заходит под своим аккаунтом)

## Системные требования

- **Java:** 21 (64-bit)
- **ОЗУ:** минимум 8 ГБ на ПК (выделено 4–8 ГБ под игру)
- **Проверка целостности архива:** `SHA256SUMS.txt` в последнем релизе
