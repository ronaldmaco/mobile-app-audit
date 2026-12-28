# Backend and vendor notes

## Moderation
- `POST /posts/{id}/report` puts the drawing in the moderation queue. A person reviews the queue every day.
- Comments go live at once. There is no report endpoint for them.
- Removed drawings disappear from the gallery. The author gets no message and there is no way to ask for a review.

## Vendors
| Vendor | What it gets | Contract |
|---|---|---|
| Analytics | device id, screens | Service provider: works only for us, may not combine or reuse the data |
| Attribution | device id, install source, sign-ups | Own terms: combines the data with other apps to measure and target ads |
| Ads network | device id, coarse location, screens | Own terms: uses the data for ads in other apps |

## Account deletion
`DELETE /me` removes the account, drawings and comments from our database the same day. No call to any vendor.

## Privacy policy (what it says today)
We use partners for analytics and ads. Write to our support address for questions.
It has no section on children, on how long data is kept, or on asking for a copy or deletion of data.
