# Catatan Tangkapan

A phone app in Bahasa Indonesia for fishermen and suppliers in Morotai. They log each day's catch, track profit, and keep a record of which boat the fish came from.

Status: first version, tested with made-up data only. Not deployed, and accounts are switched off.

## Principles

- **Mobile first:** designed for a small phone screen, with large buttons and little typing.
- **Fast:** one HTML file with no libraries, web fonts or build step.
- **Work never stops:** records save on the phone first. With accounts on, they are sent when there is signal.
- **Traceability:** every catch keeps a copy of the boat's details at that time, so later edits to the boat don't change old records.

## What each user sees

| | Supplier | Nelayan |
|---|---|---|
| Tangkapan | Catch per boat and price paid | Own catch, selling price and buyer |
| Second tab | Nota: amount received | Biaya: fuel, ice and other costs |
| Laba | Nota minus payments to boats | Money received minus costs |

Each catch can be exported to Excel with date, boat, captain, TDKP/E-BKP, MLU, gear, landing site, certificate, WPP, fish type and kg.

## Files

- `index.html`: the whole app. Open it in a browser to try it. Add `#test` to the address to run the self-check.
- `setup.sql`: database setup for accounts, with the steps for Supabase and for resetting a password.

## Switching accounts on

1. Create a new Supabase project. Don't use one that holds company data, because sign-up is open to anyone.
2. Follow the steps at the top of `setup.sql`.
3. Fill in `SUPA` in `index.html` with the Project URL and publishable key. Never put a secret or service_role key there.

## Known limits

- The app needs signal to open. Once open, it works without signal.
- Phone numbers are not verified, because no SMS is sent.
- There is no QR or lot code yet.
- A phone holds roughly 10,000 records.

Keep real supplier, fisherman and price data out of this repo.
