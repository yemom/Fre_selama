import React from "react";

export function FreSelamaEmblem({
  className = "w-9 h-9",
}: {
  className?: string;
}) {
  return (
    <img
      src="/fre_selama_logo.png"
      alt="ፍሬ ሰላማ Logo"
      className={`${className} object-contain`}
    />
  );
}
