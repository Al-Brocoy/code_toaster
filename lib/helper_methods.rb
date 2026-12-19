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