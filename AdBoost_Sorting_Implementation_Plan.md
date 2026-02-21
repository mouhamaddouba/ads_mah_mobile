# AdBoost Sorting Implementation Plan
## خطة تنفيذ ترتيب الإعلانات بناءً على AdBoost

---

## 1. Overview / نظرة عامة

This document outlines the implementation plan for updating the ad sorting logic based on the enhanced AdBoost model. The AdBoost model has been updated with a new `enabled` field that controls whether a boost is currently active. This change requires modifications to the ad retrieval and sorting mechanisms to ensure proper ordering of advertisements based on their boost status and type.

يوضح هذا المستند خطة التنفيذ لتحديث منطق ترتيب الإعلانات بناءً على نموذج AdBoost المحسّن. تم تحديث نموذج AdBoost بإضافة حقل جديد `enabled` للتحكم فيما إذا كان المعزز نشطاً حالياً.

---

## 2. Updated AdBoost Model / نموذج AdBoost المحدّث

The AdBoost model has been enhanced with an `enabled` field:

| Field | Type | Description |
|-------|------|-------------|
| `createdAt` | DateTime | Timestamp when the boost was created / تاريخ إنشاء المعزز |
| `enabled` | Boolean | **NEW FIELD** - Whether boost is active / حقل جديد - هل المعزز نشط |
| `timeout` | Number | Duration in days (0 = no timeout) / المدة بالأيام |
| `type` | String | Boost type: `'urgent'`, `'featured'`, `'prioritized'` |

### Example Response Format:
```json
{
  "createdAt": "2025-10-31 14:23:42",
  "enabled": true,
  "timeout": 0,
  "type": "urgent"
}
```

---

## 3. Sorting Requirements / متطلبات الترتيب

The ads must be sorted in the following priority order:

| Priority | Boost Type | Condition |
|----------|------------|-----------|
| **1** (Highest) | `urgent` / عاجل | AdBoost with `type='urgent'` AND `enabled=true` |
| **2** | `featured` / مميز | AdBoost with `type='featured'` AND `enabled=true` |
| **3** | `prioritized` / ذو أولوية | AdBoost with `type='prioritized'` AND `enabled=true` |
| **4** (Lowest) | `normal` / عادي | No AdBoosts OR expired/disabled AdBoosts |

### Important Rules:
- Ads with `enabled=false` should be treated as **normal** (no boost)
- Ads with expired timeout should be treated as **normal**
- Within same priority group, sort by `createdAt` (newest first)

---

## 4. Implementation Steps / خطوات التنفيذ

### 4.1 Backend Mutation Update
- [ ] Add AdBoost relation to the ads query with proper filtering
- [ ] Include the `enabled` field in the response structure
- [ ] Return the complete boost object for frontend processing
- [ ] Test the mutation response matches the expected format

### 4.2 Helper Functions Required
1. `getActiveBoost(ad: Ad): AdBoost | null`
2. `getBoostPriority(boost: AdBoost | null): number`
3. `sortAdsByBoost(ads: Ad[]): Ad[]`

---

## 5. Code Examples / أمثلة برمجية

### 5.1 Types Definition

```typescript
interface AdBoost {
  createdAt: string;
  enabled: boolean;    // NEW FIELD
  timeout: number;
  type: 'urgent' | 'featured' | 'prioritized';
}

interface Ad {
  id: string;
  createdAt: string;
  boosts?: AdBoost[];
  // ... other ad fields
}
```

### 5.2 Get Active Boost Function

```typescript
import dayjs from 'dayjs';

/**
 * Get the active boost for an ad
 * Returns the highest priority active boost or null
 */
function getActiveBoost(ad: Ad): AdBoost | null {
  // Check if ad has any boosts
  if (!ad.boosts || ad.boosts.length === 0) {
    return null;
  }

  // Filter for enabled boosts only
  const enabledBoosts = ad.boosts.filter(b => b.enabled === true);
  if (enabledBoosts.length === 0) {
    return null;
  }

  // Check timeout for each boost
  const now = dayjs();
  const validBoosts = enabledBoosts.filter(b => {
    // timeout = 0 means no timeout limit
    if (b.timeout === 0) {
      return true;
    }
    const boostedAt = dayjs(b.createdAt);
    const daysElapsed = now.diff(boostedAt, 'day');
    return daysElapsed <= b.timeout;
  });

  if (validBoosts.length === 0) {
    return null;
  }

  // Return highest priority boost (urgent > featured > prioritized)
  const priorityOrder: Array<'urgent' | 'featured' | 'prioritized'> = ['urgent', 'featured', 'prioritized'];
  
  for (const type of priorityOrder) {
    const boost = validBoosts.find(b => b.type === type);
    if (boost) {
      return boost;
    }
  }

  return validBoosts[0] || null;
}
```

### 5.3 Get Boost Priority Function

```typescript
/**
 * Get numeric priority value for sorting
 * Lower number = higher priority
 */
function getBoostPriority(boost: AdBoost | null): number {
  if (!boost) {
    return 4; // Lowest priority (normal ads)
  }

  const priorities: Record<string, number> = {
    'urgent': 1,
    'featured': 2,
    'prioritized': 3
  };

  return priorities[boost.type] ?? 4;
}
```

