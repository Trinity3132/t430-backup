import { Mappings, Placeholders } from "../types";
import extensionConfig from "./extensionConfig";

/**
 * Replaces snippet placeholders with LuaSnip-compatible placeholders.
 */
export const replaceSnippetPlaceholders = (snippetString: string) => {
	const { typescriptPropsStatePrefix } = extensionConfig();

	const propsPlaceholder =
		typescriptPropsStatePrefix === "type"
			? Mappings.TypeProps
			: Mappings.InterfaceProps;

	const statePlaceholder =
		typescriptPropsStatePrefix === "type"
			? Mappings.TypeState
			: Mappings.InterfaceState;

	return (
		String(snippetString)
			// Use simple LuaSnip placeholders
			.replace(new RegExp(Placeholders.FileName, "g"), "${1:filename}")
			.replace(new RegExp(Placeholders.FirstTab, "g"), "${2:first}")
			.replace(new RegExp(Placeholders.SecondTab, "g"), "${3:second}")
			.replace(new RegExp(Placeholders.ThirdTab, "g"), "${4:third}")
			// Props and State placeholders (no regex transforms)
			.replace(new RegExp(Placeholders.TypeProps, "g"), propsPlaceholder)
			.replace(new RegExp(Placeholders.TypeState, "g"), statePlaceholder)
	);
};

/**
 * Reverts LuaSnip-compatible placeholders back to your original placeholders.
 */
export const revertSnippetPlaceholders = (snippetString: string) => {
	return String(snippetString)
		.replace(new RegExp(/\${1:filename}/, "g"), Placeholders.FileName)
		.replace(new RegExp(/\${2:first}/, "g"), Placeholders.FirstTab)
		.replace(new RegExp(/\${3:second}/, "g"), Placeholders.SecondTab)
		.replace(new RegExp(/\${4:third}/, "g"), Placeholders.ThirdTab);
};

export default revertSnippetPlaceholders;
