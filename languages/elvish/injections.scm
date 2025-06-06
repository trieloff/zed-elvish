;; Language injection patterns for Elvish

;; JSON injection in strings that look like JSON
((string) @injection.content
 (#match? @injection.content "^[\\s\"']*[\\[\\{].*[\\}\\]][\\s\"']*$")
 (#set! injection.language "json"))

;; Regular expression injection for regex-like patterns
((string) @injection.content
 (#match? @injection.content "^[\\s\"']*/.*?/[gimuysx]*[\\s\"']*$")
 (#set! injection.language "regex"))

;; YAML injection for configuration-like strings
((string) @injection.content
 (#match? @injection.content "(?m)^[\\s\"']*[a-zA-Z_][a-zA-Z0-9_]*:\\s*")
 (#set! injection.language "yaml"))

;; HTML/XML injection for markup strings
((string) @injection.content
 (#match? @injection.content "<[^>]+>.*</[^>]+>")
 (#set! injection.language "html"))

;; Shell command injection for command-like strings
((string) @injection.content
 (#match? @injection.content "^[\\s\"']*\\$?\\s*(ls|cat|grep|find|cd|mkdir|rm|cp|mv|chmod|chown|ps|kill|top|wget|curl|git|npm|yarn|docker|kubectl)\\s+")
 (#set! injection.language "bash"))

;; URL injection for http/https URLs
((string) @injection.content
 (#match? @injection.content "^[\\s\"']*https?://[^\\s]+[\\s\"']*$")
 (#set! injection.language "url"))