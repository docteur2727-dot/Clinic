# Clinic Dr Bendriss — Application Android (APK)

L'application est une page web (www/index.html) emballée dans une coque Android grâce à Capacitor.
Le dossier `www/` contient l'application et sa configuration Supabase.
Le fichier `capacitor.config.json` indique le nom de l'application et le dossier à empaqueter.
`androidScheme: https` est indispensable : le chiffrement du navigateur ne fonctionne que dans un contexte sécurisé.

## Ce qu'il vous faut (une seule fois)
1. Node.js version LTS : https://nodejs.org
2. Android Studio : https://developer.android.com/studio (inclut le SDK Android et Java)

## Étapes (dans le dossier android-capacitor, ouvert en terminal)
1. `npm init -y`
2. `npm install @capacitor/core @capacitor/cli @capacitor/android`
3. `npx cap add android`
4. `npx cap sync android`
5. `npx cap open android` (Android Studio s'ouvre)
6. Dans Android Studio : Build > Build Bundle(s) / APK(s) > Build APK(s). Le fichier .apk apparaît dans app/build/outputs/apk/debug/.

## Hors connexion
L'application charge la bibliothèque Supabase depuis Internet. Pour que l'ouverture fonctionne sans Internet, copiez la bibliothèque dans l'application :
1. `npm install @supabase/supabase-js`
2. Copiez `node_modules/@supabase/supabase-js/dist/umd/supabase.js` vers `www/vendor/supabase.js`
3. Dans `www/index.html`, remplacez `https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2` par `vendor/supabase.js`
4. Relancez `npx cap sync android`.

## Important
- Le fichier www/index.html est une copie de la version corrigée. Après toute modification de l'application, recopiez-la dans www/ et relancez `npx cap sync android`.
- Ce APK n'a pas été compilé ni testé dans l'environnement où il a été préparé. Testez-le d'abord sur un téléphone avec des patients fictifs.
- Les versions exactes des paquets Capacitor seront celles installées par npm. Notez-les après la première installation.
