import React from 'react'

export default function ProductTable({products, categories, onEdit, onDelete}){
  function getCategoryName(id){
    const c = categories.find(x=>x.cat_id===id)
    return c ? c.cat_nome : ''
  }

  return (
    <div style={{overflowX:'auto'}}>
      <table style={{width:'100%',borderCollapse:'collapse',marginTop:12}}>
        <thead>
          <tr>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>ID</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Código</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Nome</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Stock</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Preço (AKZ)</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Categoria</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Garantia</th>
            <th style={{padding:8,borderBottom:'1px solid #eee'}}>Ações</th>
          </tr>
        </thead>
        <tbody>
          {products.map(p=> (
            <tr key={p.prod_id}>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_id}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_codigo}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_nome}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_stock}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_venda.toFixed(2)}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{getCategoryName(p.cat_codigo)}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>{p.prod_garantia||''}</td>
              <td style={{padding:8,borderBottom:'1px solid #eee'}}>
                <button onClick={()=>onEdit && onEdit(p)} style={{marginRight:6}}>Editar</button>
                <button onClick={()=>onDelete && onDelete(p.prod_id)} className="danger">Remover</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  )
}