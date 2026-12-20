# Figma export pipeline

The dashboard screens in `assets/screens/*.json` were made from text dumps of
the dashboard Figma file (read through the Figma editor, because the free
plan's API limit was reached). Run from `dashboard/`, in this order:

1. `dashgen.py` turns the dumps into one JSON file per frame (needs the dump
   files, which are not in the repo).
2. `split_orders.py` moves the Orders list out of the Dashboard file (its
   frame header was lost in the dump).
3. `fix_icons.py` maps icon instances, restores page titles and fixes blend
   layers.
4. `synth.py` rebuilds parts lost from the dump: Taxes, Delivery Areas and
   Order Action Templates lists, the store form and the Add new user form.
5. `routegen.py` writes `lib/app/routes/*.g.dart` and one feature folder per
   screen under `lib/app/features/`.
