import React, { useState, useEffect } from 'react'
import { products as initialProducts, categories } from './data/products'
import ProductTable from './components/ProductTable'
import ProductForm from './components/ProductForm'

export default function App(){
  const [products, setProducts] = useState(() => {
    // try hydrate from localStorage
    try{
      const v = localStorage.getItem('erp_products')
      return v ? JSON.parse(v) : initialProducts
    }catch(e){
      return initialProducts
    }
  })
  const [search, setSearch] = useState('')

  useEffect(()=>{
    localStorage.setItem('erp_products', JSON.stringify(products))
  },[products])

  function handleSave(prod){
    if(prod.prod_id){
      setProducts(prev => prev.map(p => p.prod_id === prod.prod_id ? {...p, ...prod} : p))
    } else {
      const newId = Math.max(0, ...products.map(p => p.prod_id)) + 1
      setProducts(prev => [...prev, {...prod, prod_id: newId}])
    }
  }

  function handleDelete(id){
    setProducts(prev => prev.filter(p => p.prod_id !== id))
  }

  function handleReset(){
    if(confirm('Deseja realmente resetar os dados para os valores iniciais?')){
      setProducts(initialProducts)
      localStorage.removeItem('erp_products')
    }
  }

  function exportCsv(filtered){
    const cols = ['ID','Código','Nome','Stock','Preço','Categoria','Garantia']
    const rows = filtered.map(p => [p.prod_id,p.prod_codigo,p.prod_nome,p.prod_stock,p.prod_venda.toFixed(2),categories.find(c=>c.cat_id===p.cat_codigo)?.cat_nome||'',p.prod_garantia||''])
    const csv = [cols.join(','), ...rows.map(r => r.map(v=>`"${String(v).replace(/"/g,'""')}"`).join(',')).join('\n')]
    const blob = new Blob(csv,{type:'text/csv;charset=utf-8;'})
    const url = URL.createObjectURL(blob)
    const a = document.createElement('a'); a.href = url; a.download = 'produtos.csv'; document.body.appendChild(a); a.click(); a.remove(); URL.revokeObjectURL(url)
  }

  const filtered = products.filter(p=>{
    const q = search.trim().toLowerCase()
    if(!q) return true
    return (p.prod_nome||'').toLowerCase().includes(q) || (p.prod_codigo||'').toLowerCase().includes(q) || (categories.find(c=>c.cat_id===p.cat_codigo)?.cat_nome||'').toLowerCase().includes(q)
  })

  return (
    <div className="app container">
      <header style={{display:'flex',justifyContent:'space-between',alignItems:'center',marginBottom:16}}>
        <h1>Inventário (React)</h1>
        <div className="muted">Base: arquivo `sistema.sql`</div>
      </header>

      <section className="card">
        <div style={{display:'flex',gap:8,alignItems:'center'}}>
          <input value={search} onChange={e=>setSearch(e.target.value)} placeholder="Procurar por nome, código ou categoria..." style={{flex:1,padding:8,border:'1px solid #d7dbe0',borderRadius:4}} />
          <button onClick={()=>exportCsv(filtered)}>Exportar CSV</button>
          <button className="secondary" onClick={handleReset}>Reset</button>
        </div>
      </section>

      <section style={{height:12}}></section>

      <section className="card" aria-labelledby="form-title">
        <div style={{display:'flex',justifyContent:'space-between',alignItems:'center'}}>
          <strong id="form-title">Adicionar / Editar Produto</strong>
          <div className="muted">Campos principais extraídos de `produtos`</div>
        </div>

        <ProductForm categories={categories} onSave={handleSave} />
      </section>

      <section style={{height:12}}></section>

      <section className="card">
        <strong>Lista de Produtos</strong>
        <ProductTable products={filtered} categories={categories} onEdit={prod=>{/* open in form by client if needed */}} onDelete={handleDelete} />
      </section>
    </div>
  )
}