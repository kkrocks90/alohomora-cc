import allProducts from "../data/products.json";
import { theme } from "../config/theme";

// Seasonal products carry a theme id in "season" and are only sold while that theme is live.
export const products = allProducts.filter((product) => {
  const season = (product as { season?: string }).season;
  return !season || season === theme.id;
});
