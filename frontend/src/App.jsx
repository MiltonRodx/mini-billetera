import { useEffect, useState } from 'react'

function App() {
  const [backend, setBackend] = useState('verificando...')

  useEffect(() => {
    fetch('/api/actuator/health')
      .then((res) => (res.ok ? res.json() : Promise.reject(res.status)))
      .then((data) => setBackend(data.status))
      .catch(() => setBackend('sin conexión'))
  }, [])

  return (
    <main style={{ fontFamily: 'system-ui, sans-serif', padding: '2rem' }}>
      <h1>Hola mundo · Mini Billetera</h1>
      <p>Frontend servido por Nginx.</p>
      <p>
        Backend: <strong>{backend}</strong>
      </p>
    </main>
  )
}

export default App