require "sequel"
require "sequel/extensions/seed"
require "pg"
require "json"
require "multi_json"
require "sinatra"
require "sinatra/namespace"

get "/" do
  "Hi! I am api_sinatra_postgres!\n\n"
end

%w[controllers models routes].each { |dir| Dir.glob("./#{dir}/*.rb", &method(:require)) }
