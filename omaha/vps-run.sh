#!/bin/bash
# Omaha scrape runs on the VPS because police.cityofomaha.org (Akamai) blocks GitHub Actions IPs.
# Needs: playwright (system python3), pymupdf (venv /opt/rtci-venv, system site packages), xvfb-run.
set -e
cd /opt/compstat-scraper
git pull --ff-only origin master
xvfb-run -a /opt/rtci-venv/bin/python omaha/scrape.py
python3 scripts/verify_freshness.py omaha/data/latest.json --pre-commit
git add omaha/data/
git diff --cached --quiet || git commit -m "Update Omaha data $(date -u +%Y-%m-%d) (VPS)"
git push origin master
