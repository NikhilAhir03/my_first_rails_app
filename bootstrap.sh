#!/usr/bin/env bash
# One-time cleanup: adds the standard Rails .gitignore, stops tracking local
# files (logs, temp files, SQLite databases, the master key) and creates new
# credentials. It removes itself when it is done.
set -euo pipefail

gem install rails --no-document
(cd /tmp && rails new gen/my_first_rails_app --skip-bundle --skip-docker --skip-kamal --skip-thruster --skip-ci)
cp /tmp/gen/my_first_rails_app/.gitignore /tmp/gen/my_first_rails_app/.gitattributes ./
bundle install

git rm -r --cached --quiet log tmp storage/development.sqlite3 storage/test.sqlite3 config/master.key
rm -f config/master.key config/credentials.yml.enc
EDITOR=true bin/rails credentials:edit
bin/rails db:test:prepare
bin/rails test

rm -f bootstrap.sh
git config user.name "NikhilAhir03"
git config user.email "nikhilgoziya25@gmail.com"
git add -A
git commit -m "Add .gitignore, stop tracking local files and rotate credentials"
git push
