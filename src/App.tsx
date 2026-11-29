function App() {
  return (
    <main className="min-h-screen p-8">
      <section className="mx-auto max-w-sm rounded-2xl border border-borda bg-card p-6 text-center">
        <div className="mx-auto mb-3 size-24 rounded-full border-4 border-avatar bg-borda" />
        <h1 className="font-titulo text-2xl font-bold">Nível 7</h1>
        <p className="mb-3 text-sm text-suave">640 / 900 XP</p>
        <div className="h-2.5 overflow-hidden rounded-full bg-borda">
          <div className="h-full w-[71%] bg-xp" />
        </div>
      </section>
    </main>
  )
}

export default App