### 5.4 Main Sorting Function

```typescript
/**
 * Sort ads by boost priority
 * Order: urgent > featured > prioritized > normal
 * Within same priority: newest first
 */
function sortAdsByBoost(ads: Ad[]): Ad[] {
  return [...ads].sort((a, b) => {
    const activeBoostA = getActiveBoost(a);
    const activeBoostB = getActiveBoost(b);
    
    const priorityA = getBoostPriority(activeBoostA);
    const priorityB = getBoostPriority(activeBoostB);

    // Sort by priority first
    if (priorityA !== priorityB) {
      return priorityA - priorityB; // Lower number = higher priority
    }

    // Same priority: sort by createdAt (newest first)
    const dateA = new Date(a.createdAt).getTime();
    const dateB = new Date(b.createdAt).getTime();
    return dateB - dateA;
  });
}
```

### 5.5 Vue Composable (Optional)

```typescript
// composables/useAdSorting.ts
import { computed } from 'vue';
import type { Ref } from 'vue';

export function useAdSorting(ads: Ref<Ad[]>) {
  const sortedAds = computed(() => {
    return sortAdsByBoost(ads.value);
  });

  const groupedAds = computed(() => ({
    urgent: sortedAds.value.filter(ad => getBoostPriority(getActiveBoost(ad)) === 1),
    featured: sortedAds.value.filter(ad => getBoostPriority(getActiveBoost(ad)) === 2),
    prioritized: sortedAds.value.filter(ad => getBoostPriority(getActiveBoost(ad)) === 3),
    normal: sortedAds.value.filter(ad => getBoostPriority(getActiveBoost(ad)) === 4),
  }));

  return {
    sortedAds,
    groupedAds
  };
}
```

---

## 6. Testing Checklist / قائمة الاختبار

Before deploying, test the following scenarios:

| # | Test Case | Expected Result |
|---|-----------|-----------------|
| 1 | Ad with `urgent` boost (`enabled=true`) | Appears first |
| 2 | Ad with `featured` boost (`enabled=true`) | Appears after urgent |
| 3 | Ad with `prioritized` boost (`enabled=true`) | Appears after featured |
| 4 | Ad with boost (`enabled=false`) | Treated as normal (last) |
| 5 | Ad with expired timeout boost | Treated as normal (last) |
| 6 | Ad with no boosts | Appears last |
| 7 | Ad with multiple active boosts | Uses highest priority boost |
| 8 | Multiple ads with same priority | Sorted by createdAt (newest first) |
| 9 | Mutation response | Includes `enabled` field correctly |

---

## 7. Edge Cases / حالات خاصة

### 7.1 Multiple Boosts on Same Ad
```typescript
// If an ad has multiple boosts, use the highest priority one
// Example: ad has both 'featured' and 'urgent' boosts
// Result: use 'urgent' (priority 1)
```

### 7.2 Timeout Expiration
```typescript
// Boost with timeout=7 and createdAt 10 days ago
// Result: boost is expired, ad treated as normal
```

### 7.3 Zero Timeout
```typescript
// Boost with timeout=0
// Result: boost never expires (always active if enabled=true)
```

### 7.4 Disabled Boost
```typescript
// Boost with enabled=false
// Result: boost is ignored, ad treated as normal
```

---

## 8. Database Considerations / اعتبارات قاعدة البيانات

### 8.1 Indexing
```sql
-- Recommended indexes for performance
CREATE INDEX idx_adboost_enabled ON adboosts(enabled);
CREATE INDEX idx_adboost_type ON adboosts(type);
CREATE INDEX idx_adboost_ad_id ON adboosts(ad_id);
```

### 8.2 Query Optimization
```typescript
// When fetching ads, include boosts in single query
// Avoid N+1 queries by using proper relations
const adsWithBoosts = await prisma.ad.findMany({
  include: {
    boosts: {
      where: {
        enabled: true
      }
    }
  }
});
```

---

## 9. Integration Points / نقاط التكامل

### Pages to Update:
- [ ] Homepage (`/`)
- [ ] Category pages
- [ ] Search results
- [ ] User profile ads list
- [ ] Admin ads dashboard

### Components to Update:
- [ ] Ad listing component
- [ ] Ad card component (show boost badge)
- [ ] Search filters component

---

## 10. Summary for KILO Implementation

### Quick Reference:

```
SORTING ORDER:
1. urgent (enabled=true)    → Priority 1
2. featured (enabled=true)  → Priority 2  
3. prioritized (enabled=true) → Priority 3
4. normal (no boost/disabled/expired) → Priority 4
```

### Key Functions:
```typescript
getActiveBoost(ad)      // Returns active boost or null
getBoostPriority(boost) // Returns 1-4
sortAdsByBoost(ads)     // Main sorting function
```

### New Field:
```json
{
  "enabled": true  // ← NEW FIELD (required)
}
```

---

*Document Version: 1.0*
*Created for: KILO Code Implementation*
*Target Model: GLM 4.7 / GLM 5*
