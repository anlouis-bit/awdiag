import { NextRequest } from 'next/server';
import { refreshTokenHandler } from '../../../lib/auth-handlers';

export async function POST(request: NextRequest) {
  return refreshTokenHandler(request);
}
