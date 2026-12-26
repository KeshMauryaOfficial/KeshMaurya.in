# Release checklist

Run `python -m unittest discover -s tests` and `node --check app.js` and `node --check hub.js`. Preview with `python -m http.server 8000`. Test navigation, search, category filters and calculators at 320, 768 and 1440 px; check keyboard focus and screen reader labels. Verify zero/invalid inputs and empty search. Review all article copy.

After approval merge the draft PR, configure Settings > Pages to deploy main/root, verify the Pages URL, then configure the custom domain and HTTPS. Add canonical URLs and sitemap using the confirmed production origin; submit to Search Console. Verify 404 behavior. No backend, analytics, contact form or personal data collection is enabled. Publish articles by adding a static HTML page and a corresponding card in hub.html. Confirm business contact and consent requirements before integrating tracking or lead capture.
