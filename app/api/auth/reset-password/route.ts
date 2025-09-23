import { NextRequest } from 'next/server';
import { resetPasswordHandler } from '../../../lib/auth-handlers';

export async function POST(request: NextRequest) {
  return resetPasswordHandler(request);
}
