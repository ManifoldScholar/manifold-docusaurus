import useSiteThemeConfig from "@site/src/helpers/useSiteThemeConfig";
import Logo from "../../svgs/Logo";
import styles from "./HomeLink.module.css";

type Props = {
  color?: string;
  hoverColor?: string;
}

export default function HomeLink({ hoverColor, color }: Props) {
  const { manifoldLogoLink } = useSiteThemeConfig();

  return (
    <a href={manifoldLogoLink} className={styles.link} style={{
      "--_home-color": `var(--${color || "green"})`,
      "--_home-hover-color": `var(--${hoverColor || "text-color"})`
    } as React.CSSProperties}>
      <Logo size={38} className={styles.logo} />
      <span>Manifold</span>
    </a>
  );
};

HomeLink.displayName = "Global.HomeLink";
