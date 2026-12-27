# CHEZ0K — Minecraft 1.21.1 Client (NeoForge 21.1.230)

Полная готовая сборка клиента **Minecraft 1.21.1 / NeoForge 21.1.230** (**649 модов**) со **всеми настройками**, раскладкой клавиш, графикой, активными ресурспаками, шейдерами, оружейными паками (`tacz`) и списком серверов.

---

## Адреса сервера

| Способ подключения | Адрес |
|---|---|
| **Внешний (Playit.gg)** | `starboard-policies.tun.ply.gg` |
| **Локальная сеть (LAN)** | `192.168.1.104` |
| **ZeroTier** | `172.28.86.163:25565` |
| **Voice Chat (UDP)** | `jensen-everywhere.tun.ply.gg:3203` *(подключается автоматически)* |

> На сервере включён **`online-mode=false`** — пиратские/оффлайн-аккаунты работают без ограничений.  
> Старый адрес `except-maui.gl.joinmc.link` в `servers.dat` **неактивен** — подключайтесь к **`starboard-policies.tun.ply.gg`**.

---

## Установка для пиратки (оффлайн-аккаунт)

Официальный Prism Launcher не даёт создать оффлайн-аккаунт без хотя бы одного входа через Microsoft.

### Вариант 1 — Самый удобный (PollyMC / ElyPrismLauncher / Prism Launcher-Cracked)
Полный аналог Prism Launcher с поддержкой оффлайн-аккаунтов (и Ely.by) и импорта `.zip`:
1. Скачай сборку лаунчера с поддержкой оффлайн-режима и создай оффлайн-профиль.
2. Перейди в **[Releases](../../releases/latest)** и скачай **`CHEZ0K-1.21.1-PrismInstance.zip`**.
3. Нажми **Add Instance (Добавить сборку) → Import (Импорт)** → выбери архив → **ОК**.
4. Запусти (Minecraft `1.21.1`, NeoForge `21.1.230` и Java `21` подтянутся сами).

### Вариант 2 — Legacy Launcher / TLauncher / SKLauncher
1. Создай версию **Minecraft `1.21.1`** + **NeoForge `21.1.230`** (Java `21`, **4–8 ГБ ОЗУ**).
2. Скачай **`CHEZ0K-1.21.1-PrismInstance.zip`** из **[Releases](../../releases/latest)**.
3. Скопируй всё содержимое папки **`minecraft/`** из архива в папку игры с заменой.

### Вариант 3 — Для лицензии (официальный Prism Launcher) или скрипты
- **Windows:** запусти [`install.bat`](./install.bat)
- **Linux:**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/CHEZ0K/minecraft-1.21.1-client/main/install.sh | bash
  ```

> **Примечание:** первый запуск может занять ~2–4 минуты из-за 649 модов и ресурспаков.

---

## Что сохранено в сборке

- `mods/` — все **649 `.jar`** модов (список и SHA-256 в [`mods-list.txt`](./mods-list.txt) и [`mods-sha256.txt`](./mods-sha256.txt))
- `config/` — полные настройки всех модов
- `options.txt` — все бинды, графика, звук, язык и порядок ресурспаков
- `servers.dat` — сохранённые адреса серверов
- `resourcepacks/`, `shaderpacks/`, `tacz/`, `datapacks/`, `kubejs/`, `global_packs/`, `emi.json`
- `mmc-pack.json` и портативный `instance.cfg` (G1GC, 4–8 ГБ ОЗУ)

## Что НЕ включено

- Сохранения (`saves/`), скриншоты, реплеи, логи, краш-репорты
- Временные кэши (`mcef-libraries`, `mcef-cache`, `.connector`, `Distant_Horizons_server_data`, `spark`-профили)
- Токены, аккаунты и приватные пути

## Требования

- **Java:** 21 (64-bit)
- **ОЗУ:** минимум 8 ГБ на ПК (выделено 4–8 ГБ под игру)
- **Проверка архива:** `SHA256SUMS.txt` в последнем релизе
