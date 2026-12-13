/**
 * Editor geometry shared by the Monaco options and the
 * loading skeleton. One definition keeps the skeleton
 * box identical to the mounted editor box, so swapping
 * the skeleton for the editor shifts nothing.
 */

/** Editor font size in pixels. */
export const EDITOR_FONT_SIZE = 15;

/** Editor line height in pixels. */
export const EDITOR_LINE_HEIGHT = 23;

/** Space above the first line, in pixels. */
export const EDITOR_PADDING_TOP = 12;

/** Space below the last line, in pixels. */
export const EDITOR_PADDING_BOTTOM = 12;

/**
 * Line-number cell width in pixels: three characters
 * (lineNumbersMinChars) at the monospace advance of
 * 0.6em for the 15px font.
 */
export const EDITOR_LINE_NUMBER_WIDTH = 27;

/**
 * Full gutter width in pixels: the line-number cell
 * plus the 10px line-decoration space Monaco keeps
 * between the numbers and the code.
 */
export const EDITOR_GUTTER_WIDTH = 37;
