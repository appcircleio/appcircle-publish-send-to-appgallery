#!/bin/bash
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8
locale

curl -o "./$AC_APP_FILE_NAME" -k "$AC_APP_FILE_URL"

bundle init
mv "$AC_GEM_FILE" "Gemfile"
# The Gemfile loads fastlane/Pluginfile, so it must be in place before Bundler runs
mkdir fastlane
mv "$AC_PLUGIN_FILE" "fastlane/Pluginfile"
bundle add multi_json

bundle install
touch fastlane/Fastfile
mv "$AC_FASTFILE_CONFIG" "fastlane/Fastfile"
mv "$AC_API_KEY" "$AC_API_KEY_FILE_NAME"
# fastlane's update check calls rubygems.org directly, ignoring the Bundler mirror
export FASTLANE_SKIP_UPDATE_CHECK=1
bundle exec fastlane $AC_FASTLANE_PARAMS --verbose
if [ $? -eq 0 ]
then
echo "AppGallery progress succeeded"
exit 0
else
echo "AppGallery progress failed :" >&2
exit 1
fi
