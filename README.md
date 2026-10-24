<h1 align="center">EcoBogotá App</h1>

<p align="center">
  <img src="assets/readme-hero.jpg" alt="Banner carbón de un teléfono con un mapa" width="100%">
</p>

<p align="center">La app Flutter existe y tiene pruebas. El piloto la dejó fuera.</p>

Cliente móvil del mapa, con CI. El workspace del piloto no la incluye. Pulirla no vuelve presentable a EcoBogotá.

<p align="center">
  <a href="https://github.com/FraVelz/eco-bogota-app/actions/workflows/ci.yml"><img src="https://github.com/FraVelz/eco-bogota-app/actions/workflows/ci.yml/badge.svg" alt="Estado de CI"></a>
</p>

<p align="center">
  <a href="https://skillicons.dev">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://skillicons.dev/icons?i=flutter,githubactions&theme=dark&perline=6">
      <source media="(prefers-color-scheme: light)" srcset="https://skillicons.dev/icons?i=flutter,githubactions&theme=light&perline=6">
      <img alt="Flutter, GitHub Actions" src="https://skillicons.dev/icons?i=flutter,githubactions&perline=6">
    </picture>
  </a>
</p>

## ✨ Características

- App Flutter con `flutter test`.
- CI en `ci.yml`.
- Fuera del piloto. No es la pieza que se enseña.

> [!NOTE]
> El piloto cerrado es web + API. Esta app quedó al margen de ese corte.

## 🛠️ Tecnologías

- **Flutter** — Android, iOS y escritorio del repo.
- **GitHub Actions** — `ci.yml`.

## 🚀 Inicio rápido

```bash
flutter pub get
flutter test
```

> [!IMPORTANT]
> Hace falta el SDK de Flutter. `flutter pub get` baja lo que marca `pubspec.yaml`.

## 📖 Uso

`flutter test` corre la suite. `./run.sh` es el arranque que ya trae el repo.

> [!TIP]
> Si quieres ver EcoBogotá, abre eco-bogota-web junto a la API. Esta app no completa esa demo.

## 🤝 Contribuir

> [!CAUTION]
> Pulir la app no mete el piloto en el portafolio. El corte que se enseña no la incluye.

Repositorio de [FraVelz](https://github.com/FraVelz).

> [!WARNING]
> No subas `.env`. El ejemplo es `.env.example`.

## 📄 Licencia

Este repositorio no incluye un archivo de licencia.
