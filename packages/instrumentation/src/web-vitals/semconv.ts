/*
 * Copyright The OpenTelemetry Authors
 * SPDX-License-Identifier: Apache-2.0
 */

export {
  ATTR_BROWSER_WEB_VITAL_DELTA as ATTR_WEB_VITAL_DELTA,
  ATTR_BROWSER_WEB_VITAL_ID as ATTR_WEB_VITAL_ID,
  ATTR_BROWSER_WEB_VITAL_NAME as ATTR_WEB_VITAL_NAME,
  ATTR_BROWSER_WEB_VITAL_NAVIGATION_TYPE as ATTR_WEB_VITAL_NAVIGATION_TYPE,
  ATTR_BROWSER_WEB_VITAL_RATING as ATTR_WEB_VITAL_RATING,
  ATTR_BROWSER_WEB_VITAL_VALUE as ATTR_WEB_VITAL_VALUE,
} from '../semconv/attributes.ts';
export { EVENT_BROWSER_WEB_VITAL as WEB_VITAL_EVENT_NAME } from '../semconv/events.ts';

// TODO: Defined in semantic-conventions-client-side#73, which is not in a
// release yet. Replace with the generated constants once it is.

/**
 * @experimental This attribute is experimental and is subject to breaking changes in any release of the client-side semantic conventions.
 */
export const ATTR_WEB_VITAL_NAVIGATION_ID = 'browser.web_vital.navigation_id';

/**
 * @experimental This attribute is experimental and is subject to breaking changes in any release of the client-side semantic conventions.
 */
export const ATTR_WEB_VITAL_NAVIGATION_URL = 'browser.web_vital.navigation_url';
