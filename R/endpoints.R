# Every endpoint of the Darts API, one function each.

# Competitions: Competitions, the calendar, the main tournaments and what is held.

darts_competitions_list <- function(q = NULL, organiser = NULL, tier = NULL, limit = NULL, cursor = NULL,
                                    max = NULL) {
  darts_get("/v1/competitions", list(q = q, organiser = organiser, tier = tier, limit = limit, cursor = cursor),
    max = max)
}

darts_competitions_get <- function(competition_id) {
  darts_get("/v1/competitions/{competition_id}", list(competition_id = competition_id))
}

darts_competitions_organisers <- function() {
  darts_get("/v1/organisers")
}

darts_competitions_calendar <- function(from = NULL, to = NULL, status = NULL, organiser = NULL, limit = NULL,
                                        cursor = NULL, max = NULL) {
  darts_get("/v1/calendar", list(from = from, to = to, status = status, organiser = organiser, limit = limit,
    cursor = cursor), max = max)
}

darts_competitions_majors <- function(major = NULL) {
  darts_get("/v1/major-editions", list(major = major))
}

darts_competitions_majors_in <- function(year, major = NULL) {
  darts_get("/v1/major-editions/{year}", list(year = year, major = major))
}

darts_competitions_coverage <- function(season = NULL, competition_id = NULL) {
  darts_get("/v1/coverage", list(season = season, competition_id = competition_id))
}

# Editions: One staging of a competition: the 2026 World Championship, say.

darts_editions_get <- function(edition_id) {
  darts_get("/v1/editions/{edition_id}", list(edition_id = edition_id))
}

darts_editions_standings <- function(edition_id) {
  darts_get("/v1/editions/{edition_id}/standings", list(edition_id = edition_id))
}

darts_editions_title_chances <- function(edition_id) {
  darts_get("/v1/editions/{edition_id}/outrights", list(edition_id = edition_id))
}

# Players: Players: search, profiles, results, form, statistics and head to head.

darts_players_search <- function(q = NULL, country_code = NULL, active = NULL, limit = NULL, page = NULL,
                                 cursor = NULL, max = NULL) {
  darts_get("/v1/players", list(q = q, country_code = country_code, active = active, limit = limit, page = page,
    cursor = cursor), max = max)
}

darts_players_get <- function(player_id) {
  darts_get("/v1/players/{player_id}", list(player_id = player_id))
}

darts_players_matches <- function(player_id, from = NULL, to = NULL, competition_id = NULL, organiser = NULL,
                                  opponent_id = NULL, edition_id = NULL, tier = NULL, include = NULL, limit = NULL,
                                  cursor = NULL, max = NULL) {
  darts_get("/v1/players/{player_id}/matches", list(player_id = player_id, from = from, to = to,
    competition_id = competition_id, organiser = organiser, opponent_id = opponent_id, edition_id = edition_id,
    tier = tier, include = include, limit = limit, cursor = cursor), max = max)
}

darts_players_form <- function(player_id, matches = NULL, tier = NULL, competition_id = NULL, as_of = NULL) {
  darts_get("/v1/players/{player_id}/form", list(player_id = player_id, matches = matches, tier = tier,
    competition_id = competition_id, as_of = as_of))
}

darts_players_splits <- function(player_id, by = NULL, from = NULL, to = NULL) {
  darts_get("/v1/players/{player_id}/splits", list(player_id = player_id, by = by, from = from, to = to))
}

darts_players_scoring <- function(player_id, from = NULL, to = NULL) {
  darts_get("/v1/players/{player_id}/scoring", list(player_id = player_id, from = from, to = to))
}

darts_players_ratings <- function(player_id, from = NULL, to = NULL) {
  darts_get("/v1/players/{player_id}/ratings", list(player_id = player_id, from = from, to = to))
}

darts_players_head_to_head <- function(player_id, opponent_id, from = NULL, to = NULL, limit = NULL, cursor = NULL,
                                       max = NULL) {
  darts_get("/v1/head-to-head", list(player_id = player_id, opponent_id = opponent_id, from = from, to = to,
    limit = limit, cursor = cursor), max = max)
}

darts_players_titles <- function(player_id, from = NULL, to = NULL, tier = NULL, result = NULL, limit = NULL,
                                 cursor = NULL, max = NULL) {
  darts_get("/v1/players/{player_id}/titles", list(player_id = player_id, from = from, to = to, tier = tier,
    result = result, limit = limit, cursor = cursor), max = max)
}

darts_players_leaders <- function(metric = NULL, season = NULL, tier = NULL, edition_id = NULL, round = NULL,
                                  min_matches = NULL, limit = NULL) {
  darts_get("/v1/leaders", list(metric = metric, season = season, tier = tier, edition_id = edition_id,
    round = round, min_matches = min_matches, limit = limit))
}

darts_players_performances <- function(metric = NULL, min_value = NULL, player_id = NULL, competition_id = NULL,
                                       edition_id = NULL, tier = NULL, round = NULL, from = NULL, to = NULL,
                                       min_legs = NULL, limit = NULL, cursor = NULL, max = NULL) {
  darts_get("/v1/performances", list(metric = metric, min_value = min_value, player_id = player_id,
    competition_id = competition_id, edition_id = edition_id, tier = tier, round = round, from = from, to = to,
    min_legs = min_legs, limit = limit, cursor = cursor), max = max)
}

# Matches: Results, fixtures, live scores and everything held about one match.

darts_matches_yesterday <- function(competition_id = NULL, organiser = NULL, player_id = NULL, limit = NULL,
                                    cursor = NULL, max = NULL) {
  darts_get("/v1/results/yesterday", list(competition_id = competition_id, organiser = organiser,
    player_id = player_id, limit = limit, cursor = cursor), max = max)
}

