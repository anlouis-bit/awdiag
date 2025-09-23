import { NextRequest } from 'next/server';
import { forgotPasswordHandler } from '../../../lib/auth-handlers';

export async function POST(request: NextRequest) {
  return forgotPasswordHandler(request);
}
