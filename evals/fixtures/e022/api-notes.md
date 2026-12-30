# Study rooms API (backend team)

## POST /credit/top-ups
Body `{ "cents" }`. Returns `{ "sheetSecret" }` for the card sheet. When the card provider confirms the payment to our server, the amount is added to the member's credit. This usually takes a moment, sometimes longer than the card sheet takes to close.

## GET /credit
Returns `{ "cents" }`, the current credit.

## POST /bookings
Body `{ "roomId", "slot" }`. Takes the price from the credit and creates the booking (`201`).

| Status | Meaning |
|---|---|
| `402` | Not enough credit |
| `409` | Someone else booked that slot |
| `5xx` | Our side; nothing was booked or taken |

Optional header `Idempotency-Key: <string>`: a repeated key returns the first booking. Without it, every request is a new attempt.

## In the app
`api` throws on any non-2xx answer. `payWithCard` returns `{ cancelled }` and throws if the card is declined.
