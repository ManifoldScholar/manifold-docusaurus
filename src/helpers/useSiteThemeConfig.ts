import { useThemeConfig, type ThemeConfig } from "@docusaurus/theme-common";

// Custom keys this site adds to `themeConfig` in docusaurus.config.ts.
// Docusaurus' ThemeConfig type doesn't know about them.
export type SiteThemeConfig = ThemeConfig & {
  manifoldLogoLink: string;
  metaData: {
    ogImage?: string;
    ogImageAlt?: string;
  };
};

export default function useSiteThemeConfig(): SiteThemeConfig {
  return useThemeConfig() as SiteThemeConfig;
}
