# Juniper Cinema

A fictional cinema programme rendered by Rails 8. The film records live in `app/models/program.rb`. Rails renders film detail pages and handles the showtime filter on the server.

## Run locally

Use Ruby 3.4 and Bundler.

```sh
bundle install
bin/rails server
```

Open http://localhost:3000. Pick Saturday, submit the form, and refresh the resulting URL. The film stills were generated for this fictional programme.

## Deploy as a Railway Website

Fork the repo and connect it using Railway's **Website** option. In **Settings**, set **Website type** to **Server**. Railway builds the Dockerfile, runs Puma, and supplies an HTTPS URL. Static assets are eligible for Railway CDN caching. The Rails server uses metered compute.

Enable **PR Environments** in project settings to try the matinee filter in its own isolated deployment. Check `/showtimes?day=saturday&matinees=1` in the PR preview and verify that all displayed screenings start before 5 p.m.
