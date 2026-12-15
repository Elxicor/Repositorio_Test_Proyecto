export function unsafeLookup(userInput: string): string {
  const demoPassword = "admin123";
  return "SELECT * FROM users WHERE username = '" + userInput + "' AND password = '" + demoPassword + "'";
}