darts_matches_results <- function(from = NULL, to = NULL, competition_id = NULL, organiser = NULL, player_id = NULL,
                                  limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  darts_get("/v1/results", list(from = from, to = to, competition_id = competition_id, organiser = organiser,
    player_id = player_id, limit = limit, page = page, cursor = cursor), max = max)
}

darts_matches_fixtures <- function(from = NULL, to = NULL, competition_id = NULL, player_id = NULL, limit = NULL,
                                   cursor = NULL, max = NULL) {
  darts_get("/v1/fixtures", list(from = from, to = to, competition_id = competition_id, player_id = player_id,
    limit = limit, cursor = cursor), max = max)
}

darts_matches_live <- function(competition_id = NULL) {
  darts_get("/v1/live", list(competition_id = competition_id))
}

darts_matches_upsets <- function(date = NULL, from = NULL, to = NULL, competition_id = NULL, max_chance = NULL,
                                 limit = NULL) {
  darts_get("/v1/upsets", list(date = date, from = from, to = to, competition_id = competition_id,
    max_chance = max_chance, limit = limit))
}

darts_matches_get <- function(match_id) {
  darts_get("/v1/matches/{match_id}", list(match_id = match_id))
}

darts_matches_preview <- function(match_id) {
  darts_get("/v1/matches/{match_id}/preview", list(match_id = match_id))
}

darts_matches_statistics <- function(match_id) {
  darts_get("/v1/matches/{match_id}/statistics", list(match_id = match_id))
}

darts_matches_prices <- function(match_id, market = NULL) {
  darts_get("/v1/matches/{match_id}/prices", list(match_id = match_id, market = market))
}

darts_matches_changes <- function(since = NULL, kind = NULL, limit = NULL, max = NULL) {
  darts_get("/v1/changes", list(since = since, kind = kind, limit = limit), max = max)
}

# Rankings: The Order of Merit and the other official ranking tables.

darts_rankings_order_of_merit <- function(date = NULL) {
  darts_get("/v1/order-of-merit", list(date = date))
}

darts_rankings_seasons <- function() {
  darts_get("/v1/order-of-merit/seasons")
}

darts_rankings_season <- function(season) {
  darts_get("/v1/order-of-merit/seasons/{season}", list(season = season))
}

darts_rankings_lists <- function() {
  darts_get("/v1/order-of-merit/lists")
}

darts_rankings_list <- function(list_id, season = NULL) {
  darts_get("/v1/order-of-merit/lists/{list}", list(list = list_id, season = season))
}

# Ratings: Player ratings worked out from results.

darts_ratings_table <- function(limit = NULL, cursor = NULL, max = NULL) {
  darts_get("/v1/ratings", list(limit = limit, cursor = cursor), max = max)
}

darts_ratings_snapshot <- function(on = NULL, limit = NULL) {
  darts_get("/v1/ratings/snapshot", list(on = on, limit = limit))
}

darts_ratings_movers <- function(days = NULL, limit = NULL) {
  darts_get("/v1/ratings/movers", list(days = days, limit = limit))
}

# History: Older championships and majors, from before or beside the match archive.

darts_history_world_championships <- function(draw = NULL) {
  darts_get("/v1/history/world-championships", list(draw = draw))
}

darts_history_world_championship <- function(year, draw = NULL) {
  darts_get("/v1/history/world-championships/{year}", list(year = year, draw = draw))
}

darts_history_majors <- function(major = NULL) {
  darts_get("/v1/history/majors", list(major = major))
}

darts_history_majors_in <- function(year, major = NULL) {
  darts_get("/v1/history/majors/{year}", list(year = year, major = major))
}

# Probability: The model: what each player's results say about a match.

darts_probability_pairing <- function(player_id, opponent_id, legs = NULL, sets = NULL, format = NULL) {
  darts_get("/v1/probability", list(player_id = player_id, opponent_id = opponent_id, legs = legs, sets = sets,
    format = format))
}

darts_probability_match <- function(match_id) {
  darts_get("/v1/matches/{match_id}/probability", list(match_id = match_id))
}

darts_probability_maximums <- function(player_id, opponent_id, line = NULL, legs = NULL, sets = NULL, format = NULL) {
  darts_get("/v1/props/180s", list(player_id = player_id, opponent_id = opponent_id, line = line, legs = legs,
    sets = sets, format = format))
}

darts_probability_finishing <- function(player_id, opponent_id, legs = NULL, sets = NULL, format = NULL) {
  darts_get("/v1/props/finishing", list(player_id = player_id, opponent_id = opponent_id, legs = legs, sets = sets,
    format = format))
}

# Markets: How past match prices compared with what happened, from 2016.

darts_markets_calibration <- function(from = NULL, to = NULL, bucket = NULL, tier = NULL) {
  darts_get("/v1/markets/calibration", list(from = from, to = to, bucket = bucket, tier = tier))
}

darts_markets_favourites <- function(from = NULL, to = NULL, tier = NULL) {
  darts_get("/v1/markets/favourites", list(from = from, to = to, tier = tier))
}

darts_markets_upsets <- function(from = NULL, to = NULL, min_price = NULL, limit = NULL) {
  darts_get("/v1/markets/upsets", list(from = from, to = to, min_price = min_price, limit = limit))
}

darts_markets_disagreements <- function(from = NULL, to = NULL, edge = NULL, limit = NULL) {
  darts_get("/v1/markets/value", list(from = from, to = to, edge = edge, limit = limit))
}

darts_markets_formats <- function(from = NULL, to = NULL) {
  darts_get("/v1/markets/formats", list(from = from, to = to))
}

# Account: The key's own figures.

darts_account_usage <- function() {
  darts_get("/v1/usage")
}
