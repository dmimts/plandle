# Plandle

Plandle ist eine deutschsprachige Web-App für Schulstundenpläne. Der öffentliche Quellcode wird als Archiv bereitgestellt. Die frühere Online-Instanz ist außer Betrieb.

## ✨ Features

### 📊 Stundenraster
- WebUntis-ähnliches Raster mit **6-Tage-Woche** (Mo–Sa)
- **Individuelle Stundenzeiten** – Beginn und Ende frei einstellbar
- **Unbegrenzte Wochennavigation** – beliebig vor und zurück blättern
- Jede Woche **individuell belegbar**

### 🕐 Live & Ansicht
- **Echtzeit-Zeitbalken** zeigt die aktuelle Uhrzeit (gecappt bei 18:00 Uhr)
- **Aktueller Tag** wird farblich hervorgehoben
- **Dark / Light Mode** – automatisch oder manuell umschaltbar
- Vollständig auf **Deutsch** – responsive für **Mobile & Desktop**

### 🔐 Admin & Teilen
- **Admin-Login** via Supabase Auth zum Bearbeiten des Stundenplans
- Stunden **hinzufügen, bearbeiten, löschen** oder als **entfällt** markieren
- **Teilen** per QR-Code oder Einladungscode (Read-Only für Gäste)

---

## 🗂️ Projektstruktur

```
plandle/
├── src/
│   ├── app/          # Next.js App Router – Pages & Layouts
│   ├── components/   # React-Komponenten (TimetableGrid, LessonCard, WeekNav …)
│   ├── lib/          # Supabase Client, Auth, Datenzugriff
│   └── types/        # TypeScript-Typdefinitionen
└── supabase/
    └── schema.sql    # Datenbankschema
```

---

## Lokale Einrichtung

Für eine eigene Instanz brauchst du Node.js ab 20.9 und ein eigenes Supabase-Projekt.

1. Führe `supabase/schema.sql` im SQL-Editor deines Projekts aus. `supabase/seed.sql` enthält optionale fiktive Beispieldaten.
2. Kopiere `.env.example` nach `.env.local` und setze die Projekt-URL und den öffentlichen Schlüssel deines Projekts ein.
3. Installiere die Abhängigkeiten mit `npm ci` und starte die App mit `npm run dev`. Sie ist unter [localhost:3000](http://localhost:3000) erreichbar.

Die [Supabase-Einrichtung](supabase/README.md) beschreibt auch, wie du ein Administratorkonto anlegst.
