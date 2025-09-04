module Invidious::Database::Migrations
    class AddInProgressColumn < Migration
      version 11
  
        def up(conn : DB::Connection)
            conn.exec <<-SQL
            CREATE EXTENSION IF NOT EXISTS hstore;
            SQL
            conn.exec <<-SQL
            ALTER TABLE public.users ADD COLUMN IF NOT EXISTS in_progress hstore NOT NULL DEFAULT '';
            SQL
        end

        def down(conn : DB::Connection)
            conn.exec <<-SQL
            DROP EXTENSION IF EXISTS hstore;
            SQL
            conn.exec <<-SQL
            ALTER TABLE public.users DROP COLUMN in_progress;
            SQL
        end
    end
end
  