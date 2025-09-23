// Wrapper to delegate to the real Google handler using a relative import (works in CI/Docker)
import type { NextRequest } from 'next/server';
import { POST as GooglePOST } from '../google/route';

export async function POST(request: NextRequest) {
  return GooglePOST(request);
}


