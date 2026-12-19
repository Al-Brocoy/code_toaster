class RequestBody
  attr_reader :body
  
  def initialize
    @source_code =''
  end

  def set_source_code(code)
    @source_code = code
  end

  def body
  {
    contents: [
      {
        role: "user",
        parts: [ 
          {
            text:@source_code
          }
        ]
      }
    ],
    system_instruction: {
      parts: [
        {text: SYSTEM_PROMPT}
      ]
    },
    generation_config: {
      temperature: 0.2,
      responseMimeType:"application/json",
      responseSchema: {
        type: "ARRAY",
        items: {
          type: "OBJECT",
          properties: {
            line: { type: "INTEGER"},
            severity: { type: "STRING", enum: [ "ERROR", "WARNING", "SUGGESTION"] },
            issue: { type: "STRING"},
            suggestion: { type: "STRING"}
          },
          required: ["line", "severity", "issue", "suggestion"]
        }
      }
    }
  }
  end
end
