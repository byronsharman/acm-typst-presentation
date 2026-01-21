$
  (A and not B and C) and ((A -> B) or C) &= (A and not B and C) and ((not A or B) or not C) \
  &= (A and not B and C) and (not A or B or not C) \
  &= (A and not B and C) and (not A or (B or not C)) \
  &= ((A and not B and C) and not A) and ((A and not B and C) and (B or not C)) \
  &= (A and not B and C and not A) and ((A and not B and C) and (B or not C)) \
  &= ((A and not A) and not B and C) and ((A and not B and C) and (B or not C)) \
  &= (F and not B and C) and ((A and not B and C) and (B or not C)) \
  &= F and ((A and not B and C) and (B or not C)) \
  &= F
$