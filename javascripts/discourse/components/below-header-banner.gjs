import Component from "@glimmer/component";

import { service } from "@ember/service";

export default class BelowHeaderBanner extends Component {
  @service router;

    get showBanner() {
        // Check for force query parameter - preserve admin testing functionality
        const urlParams = new URLSearchParams(window.location.search);
        const forceShow = urlParams.get('show-below-header-banner') === 'true';
        
        if (forceShow) {
            return true;
        }
        
        // Don't show on admin routes
        if (this.router.currentRouteName?.startsWith('admin')) {
            return false;
        }
        
        if (!settings?.enabled) {
            return false;
        }

        return settings.enabled;
    }

  get content() {
    try {
      return settings?.content || "Join the Community Challenge!";
    } catch (e) {
      console.warn("Error accessing content setting:", e);
      return;
    }
  }

  get link() {
    try {
      return settings?.link || "https://www.wix.com/studio";
    } catch (e) {
      console.warn("Error accessing link setting:", e);
      return;
    }
  }

  get backgroundColor() {
    try {
      return settings?.background_color || "#3910ed";
    } catch (e) {
      console.warn("Error accessing background color setting:", e);
      return;
    }
  }

  get contentColor() {
    try {
      return settings?.content_color || "#ffffff";
    } catch (e) {
      console.warn("Error accessing link setting:", e);
      return;
    }
  }

  <template>
    {{#if this.showBanner}}
    <div class="below-header-banner" style="background-color: {{ this.backgroundColor }}">
      <div class="below-header-banner__content" style="color: {{ this.contentColor }}">
        <a
          href="{{ this.link }}"
          target="_blank"
          rel="noopener noreferrer"
            style="color: {{ this.contentColor }}"
        >
          {{ this.content }}
        </a>

        <svg
          class="custom-icon"
          xmlns="http://www.w3.org/2000/svg"
          width="12"
          height="8"
          viewBox="0 0 12 8"
          fill="currentColor"
          
        >
          <path
            d="M0.0569115 8V3.41463H9.58537L6.08943 0H7.78049L11.9431 4L7.78049 8H6.08943L9.58537 4.58537H1.26016V8H0.0569115Z"
            fill="currentColor"
          />
        </svg>
      </div>
    </div>
    {{/if}}
  </template>
}