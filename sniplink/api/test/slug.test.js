// Unit tests for the SnipLink slug algorithm. Run with: npm test
// The expected codes are the reference values used across the whole course,
// so every language profile must produce the same results.
import { test } from "node:test";
import assert from "node:assert/strict";
import { slug, MIN_LENGTH, MAX_LENGTH } from "../src/slug.js";

const REFERENCE = [
  ["https://example.com", { 4: "VzSQ", 7: "0d8VzSQ", 9: "050d8VzSQ" }],
  ["https://docs.docker.com/compose/", { 4: "vtID", 7: "0AQvtID", 9: "120AQvtID" }],
  ["https://www.educative.io/courses/docker-for-developers", { 4: "piYC", 7: "la5piYC", 9: "02la5piYC" }],
];

test("default length is 7", () => {
  assert.equal(slug("https://example.com"), "0d8VzSQ");
});

for (const [url, codes] of REFERENCE) {
  for (const [length, code] of Object.entries(codes)) {
    test(`${url} with length ${length} gives ${code}`, () => {
      assert.equal(slug(url, Number(length)), code);
    });
  }
}

test("the same URL always gives the same code", () => {
  assert.equal(slug("https://example.com/a"), slug("https://example.com/a"));
});

test("different URLs give different codes", () => {
  assert.notEqual(slug("https://example.com/a"), slug("https://example.com/b"));
});

test("lengths outside the allowed range are rejected", () => {
  assert.throws(() => slug("https://example.com", MIN_LENGTH - 1), RangeError);
  assert.throws(() => slug("https://example.com", MAX_LENGTH + 1), RangeError);
  assert.throws(() => slug("https://example.com", 5.5), RangeError);
});
