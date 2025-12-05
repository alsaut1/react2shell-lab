'use client'

import { testServerFunction } from './actions'

export default function Home() {
  const handleClick = async () => {
    const result = await testServerFunction('test')
    console.log(result)
  }

  return (
    <div style={{ padding: '20px' }}>
      <h1>React2Shell Lab</h1>
      <p>Server running on port 3000</p>
      <button onClick={handleClick}>Test Server Action</button>
    </div>
  )
}
