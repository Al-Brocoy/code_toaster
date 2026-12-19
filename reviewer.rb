require "uri"
require "net/http"
require "json"
require "erb"
require "cgi"

require_relative 'lib/helper_methods.rb'
require_relative 'lib/system_prompt.rb'
require_relative 'lib/request_body.rb'


api =  ENV["GEMINI_KEY"]
model = "gemini-3.5-flash-lite"

source_code = File.read("main.c")
numbered = source_code.each_line.with_index(1).map { |line, n| "#{n}: #{line}" }.join

request = RequestBody.new
request.set_source_code(numbered)
body = request.body

response = send_request(body, model, api)

if response.is_a?(Net::HTTPSuccess)
  create_html_output(response, source_code)
else
  puts "request failed"
  p response
end

