
import Foundation

// MARK: - CoinDetailsModel
struct CoinDetailsModel: Codable {
    let id, symbol, name, webSlug: String?
    //    let assetPlatformID: JSONNull?
    let platforms: Platforms?
    let detailPlatforms: DetailPlatforms?
    let blockTimeInMinutes: Double?
    let hashingAlgorithm: String?
    let categories: [String]?
    let previewListing: Bool?
    //    let publicNotice: JSONNull?
    //    let additionalNotices: [JSONAny]?
    let localization, description: Tion?
    let links: Links?
    let image: CoinImageData?
    let countryOrigin, genesisDate: String?
    let sentimentVotesUpPercentage, sentimentVotesDownPercentage: Double?
    let watchlistPortfolioUsers, marketCapRank: Double?
    let marketData: MarketData?
    let communityData: CommunityData?
    let developerData: DeveloperData?
    //    let statusUpdates: [JSONAny]?
    let lastUpdated: String?
    let tickers: [Ticker]?
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name
        case webSlug = "web_slug"
        //            case assetPlatformID = "asset_platform_id"
        case platforms
        case detailPlatforms = "detail_platforms"
        case blockTimeInMinutes = "block_time_in_minutes"
        case hashingAlgorithm = "hashing_algorithm"
        case categories
        case previewListing = "preview_listing"
        //            case publicNotice = "public_notice"
        //            case additionalNotices = "additional_notices"
        case localization, description, links, image
        case countryOrigin = "country_origin"
        case genesisDate = "genesis_date"
        case sentimentVotesUpPercentage = "sentiment_votes_up_percentage"
        case sentimentVotesDownPercentage = "sentiment_votes_down_percentage"
        case watchlistPortfolioUsers = "watchlist_portfolio_users"
        case marketCapRank = "market_cap_rank"
        case marketData = "market_data"
        case communityData = "community_data"
        case developerData = "developer_data"
        //            case statusUpdates = "status_updates"
        case lastUpdated = "last_updated"
        case tickers
    }
}

// MARK: - CommunityData
struct CommunityData: Codable {
    let facebookLikes: Double?
    let twitterFollowers, redditAveragePosts48H, redditAverageComments48H, redditSubscribers: Double?
    let redditAccountsActive48H: Double?
    let telegramChannelUserCount: Double?
    
    enum CodingKeys: String, CodingKey {
        case facebookLikes = "facebook_likes"
        case twitterFollowers = "twitter_followers"
        case redditAveragePosts48H = "reddit_average_posts_48h"
        case redditAverageComments48H = "reddit_average_comments_48h"
        case redditSubscribers = "reddit_subscribers"
        case redditAccountsActive48H = "reddit_accounts_active_48h"
        case telegramChannelUserCount = "telegram_channel_user_count"
    }
}

// MARK: - Tion
struct Tion: Codable {
    let en, de: String?
}

// MARK: - DetailPlatforms
struct DetailPlatforms: Codable {
    let empty: Empty?
    
    enum CodingKeys: String, CodingKey {
        case empty
    }
}

// MARK: - Empty
struct Empty: Codable {
    //    let decimalPlace: JSONNull?
    let contractAddress: String?
    
    enum CodingKeys: String, CodingKey {
        //  case decimalPlace
        case contractAddress = "contract_address"
    }
}

// MARK: - DeveloperData
struct DeveloperData: Codable {
    let forks, stars, subscribers, totalIssues: Double?
    let closedIssues, pullRequestsMerged, pullRequestContributors: Double?
    let codeAdditionsDeletions4_Weeks: CodeAdditionsDeletions4_Weeks?
    let commitCount4_Weeks: Double?
    
    enum CodingKeys: String, CodingKey {
        case forks, stars, subscribers
        case totalIssues = "total_issues"
        case closedIssues = "closed_issues"
        case pullRequestsMerged = "pull_requests_merged"
        case pullRequestContributors = "pull_request_contributors"
        case codeAdditionsDeletions4_Weeks = "code_additions_deletions_4_weeks"
        case commitCount4_Weeks = "commit_count_4_weeks"
    }
}

// MARK: - CodeAdditionsDeletions4_Weeks
struct CodeAdditionsDeletions4_Weeks: Codable {
    let additions, deletions: Double?
}

// MARK: - Image
struct CoinImageData: Codable {
    let thumb, small, large: String?
}

// MARK: - Links
struct Links: Codable {
    let homepage: [String]?
    let whitepaper: String?
    let blockchainSite, officialForumURL: [String]?
    let twitterScreenName, facebookUsername: String?
    let telegramChannelIdentifier: String?
    let subredditURL: String?
    let reposURL: ReposURL?
    
    enum CodingKeys: String, CodingKey {
        case homepage, whitepaper
        case blockchainSite = "blockchain_site"
        case officialForumURL = "official_forum_url"
        case twitterScreenName = "twitter_screen_name"
        case facebookUsername = "facebook_username"
        case telegramChannelIdentifier = "telegram_channel_identifier"
        case subredditURL = "subreddit_url"
        case reposURL = "repos_url"
    }
}

// MARK: - ReposURL
struct ReposURL: Codable {
    let github: [String]?
    // let bitbucket: [JSONAny]?
}

