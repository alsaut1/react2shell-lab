'use server'

export async function testServerFunction(input: string) {
  console.log('Server function called with:', input);
  return { result: input, timestamp: new Date().toISOString() };
}
