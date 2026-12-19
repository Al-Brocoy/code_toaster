require "uri"
require "net/http"
require "json"
require "erb"
require "cgi"

require_relative 'lib/system_prompt.rb'
require_relative 'lib/request_body.rb'

api =  ENV["GEMINI_KEY"]
model = "gemini-3.5-flash-lite"
endpoint = URI("https://generativelanguage.googleapis.com/v1beta/models/#{model}:generateContent")


code = File.read("main.c")
numbered = code.each_line.with_index(1).map { |line, n| "#{n}: #{line}" }.join

request = RequestBody.new
request.set_source_code(numbered)
body = request.body


http = Net::HTTP.new(endpoint.host, endpoint.port)
http.use_ssl= true

response = Net::HTTP.post(endpoint, body.to_json, {"Content-Type" => "application/json", "x-goog-api-key" => api})

unless response.is_a?(Net::HTTPSuccess)
  puts "request failed"
  response
end
data = JSON.parse(response.body)

puts data
feedback = data.dig("candidates", 0, "content", "parts", 0, "text")

output = JSON.parse(feedback)

p output[0]['line']

template = ERB.new(File.read("results.html.erb"))
html = template.result(binding)

File.write("review.html", html)