import { apiInitializer } from "discourse/lib/api";
import BelowHeaderBanner from "../components/below-header-banner";

export default apiInitializer((api) => {
  api.renderInOutlet("below-site-header", BelowHeaderBanner);
});