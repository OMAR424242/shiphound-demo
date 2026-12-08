"use client";

import { useEffect, useState } from 'react';

export function AdminPanel() {
  const [views, setViews] = useState<number | null>(null);
  useEffect(() => {
    fetch('/api/analytics').then((r) => r.json()).then((d) => setViews(d.views));
  }, []);
  return <div>{views === null ? 'loading' : `${views} page views`}</div>;
}
