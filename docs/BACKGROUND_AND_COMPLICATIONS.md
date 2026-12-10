# Background tasks & complications

## Refresh IDs
| ID | Trigger | Work | Max duration | Reschedule |
|---|---|---|---|---|
| `sync` | `.appRefresh("sync")` | drain upload queue, rebuild snapshot | 8 s | +30 min |

Note: the identifier-less `.appRefresh` catch-all is deprecated in the watchOS 27 SDK; always schedule with an identifier.

## Widget kinds
| Kind | Families | Reload policy | Reloaded by |
|---|---|---|---|
| `status` | accessoryCircular, accessoryRectangular, accessoryInline, accessoryCorner | `.never` | app after snapshot change; WatchConnectivity push |

## Snapshot contract
- File: `<AppGroup>/complication-snapshot.json`, schemaVersion = 1
- Fields: …
- Bump schemaVersion on any change; extension renders `.empty` on mismatch.

## Budget assumptions
- ~4 app refreshes/hour with complication on active face (not guaranteed).
- Widget: ~40–70 reloads/day when frequently viewed; entries ≥5 min apart.

## Verification on device
1. Add complication to active face. 2. Background the app. 3. Console.app filter
   `subsystem:com.vicgor.swimwatch category:background` for 2 h. 4. Record actual cadence here.
