import { render, screen } from "@testing-library/react";
import App from "./App";

test("renders learn react link", () => {
  render(<App />);
  const linkElement = screen.getByText(/CIDR Calculator/i);
  expect(linkElement).toBeInTheDocument();
});

test("displays the API endpoint URL", () => {
  // Provided by .env.test; fail clearly if it is missing.
  expect(process.env.REACT_APP_API_URL).toBeTruthy();
  render(<App />);
  const apiUrlElement = screen.getByTestId("api-url");
  expect(apiUrlElement).toHaveTextContent(process.env.REACT_APP_API_URL);
});
