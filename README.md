# 🌮 TacoScout

**Because "where should we get tacos?" has haunted humanity for too long.**

TacoScout is a free iOS app that uses your location to hunt down the nearest tacos — restaurants, food trucks, holes-in-the-wall, and glorious little taquerias. Live map. Real ratings. Zero tolerance for mediocre salsa.

<a href="https://apps.apple.com/us/app/tacoscout/id6758869978"><img src="https://img.shields.io/badge/Download_on_the-App_Store-0D96F6?style=for-the-badge&logo=apple&logoColor=white" alt="Download on the App Store"></a>

Free on iPhone and iPad (iOS 17+).

<p>
  <img src="docs/readme/01-Map.jpg" width="260" alt="Live map of taco spots near you, with a list sorted by distance">
  <img src="docs/readme/02-TacoList.jpg" width="260" alt="Taco spot list with ratings, price level and open-now badges">
  <img src="docs/readme/04-LuckyPick.jpg" width="260" alt="Lucky Pick choosing a taco spot for you">
</p>

---

## 🔥 Features

**📍 Find tacos, fast**
Open the app. See every taco spot nearby on a live map. Tap a pin for photos, ratings, hours, address, and price level. No 14-step checkout flow. No "sign in to continue." Just tacos.

**🎚️ Filter like a taco snob**
Sort by distance, rating, or price. Show only open-now spots. Set a max search radius so you don't accidentally get suggestions 40 miles away. Your preferences stick around — because re-tapping filters is for amateurs.

**🎲 Feeling indecisive?**
Hit **Lucky Pick** and let TacoScout choose for you. It's like Russian roulette, but with carne asada. (Statistically safer.)

**🚗 Get there your way**
Fire up turn-by-turn directions in Apple Maps, or summon tacos to your door via DoorDash, Uber Eats, or Grubhub — all from inside the app. Couch-mode fully supported.

**❤️ Save your favorites**
Found a legend? Heart it. Your favorites list remembers so your tastebuds don't have to.

**🏠 Home screen widget**
Glance at nearby taco spots without even opening the app. Because sometimes the craving hits mid-scroll.

---

## 🔒 Privacy

TacoScout uses your location only while the app is open, and only to find tacos. We don't store it. We don't share it. We don't sell it. We're here for the tacos, not your data. See the full [Privacy Policy](PRIVACY_POLICY.md).

---

## 📱 Requirements

- iOS 17.0+
- iPhone or iPad
- A healthy appetite

---

## 🛠️ Build it yourself

1. Clone the repo and copy the secrets template:
   ```sh
   cp Config/Secrets.xcconfig.example Config/Secrets.xcconfig
   ```
2. Put a [Google Places API (New)](https://developers.google.com/maps/documentation/places/web-service/op-overview) key in `Config/Secrets.xcconfig`. Search returns nothing without one. `Secrets.xcconfig` is gitignored.
3. `open TacoScout.xcodeproj` and run the **TacoScout** scheme.

---

## 👋 Author

Built by [@prasta1](https://github.com/prasta1) — powered by hunger.

---

## 📄 License

MIT. See [LICENSE](LICENSE).
