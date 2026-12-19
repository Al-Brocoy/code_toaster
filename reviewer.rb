require "uri"
require "net/http"
require "json"
require "erb"
require "cgi"

require_relative 'lib/system_prompt.rb'
require_relative 'lib/request_body.rb'

def send_request(body, model, api)
  endpoint = URI("https://generativelanguage.googleapis.com/v1beta/models/#{model}:generateContent")

  http = Net::HTTP.new(endpoint.host, endpoint.port)
  http.use_ssl= true
  Net::HTTP.post(endpoint, body.to_json, {"Content-Type" => "application/json", "x-goog-api-key" => api})
end

def create_html_output(response, code)
  output = JSON.parse(JSON.parse(response.body).dig("candidates", 0, "content", "parts", 0, "text"))
  
  html = ERB.new(File.read("results.html.erb")).result(binding)

  File.write("review.html", html)
end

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