// MARK: - MarketData
struct MarketData: Codable {
//    let currentPrice: [String: Double]?
//    //     let totalValueLocked, mcapToTvlRatio, fdvToTvlRatio, roi: JSONNull?
//    let ath, athChangePercentage: [String: Double]?
//    let athDate: [String: String]?
//    let atl, atlChangePercentage: [String: Double]?
//    let atlDate: [String: String]?
//    let marketCap: [String: Double]?
//    let marketCapRank: Double?
//    let fullyDilutedValuation: [String: Double]?
//    let marketCapFdvRatio: Double?
//    let totalVolume, high24H, low24H: [String: Double]?
//    let priceChange24H, priceChangePercentage24H, priceChangePercentage7D, priceChangePercentage14D: Double?
//    let priceChangePercentage30D, priceChangePercentage60D, priceChangePercentage200D, priceChangePercentage1Y: Double?
//    let marketCapChange24H, marketCapChangePercentage24H: Double?
//    let priceChange24HInCurrency, priceChangePercentage1HInCurrency, priceChangePercentage24HInCurrency, priceChangePercentage7DInCurrency: [String: Double]?
//    let priceChangePercentage14DInCurrency, priceChangePercentage30DInCurrency, priceChangePercentage60DInCurrency, priceChangePercentage200DInCurrency: [String: Double]?
//    let priceChangePercentage1YInCurrency, marketCapChange24HInCurrency, marketCapChangePercentage24HInCurrency: [String: Double]?
//    let totalSupply, maxSupply: Double?
//    let maxSupplyInfinite: Bool?
//    let circulatingSupply: Double?
    let sparkline7D: SparklineIn7D?
    let lastUpdated: String?
    
    enum CodingKeys: String, CodingKey {
       // case currentPrice = "current_price"
        //        case totalValueLocked = "total_value_locked"
        //        case mcapToTvlRatio = "mcap_to_tvl_ratio"
        //        case fdvToTvlRatio = "fdv_to_tvl_ratio"
        //        case roi
//        case ath
//        case athChangePercentage = "ath_change_percentage"
//        case athDate = "ath_date"
//        case atl
//        case atlChangePercentage = "atl_change_percentage"
//        case atlDate = "atl_date"
//        case marketCap = "market_cap"
//        case marketCapRank = "market_cap_rank"
//        case fullyDilutedValuation = "fully_diluted_valuation"
//        case marketCapFdvRatio = "market_cap_fdv_ratio"
//        case totalVolume = "total_volume"
//        case high24H = "high_24h"
//        case low24H = "low_24h"
//        case priceChange24H = "price_change_24h"
//        case priceChangePercentage24H = "price_change_percentage_24h"
//        case priceChangePercentage7D = "price_change_percentage_7d"
//        case priceChangePercentage14D = "price_change_percentage_14d"
//        case priceChangePercentage30D = "price_change_percentage_30d"
//        case priceChangePercentage60D = "price_change_percentage_60d"
//        case priceChangePercentage200D = "price_change_percentage_200d"
//        case priceChangePercentage1Y = "price_change_percentage_1y"
//        case marketCapChange24H = "market_cap_change_24h"
//        case marketCapChangePercentage24H = "market_cap_change_percentage_24h"
//        case priceChange24HInCurrency = "price_change_24h_in_currency"
//        case priceChangePercentage1HInCurrency = "price_change_percentage_1h_in_currency"
//        case priceChangePercentage24HInCurrency = "price_change_percentage_24h_in_currency"
//        case priceChangePercentage7DInCurrency = "price_change_percentage_7d_in_currency"
//        case priceChangePercentage14DInCurrency = "price_change_percentage_14d_in_currency"
//        case priceChangePercentage30DInCurrency = "price_change_percentage_30d_in_currency"
//        case priceChangePercentage60DInCurrency = "price_change_percentage_60d_in_currency"
//        case priceChangePercentage200DInCurrency = "price_change_percentage_200d_in_currency"
//        case priceChangePercentage1YInCurrency = "price_change_percentage_1y_in_currency"
//        case marketCapChange24HInCurrency = "market_cap_change_24h_in_currency"
//        case marketCapChangePercentage24HInCurrency = "market_cap_change_percentage_24h_in_currency"
//        case totalSupply = "total_supply"
//        case maxSupply = "max_supply"
//        case maxSupplyInfinite = "max_supply_infinite"
//        case circulatingSupply = "circulating_supply"
        case sparkline7D = "sparkline_7d"
        case lastUpdated = "last_updated"
    }
}

// MARK: - Platforms
struct Platforms: Codable {
    let empty: String?
    
    enum CodingKeys: String, CodingKey {
        case empty
    }
}

// MARK: - Ticker
struct Ticker: Codable {
    let base, target: String?
    let market: Market?
    let last: Double?
    let volume: Double?
    let convertedLast, convertedVolume: [String: Double]?
    let trustScore: String?
    let bidAskSpreadPercentage: Double?
    let timestamp, lastTradedAt, lastFetchAt: String?
    let isAnomaly, isStale: Bool?
    let tradeURL: String?
    let coinID, targetCoinID: String?
    
    enum CodingKeys: String, CodingKey {
        case base, target, market, last, volume
        case convertedLast = "converted_last"
        case convertedVolume = "converted_volume"
        case trustScore = "trust_score"
        case bidAskSpreadPercentage = "bid_ask_spread_percentage"
        case timestamp
        case lastTradedAt = "last_traded_at"
        case lastFetchAt = "last_fetch_at"
        case isAnomaly = "is_anomaly"
        case isStale = "is_stale"
        case tradeURL = "trade_url"
        case coinID = "coin_id"
        case targetCoinID = "target_coin_id"
    }
}

// MARK: - Market
struct Market: Codable {
    let name, identifier: String?
    let hasTradingIncentive: Bool?
    
    enum CodingKeys: String, CodingKey {
        case name, identifier
        case hasTradingIncentive = "has_trading_incentive"
    }
}
