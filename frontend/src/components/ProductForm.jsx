import React, {useState} from 'react'

export default function ProductForm({categories, onSave}){
  const [form, setForm] = useState({prod_id:'',prod_codigo:'',prod_nome:'',prod_stock:0,prod_venda:0,cat_codigo:'',prod_garantia:''})

  function handleChange(e){
    const {id,value} = e.target
    setForm(f=>({...f,[id]: value}))
  }

  function handleSubmit(e){
    e.preventDefault()
    const payload = {...form, prod_stock: Number(form.prod_stock), prod_venda: Number(form.prod_venda), cat_codigo: form.cat_codigo ? Number(form.cat_codigo) : null}
    if(!payload.prod_codigo || !payload.prod_nome) return alert('Preencha os campos obrigatórios')
    onSave(payload)
    setForm({prod_id:'',prod_codigo:'',prod_nome:'',prod_stock:0,prod_venda:0,cat_codigo:'',prod_garantia:''})
  }

  return (
    <form id="productForm" onSubmit={handleSubmit} style={{marginTop:12}}>
      <input type="hidden" id="prod_id" value={form.prod_id} />
      <div style={{display:'flex',gap:8,flexWrap:'wrap',marginBottom:8}}>
        <input id="prod_codigo" value={form.prod_codigo} onChange={handleChange} placeholder="Código (ex: 0001)" required />
        <input id="prod_nome" value={form.prod_nome} onChange={handleChange} placeholder="Nome do produto" style={{flex:1}} required />
        <input id="prod_stock" value={form.prod_stock} onChange={handleChange} placeholder="Stock" type="number" min="0" style={{width:120}} />
        <input id="prod_venda" value={form.prod_venda} onChange={handleChange} placeholder="Preço (AKZ)" type="number" min="0" step="0.01" style={{width:140}} />
      </div>
      <div style={{display:'flex',gap:8,flexWrap:'wrap'}}>
        <select id="cat_codigo" value={form.cat_codigo} onChange={handleChange}>
          <option value="">— Selecionar Categoria —</option>
          {categories.map(c=> <option key={c.cat_id} value={c.cat_id}>{c.cat_nome}</option>)}
        </select>
        <input id="prod_garantia" value={form.prod_garantia} onChange={handleChange} placeholder="Garantia (ex: 2 Meses)" />
        <button type="submit">Salvar</button>
        <button type="button" onClick={()=>setForm({prod_id:'',prod_codigo:'',prod_nome:'',prod_stock:0,prod_venda:0,cat_codigo:'',prod_garantia:''})} className="secondary">Cancelar</button>
      </div>
    </form>
  )
}