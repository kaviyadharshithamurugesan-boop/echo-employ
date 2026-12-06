/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"DM Sans"', '"Inter"', "system-ui", "sans-serif"],
        mono: ['"JetBrains Mono"', "monospace"],
      },
      colors: {
        brand: {
          blue: "#343CED",
          blueHover: "#2830D4",
          rose: "#F4D0DC",
          roseDeep: "#D99BB0",
          oatmeal: "#F6F3EB",
          alabaster: "#FBF6F4",
          obsidian: "#0D0E12",
          rule: "#D8D9DE",
          muted: "#727272",
        },
      },
      maxWidth: {
        glean: "1376px",
      },
    },
  },
  plugins: [],
};
