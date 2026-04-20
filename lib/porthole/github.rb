module Porthole
  class GitHub
    # Parses an incoming GitHub webhook payload and extracts the
    # information needed to generate a tweet (diff, commit message, repo).
    class WebhookPayload
      attr_reader :repo, :commit_message, :diff_url, :sha

      def initialize(payload)
        @repo           = payload.dig("repository", "full_name")
        @commit_message = payload.dig("head_commit", "message")
        @diff_url       = payload.dig("head_commit", "url")
        @sha            = payload.dig("head_commit", "id")
      end

      def to_h
        { repo: @repo, commit_message: @commit_message, diff_url: @diff_url, sha: @sha }
      end
    end

    def self.parse(payload)
      WebhookPayload.new(payload)
    end
  end
end
