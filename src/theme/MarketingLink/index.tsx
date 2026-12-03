import React from "react";
import useSiteThemeConfig from "@site/src/helpers/useSiteThemeConfig";


export default ({ children, path, ...attributes }) => {
  const { manifoldLogoLink } = useSiteThemeConfig();
  
  const adjustedPath = `${manifoldLogoLink}${path}`;

  const adjustedAttributes = Object.assign({}, attributes, { href: adjustedPath })

  return (
    <a {...adjustedAttributes}>{children}</a>
  )

}
