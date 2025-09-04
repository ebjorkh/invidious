require "db"

struct Invidious::User
  include DB::Serializable
  # TODO: Handle the hstore column, it looks like specific columns can be ignored with DB::Field?
  include DB::Serializable::NonStrict

  property updated : Time
  property notifications : Array(String)
  property subscriptions : Array(String)
  property email : String

  @[DB::Field(converter: Invidious::User::PreferencesConverter)]
  property preferences : Preferences
  property password : String?
  property token : String
  property watched : Array(String)
  property feed_needs_update : Bool?

  # @[DB::Field(key: "in_progress", ignore: true)] (not doing the trick)

  module PreferencesConverter
    def self.from_rs(rs)
      begin
        Preferences.from_json(rs.read(String))
      rescue ex
        Preferences.from_json("{}")
      end
    end
  end
end
