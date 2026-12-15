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

[Open the live Website](https://juniper-cinema-production.up.railway.app/) · [Example matinee PR](https://github.com/WillRaphaelson/railway-rails-juniper-cinema/pull/1)

## Deploy from the Railway template

[Deploy the Juniper Cinema template](https://railway.com/new/template/43LouY) and supply a fresh `SECRET_KEY_BASE` from `openssl rand -hex 64`. The generated template starts as a regular service.

To run that service as a Railway Website, install the Railway CLI and link your local checkout to the **new template project** with `railway link`. Run the following from the linked directory. The first command looks up the service in the linked environment. The mutation changes its kind and triggers a redeployment.

```sh
service_id="$(railway service list --json | jq -er '.[] | select(.name == "juniper-cinema") | .id')"
railway api 'mutation EnableWebsite($id:String!){serviceKindUpdate(input:{serviceId:$id,kind:WEBSITE})}' --raw-var id="$service_id"
```

After the deployment succeeds, open its HTTPS domain and visit `/showtimes?day=saturday`.
