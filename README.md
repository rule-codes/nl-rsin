# nl-rsin

Use this package when you take the fiscal number of a Dutch legal entity (Rechtspersonen en Samenwerkingsverbanden Informatienummer, RSIN) as text and need to know it is well-formed before you store or send it. Start from `NL.RSIN`. A value that passes is well-formed. It is not necessarily issued.

## Laws

- Text is never cleaned up. Spaces, dots, letters and missing leading zeros are all refused, and `value` holds the text exactly as given.
- Only ASCII digits count as digits. Digits from other scripts, such as Arabic-Indic ones, are refused.
- Characters are checked before length. Text with a separator fails as an invalid character even when its length is also wrong.
- `NL.RSIN` takes exactly nine digits that pass the eleven test: weighted 9, 8, 7, 6, 5, 4, 3, 2 and -1, they must sum to a multiple of 11. This is the BSN's eleven test; no published source found so far states it for the RSIN itself.
- Nine zeros meet that arithmetic but are the placeholder printed on forms, so they are refused as a checksum failure.
