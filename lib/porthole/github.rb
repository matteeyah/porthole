module Porthole
  class GitHub
    # Parses an incoming GitHub webhook payload.
    class WebhookPayload
      attr_reader :repo, :commit_message, :diff_url, :sha

      def initialize(payload)
        @repo           = payload.dig("repository", "full_name")
        @commit_message = payload.dig("head_commit", "message")
        @diff_url       = payload.dig("head_commit", "url")
        @sha            = payload.dig("head_commit", "id")
      end

      def body = nil

      def to_h
        { repo: @repo, commit_message: @commit_message, diff_url: @diff_url, sha: @sha }
      end
    end

    # Parses output from:
    #   gh pr view <number> --json number,title,body,url,headRepository
    class GhPR
      attr_reader :repo, :commit_message, :diff_url, :sha, :body

      def initialize(payload)
        @repo           = payload.dig("headRepository", "nameWithOwner")
        @commit_message = payload["title"]
        @diff_url       = payload["url"]
        @sha            = payload["number"]&.to_s
        @body           = payload["body"]
      end

      def to_h
        { repo: @repo, commit_message: @commit_message, diff_url: @diff_url, sha: @sha, body: @body }
      end
    end

    # Parses output from:
    #   gh api repos/OWNER/REPO/commits/SHA
    class GhCommit
      attr_reader :repo, :commit_message, :diff_url, :sha

      def initialize(payload)
        @sha            = payload["sha"]
        @commit_message = payload.dig("commit", "message")
        @diff_url       = payload["html_url"]
        @repo           = @diff_url&.then { |u| u.match(%r{github\.com/([^/]+/[^/]+)/commit})&.[](1) }
      end

      def body = nil

      def to_h
        { repo: @repo, commit_message: @commit_message, diff_url: @diff_url, sha: @sha }
      end
    end

    def self.parse(payload, format: :webhook)
      case format
      when :webhook then WebhookPayload.new(payload)
      when :pr      then GhPR.new(payload)
      when :commit  then GhCommit.new(payload)
      else raise ArgumentError, "Unknown format: #{format}"
      end
    end
  end
end
