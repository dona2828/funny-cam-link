# TikTok Video — faqe surprizë

Faqe e pavarur me pamje të ngjashme me një kartë video. Nuk është produkt apo faqe zyrtare e TikTok.

## Lidhjet

- Faqja kryesore: https://dona2828.github.io/funny-cam-link/
- Galeria private: https://dona2828.github.io/funny-cam-link/gallery.html

## Si funksionon

1. Vizitori informohet qartë se faqja do të bëjë një fotografi me kamerën e përparme dhe do ta ngarkojë në galerinë private të administratorit.
2. Vizitori zgjedh **Pranoj dhe vazhdo**.
3. Shfletuesi kërkon lejen e kamerës. Nëse leja jepet, faqja bën automatikisht një fotografi të vetme; nuk shfaqet pamje live dhe nuk regjistrohet audio.
4. Fotografia ngarkohet në bucket-in privat `private-selfies` në Supabase.
5. Administratori mund ta shohë fotografinë në galerinë private pasi të hyjë me llogarinë e vet.

Vizitori mund ta refuzojë lejen e kamerës. Nuk bëhet fotografim pa pëlqimin e shprehur dhe lejen e shfletuesit.

## Konfigurimi i Supabase

1. Hap projektin Supabase të lidhur me këtë faqe.
2. Te **Authentication → Users**, sigurohu që përdoruesi i administratorit ka UUID-në e konfiguruar te `config.js`.
3. Në **SQL Editor**, ekzekuto përmbajtjen e skedarit `supabase-setup.sql`.
4. Kontrollo te **Storage** që bucket-i `private-selfies` të jetë privat.
5. `config.js` duhet të përmbajë vetëm Project URL, Publishable key dhe UUID-në e administratorit. Mos vendos kurrë secret/service_role key në kodin e shfletuesit.

Skedari SQL krijon bucket-in privat dhe politikat për ngarkimin e vizitorëve në folderin e administratorit, si dhe leximin/fshirjen vetëm nga administratori i autentikuar.

## Publikimi në GitHub Pages

Në GitHub hap **Settings → Pages** dhe zgjidh publikimin nga branch-i `main`, folder-i `/ (root)`. Kamera kërkon HTTPS, i cili ofrohet nga GitHub Pages.

## Siguria dhe privatësia

- Kamera aktivizohet vetëm pas pëlqimit të shprehur dhe lejes së shfletuesit.
- Bëhet vetëm një fotografi; nuk regjistrohet audio ose video.
- Fotografia ngarkohet në bucket privat dhe galeria përdor URL të përkohshme të nënshkruara.
- Publishable key është menduar për përdorim në shfletues; politikat RLS të Storage kufizojnë veprimet.
- Mos publiko kurrë një Supabase secret/service_role key.
