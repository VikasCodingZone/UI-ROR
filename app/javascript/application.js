import React from "react";
import { createRoot } from "react-dom/client";
import Hello from "./components/Hello.jsx";

document.addEventListener("DOMContentLoaded", () => {
  const element = document.getElementById("root");

  if (element) {
    createRoot(element).render(<Hello />);
  }
});
