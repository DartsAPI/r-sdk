# Darts API: R client

The official R client for the [Darts API](https://dartsapi.com): darts results back to 1994, with three-dart averages, 180s, checkouts, player statistics, head to head, ratings, the Order of Merit, fixtures and live scores.

[Website](https://dartsapi.com) · [Documentation](https://dartsapi.com/documentation) · [Get a free key](https://dartsapi.com/free-api-key) · [Plans](https://dartsapi.com/pricing) · [Support](https://dartsapi.com/support)

```r
library(dartsapi)

darts_key("your key")
results <- darts_matches_yesterday(max = Inf)
if (nrow(results)) results[, c("event.name", "winner.name", "winner.score", "loser.score", "loser.name")]
```

That runs on the free key.

## Contents

- [What the data covers](#what-the-data-covers)
- [Install](#install)
- [Quick start](#quick-start)
- [What the free key opens](#what-the-free-key-opens)
- [Recipes](#recipes): [find a player](#find-a-player) · [head to head](#head-to-head) · [averages, 180s and checkouts](#averages-180s-and-checkouts) · [the Order of Merit](#the-order-of-merit) · [fixtures and live scores](#fixtures-and-live-scores) · [chart and count](#chart-and-count) · [keep a copy in sync](#keep-a-copy-in-sync)
- [Every endpoint](#every-endpoint)
- [Paging](#paging)
- [Errors](#errors)
- [Limits and retries](#limits-and-retries)
- [Settings](#settings)
- [Questions](#questions)

## What the data covers

| | |
|---|---|
| **Results** | Matches from 1994 to yesterday: the tour, the World Championship and other majors, the women's, youth, development and regional events |
| **Statistics** | Three-dart average, first nine, 180s, 140s, checkout percentage, highest checkout, legs won with and against the throw |
| **Players** | Profiles, records, form, splits by year, event level, match length and round, and head to head |
| **Rankings** | The Order of Merit day by day, each season's starting list, and the other ranking tables |
| **Ratings** | A rating for every established player, its history, and the table as it stood on any date |
| **Tournaments** | Every edition of the main tournaments since 1994, with dates, venue, field and prize money |
| **History** | World championships back to 1978 and older televised majors, round by round |
| **Now** | Fixtures with start times, and live scores with averages |

The [coverage page](https://dartsapi.com/documentation/endpoints/coverage) says what is held, season by season.

## Install

```r
install.packages("remotes")
remotes::install_github("DartsAPI/r-sdk")
```

R 4.0 or newer. It uses [curl](https://cran.r-project.org/package=curl) and [jsonlite](https://cran.r-project.org/package=jsonlite), and nothing else.

## Quick start

1. Get a [free key](https://dartsapi.com/free-api-key). No card is needed.
2. Give it once in each session with `darts_key("your key")`, or keep it as `DARTS_API_KEY` in your `.Renviron` file.
3. Ask for something:

```r
library(dartsapi)

oom <- darts_rankings_order_of_merit()
head(oom$table[, c("position", "name", "prize_money_gbp")], 16)
```

Lists come back as data frames. What the API nests is laid flat, so the winner's name is the column `winner.name`. A single record comes back as a named list:

```r
player <- darts_players_get("pl_VEB8HM")
player$name                         # "Luke Littler"
player$record$win_pct
meta(player)                        # paging, and what your plan reaches
darts_limits()$allowance_remaining  # calls left
```

Every function has its own help page, such as `?darts_players_matches`. What a call must have goes first, and everything else is an argument with the API's own name. Dates can be text or a `Date`.

There are more ready-to-run scripts in [`examples/`](examples).

## What the free key opens

15 of the 53 endpoints here, marked **Free** in [the table below](#every-endpoint), at 60 calls a minute and 50 a day. Match results on it are yesterday's (UTC). Rankings, tournaments, history lists and player search are open too.

A call your plan does not reach is an error of the class `darts_upgrade_required`, says which plan opens it, and is not counted.

## Recipes

### Find a player

```r
found <- darts_players_search("van gerwen")
found[, c("player_id", "name", "country_code")]
```

Accents and spellings such as "van" are handled for you. Every list and match gives the same `player_id`, so you only look it up once.

### Head to head

```r
rivalry <- darts_players_head_to_head("pl_VEB8HM", "pl_PMAW5J", max = Inf)
rivalry$players[, c("name", "wins", "legs", "average")]
rivalry$matches[, c("played_on", "event.name", "winner.name", "winner.score", "loser.score")]
```

### Averages, 180s and checkouts

```r
figures <- darts_players_scoring("pl_VEB8HM", from = "2026-01-01")$statistics
figures$scoring$three_dart_avg$value
figures$big_scores$count_180$per_match
figures$finishing$checkout_pct$value

# One match
darts_matches_statistics("mt_1MR7V3D39Q5CF7P0T4RV")$players[, c("name", "statistics.scoring.three_dart_avg")]

# The season's best averages, and the best single matches held
darts_players_leaders("three_dart_avg", season = 2026, limit = 10)[, c("position", "name", "three_dart_avg")]
darts_players_performances("count_180", limit = 10)[, c("value", "played_on")]

honours <- darts_players_titles("pl_PMAW5J")
c(titles = honours$titles, finals_lost = honours$runner_up)
```

### The Order of Merit

```r
oom <- darts_rankings_order_of_merit()          # the newest; add a day for an earlier one that is held
top <- oom$table[1:16, ]
barplot(top$prize_money_gbp / 1000, names.arg = top$position, ylab = "Prize money, thousands of pounds")

challenge <- darts_rankings_list("challenge_tour", season = 2026)  # one of the other tables
names(challenge)
```

### Fixtures and live scores

```r
following <- darts_matches_fixtures(limit = 10)
nrow(following)

now <- darts_matches_live()
meta(now)$freshness                 # when the scores were last read
```

When nothing matches, you get an empty data frame. Check `nrow()` before you pick columns.

### Chart and count

```r
# A player's rating, match by match
history <- darts_players_ratings("pl_VEB8HM", from = "2024-01-01")$history
plot(as.Date(history$played_on), history$after, type = "l", xlab = "", ylab = "Rating")

# Every match of a year, with both averages: how often did the higher one win?
games <- darts_players_matches("pl_VEB8HM", from = "2026-01-01", include = "statistics", limit = 50, max = Inf)
gap <- games$winner.statistics.three_dart_avg - games$loser.statistics.three_dart_avg
mean(gap > 0, na.rm = TRUE)
```

### Keep a copy in sync

`darts_matches_changes()` gives everything added or corrected since you last asked:

```r
new <- darts_matches_changes(max = Inf)
new[, c("at", "kind", "change", "id")]
since <- meta(new)$next_cursor      # give it as since next time
```

## Every endpoint

Each endpoint links to its own page in the documentation, with every parameter and a real answer. **Paid** is any plan, **Live** any plan with live scores, **Analyst** the Analyst plan, which adds the probability model.

### Competitions and calendar

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_competitions_list()` | [`GET /v1/competitions`](https://dartsapi.com/documentation/endpoints/competitions) | Every competition with its tier | Free |
| `darts_competitions_get()` | [`GET /v1/competitions/{competition_id}`](https://dartsapi.com/documentation/endpoints/competition) | One competition and its editions | Paid |
| `darts_competitions_organisers()` | [`GET /v1/organisers`](https://dartsapi.com/documentation/endpoints/organisers) | Tour bodies and what each runs | Paid |
| `darts_competitions_calendar()` | [`GET /v1/calendar`](https://dartsapi.com/documentation/endpoints/calendar) | Editions across a date range | Free |
| `darts_competitions_majors()` | [`GET /v1/major-editions`](https://dartsapi.com/documentation/endpoints/major-editions) | Every edition of the main tournaments since 1994, with venue and prize pool | Free |
| `darts_competitions_majors_in()` | [`GET /v1/major-editions/{year}`](https://dartsapi.com/documentation/endpoints/major-edition-year) | A year's main tournaments, with the prize for each stage | Paid |
| `darts_competitions_coverage()` | [`GET /v1/coverage`](https://dartsapi.com/documentation/endpoints/coverage) | What is held, measured season by season | Free |

### Matches, results and live scores

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_matches_yesterday()` | [`GET /v1/results/yesterday`](https://dartsapi.com/documentation/endpoints/results-yesterday) | Every match finished yesterday in UTC | Free |
| `darts_matches_results()` | [`GET /v1/results`](https://dartsapi.com/documentation/endpoints/results) | Finished matches by date | Free |
| `darts_matches_fixtures()` | [`GET /v1/fixtures`](https://dartsapi.com/documentation/endpoints/fixtures) | The matches to come | Paid |
| `darts_matches_live()` | [`GET /v1/live`](https://dartsapi.com/documentation/endpoints/live) | Matches in play, with scores, averages and how fresh they are | Live |
| `darts_matches_upsets()` | [`GET /v1/upsets`](https://dartsapi.com/documentation/endpoints/upsets) | The biggest upsets of a day, or of a range of up to 31 days, and why each was one | Analyst |
| `darts_matches_get()` | [`GET /v1/matches/{match_id}`](https://dartsapi.com/documentation/endpoints/match) | One match in full | Paid |
| `darts_matches_preview()` | [`GET /v1/matches/{match_id}/preview`](https://dartsapi.com/documentation/endpoints/match-preview) | Form, averages and head to head as they stood before the match | Paid |
| `darts_matches_statistics()` | [`GET /v1/matches/{match_id}/statistics`](https://dartsapi.com/documentation/endpoints/match-statistics) | Each player's averages, 180s, checkouts and legs | Paid |
| `darts_matches_prices()` | [`GET /v1/matches/{match_id}/prices`](https://dartsapi.com/documentation/endpoints/match-prices) | Every price reading held for a match, from 2016 | Paid |
| `darts_matches_changes()` | [`GET /v1/changes`](https://dartsapi.com/documentation/endpoints/changes) | Everything added or changed since a cursor, oldest first; the last day without one | Paid |

### Players

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_players_search()` | [`GET /v1/players`](https://dartsapi.com/documentation/endpoints/players) | Search and list | Free |
| `darts_players_get()` | [`GET /v1/players/{player_id}`](https://dartsapi.com/documentation/endpoints/player) | A player's profile and record | Free |
| `darts_players_matches()` | [`GET /v1/players/{player_id}/matches`](https://dartsapi.com/documentation/endpoints/player-matches) | Every finished match, newest first | Paid |
| `darts_players_form()` | [`GET /v1/players/{player_id}/form`](https://dartsapi.com/documentation/endpoints/player-form) | Recent form over 5 to 100 matches (20 when left out) | Paid |
| `darts_players_splits()` | [`GET /v1/players/{player_id}/splits`](https://dartsapi.com/documentation/endpoints/player-splits) | The record split by `year`, `tier`, `race_to` or `round` | Paid |
| `darts_players_scoring()` | [`GET /v1/players/{player_id}/scoring`](https://dartsapi.com/documentation/endpoints/player-scoring) | Averages, 180s, checkouts and legs on and against the throw | Paid |
| `darts_players_ratings()` | [`GET /v1/players/{player_id}/ratings`](https://dartsapi.com/documentation/endpoints/player-ratings) | A player's rating, match by match | Paid |
| `darts_players_head_to_head()` | [`GET /v1/head-to-head`](https://dartsapi.com/documentation/endpoints/head-to-head) | Two players' record and meetings | Free |
| `darts_players_titles()` | [`GET /v1/players/{player_id}/titles`](https://dartsapi.com/documentation/endpoints/player-titles) | Every tournament a player has won and every final lost, with totals by kind of event and by year | Paid |
| `darts_players_leaders()` | [`GET /v1/leaders`](https://dartsapi.com/documentation/endpoints/leaders) | A leaderboard | Paid |
| `darts_players_performances()` | [`GET /v1/performances`](https://dartsapi.com/documentation/endpoints/performances) | The best single match performances: averages, 180s, checkouts and more | Paid |

### Rankings

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_rankings_order_of_merit()` | [`GET /v1/order-of-merit`](https://dartsapi.com/documentation/endpoints/oom-table) | The table on a day, or the newest held | Free |
| `darts_rankings_seasons()` | [`GET /v1/order-of-merit/seasons`](https://dartsapi.com/documentation/endpoints/oom-seasons) | The seasons whose starting list is held, from 2017 | Free |
| `darts_rankings_season()` | [`GET /v1/order-of-merit/seasons/{season}`](https://dartsapi.com/documentation/endpoints/oom-season) | Every Tour Card holder at the start of a season | Paid |
| `darts_rankings_lists()` | [`GET /v1/order-of-merit/lists`](https://dartsapi.com/documentation/endpoints/oom-lists) | Every other ranking table held, with its seasons | Free |
| `darts_rankings_list()` | [`GET /v1/order-of-merit/lists/{list}`](https://dartsapi.com/documentation/endpoints/oom-list) | One ranking table, such as `challenge_tour` | Paid |

### Ratings

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_ratings_table()` | [`GET /v1/ratings`](https://dartsapi.com/documentation/endpoints/ratings) | The current table, and how well it has forecast | Paid |
| `darts_ratings_snapshot()` | [`GET /v1/ratings/snapshot`](https://dartsapi.com/documentation/endpoints/ratings-snapshot) | The table as it stood on a date, from matches before it only | Analyst |
| `darts_ratings_movers()` | [`GET /v1/ratings/movers`](https://dartsapi.com/documentation/endpoints/ratings-movers) | The biggest risers and fallers over 7 to 365 days (30 when left out) | Paid |

### Editions

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_editions_get()` | [`GET /v1/editions/{edition_id}`](https://dartsapi.com/documentation/endpoints/edition) | The field, the winner and how complete it is | Paid |
| `darts_editions_standings()` | [`GET /v1/editions/{edition_id}/standings`](https://dartsapi.com/documentation/endpoints/edition-standings) | League and group tables, Premier League nights included | Paid |
| `darts_editions_title_chances()` | [`GET /v1/editions/{edition_id}/outrights`](https://dartsapi.com/documentation/endpoints/edition-outrights) | Each player's chance of the title and of reaching each round | Analyst |

### History

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_history_world_championships()` | [`GET /v1/history/world-championships`](https://dartsapi.com/documentation/endpoints/history-championships) | The BDO's from 1978 to 2020 and the WDF's of 2023 and 2024 | Free |
| `darts_history_world_championship()` | [`GET /v1/history/world-championships/{year}`](https://dartsapi.com/documentation/endpoints/history-championship) | One of them in full, round by round | Paid |
| `darts_history_majors()` | [`GET /v1/history/majors`](https://dartsapi.com/documentation/endpoints/history-majors) | Older televised majors, with their dates | Free |
| `darts_history_majors_in()` | [`GET /v1/history/majors/{year}`](https://dartsapi.com/documentation/endpoints/history-major) | A year's older majors in full, with averages where published | Paid |

### Probability

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_probability_pairing()` | [`GET /v1/probability`](https://dartsapi.com/documentation/endpoints/probability) | Any two players over any length: `legs = 6`, or `format = "sets", sets = 4, legs = 3` | Analyst |
| `darts_probability_match()` | [`GET /v1/matches/{match_id}/probability`](https://dartsapi.com/documentation/endpoints/match-probability) | The same for a real match, as things stood before it | Analyst |
| `darts_probability_maximums()` | [`GET /v1/props/180s`](https://dartsapi.com/documentation/endpoints/props-180s) | How many 180s a pairing is expected to bring | Analyst |
| `darts_probability_finishing()` | [`GET /v1/props/finishing`](https://dartsapi.com/documentation/endpoints/props-finishing) | The chance of a big checkout or a nine-darter | Analyst |

### Past prices

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_markets_calibration()` | [`GET /v1/markets/calibration`](https://dartsapi.com/documentation/endpoints/markets-calibration) | Implied probability against what happened, in bands of 5 or 10 points | Paid |
| `darts_markets_favourites()` | [`GET /v1/markets/favourites`](https://dartsapi.com/documentation/endpoints/markets-favourites) | How often favourites won, by price and match length | Paid |
| `darts_markets_upsets()` | [`GET /v1/markets/upsets`](https://dartsapi.com/documentation/endpoints/markets-upsets) | The longest-priced winners, and how often outsiders won | Paid |
| `darts_markets_disagreements()` | [`GET /v1/markets/value`](https://dartsapi.com/documentation/endpoints/markets-value) | Past matches where the model and the market disagreed, and which was right | Analyst |
| `darts_markets_formats()` | [`GET /v1/markets/formats`](https://dartsapi.com/documentation/endpoints/markets-formats) | How the length of a match changes how often the favourite wins | Paid |

### Your key

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `darts_account_usage()` | [`GET /v1/usage`](https://dartsapi.com/documentation/endpoints/usage) | The plan, what it reaches, its limits and what is left of them | Free |


## Paging

Lists come a page at a time, 50 rows each, or up to 200 with `limit`. `max` says how many rows you want in all, and the pages are read and joined for you:

```r
darts_players_matches("pl_VEB8HM")                # one page
darts_players_matches("pl_VEB8HM", max = 100)     # the last 100
darts_players_matches("pl_VEB8HM", max = Inf)     # every match
```

Each page is one call.

## Errors

Every error has the class `darts_error`, and one more that says what went wrong, so `tryCatch` can tell them apart. Those the API sends also carry `status`, `code` and `request_id`.

| Class | When |
|---|---|
| `darts_unauthorized` | No key, or one the API does not know |
| `darts_upgrade_required` | The endpoint is on a bigger plan, which `plan_needed` names, or the date is outside your plan's window |
| `darts_not_found` | No such player, match, competition or edition |
| `darts_invalid` | A parameter is missing, malformed or unknown; the message names it |
| `darts_rate_limited` | Too many calls this minute, and the retries ran out |
| `darts_allowance_used` | The day's or month's calls are spent |
| `darts_not_ready` | The ratings are being rebuilt |
| `darts_server_error` | Something went wrong on the API's side |
| `darts_no_answer` | No answer came back |

```r
match <- tryCatch(
  darts_matches_get("mt_1MR7V3D39Q5CF7P0T4RV"),
  darts_not_found = function(e) NULL,
  darts_upgrade_required = function(e) {
    message(conditionMessage(e), " Plan needed: ", toString(e$plan_needed))
    NULL
  }
)
```

The API's own list is on the [errors page](https://dartsapi.com/documentation/guides/errors).

## Limits and retries

- Over the minute's limit, the client waits as long as the API asks, then tries again.
- Server errors and lost connections are tried twice more, with a growing wait.
- A spent allowance, a bad request or a missing plan is an error at once.
- `darts_limits()` holds the limits from the last answer, and `darts_account_usage()` reads them in full.

The limits for each plan are on the [rate limits page](https://dartsapi.com/documentation/guides/rate-limits).

## Settings

```r
options(
  darts.timeout = 30,            # seconds for one call
  darts.max_retries = 2,
  darts.max_retry_delay = 60     # a longer wait is an error instead
)
```

Any path can also be asked for directly: `darts_get("/v1/players/{player_id}/form", list(player_id = "pl_VEB8HM"))`.

## Questions

**Is there a free darts API?** Yes. A [free key](https://dartsapi.com/free-api-key) reads yesterday's results, the Order of Merit, player profiles, tournaments and history lists, with no card.

**Does it have live darts scores?** Yes, on the plans with live scores, through `darts_matches_live()`. Each answer says how old the scores are.

**How far back do results go?** To 1994 for matches, and to 1978 for world championships.

**Can I use it with the tidyverse?** Yes. Lists are ordinary data frames, so they go straight into dplyr and ggplot2.

**Is there a Python or JavaScript version?** Yes, the [Python client](https://github.com/DartsAPI/python-sdk) and the [JavaScript client](https://github.com/DartsAPI/javascript-sdk).

**Can an AI assistant use it?** Yes. The API has its own [MCP server](https://dartsapi.com/documentation/mcp) for Claude and other assistants.

**Something is wrong or missing.** For the data or your account, use the [support page](https://dartsapi.com/support) and quote the `request_id`. For this client, open an [issue](https://github.com/DartsAPI/r-sdk/issues).

## Licence

The code is MIT licensed, see [LICENSE](LICENSE). The data is under the [API's terms](https://dartsapi.com/terms).
