// Configurações
const CONFIG = {
  itemsPerPage: 10,
  notificationDuration: 3000,
  cacheKey: 'erp_products_cache'
};

// Cache local
class LocalCache {
  static set(key, data, expirationMinutes = 30) {
    const item = {
      data,
      timestamp: new Date().getTime(),
      expirationMinutes
    };
    localStorage.setItem(key, JSON.stringify(item));
  }

  static get(key) {
    const item = localStorage.getItem(key);
    if (!item) return null;

    const parsedItem = JSON.parse(item);
    const now = new Date().getTime();
    const expirationTime = parsedItem.timestamp + (parsedItem.expirationMinutes * 60 * 1000);

    if (now > expirationTime) {
      localStorage.removeItem(key);
      return null;
    }

    return parsedItem.data;
  }
}

// Sistema de notificações
class NotificationSystem {
  constructor() {
    this.container = document.createElement('div');
    this.container.className = 'notifications';
    document.body.appendChild(this.container);
  }

  show(message, type = 'success') {
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.textContent = message;
    this.container.appendChild(notification);

    setTimeout(() => {
      notification.remove();
    }, CONFIG.notificationDuration);
  }
}

// Gerenciador de Estado
class StateManager {
  constructor(initialState = []) {
    this.state = initialState;
    this.subscribers = [];
    this.currentPage = 1;
    this.sortField = null;
    this.sortDirection = 'asc';
    this.filters = {};
  }

  setState(newState) {
    this.state = newState;
    this.notifySubscribers();
    LocalCache.set(CONFIG.cacheKey, newState);
  }

  subscribe(callback) {
    this.subscribers.push(callback);
  }

  notifySubscribers() {
    this.subscribers.forEach(callback => callback(this.getFilteredAndSortedData()));
  }

  setSort(field) {
    if (this.sortField === field) {
      this.sortDirection = this.sortDirection === 'asc' ? 'desc' : 'asc';
    } else {
      this.sortField = field;
      this.sortDirection = 'asc';
    }
    this.notifySubscribers();
  }

  setFilter(field, value) {
    this.filters[field] = value;
    this.currentPage = 1;
    this.notifySubscribers();
  }

  getFilteredAndSortedData() {
    let data = [...this.state];

    // Aplicar filtros
    Object.entries(this.filters).forEach(([field, value]) => {
      if (value) {
        data = data.filter(item => 
          String(item[field]).toLowerCase().includes(String(value).toLowerCase())
        );
      }
    });

    // Aplicar ordenação
    if (this.sortField) {
      data.sort((a, b) => {
        let comparison = 0;
        if (a[this.sortField] > b[this.sortField]) comparison = 1;
        if (a[this.sortField] < b[this.sortField]) comparison = -1;
        return this.sortDirection === 'asc' ? comparison : -comparison;
      });
    }

    return {
      data: data.slice((this.currentPage - 1) * CONFIG.itemsPerPage, this.currentPage * CONFIG.itemsPerPage),
      total: data.length
    };
  }

  setPage(page) {
    this.currentPage = page;
    this.notifySubscribers();
  }
}

// UI Components
class ProductTable {
  constructor(tableElement, stateManager, notifications) {
    this.tbody = tableElement.querySelector('tbody');
    this.stateManager = stateManager;
    this.notifications = notifications;
    this.setupTableHeader(tableElement.querySelector('thead'));
    this.setupPagination();
  }

  setupTableHeader(thead) {
    thead.querySelectorAll('th').forEach(th => {
      const field = th.dataset.field;
      if (field) {
        th.style.cursor = 'pointer';
        th.addEventListener('click', () => this.stateManager.setSort(field));
      }
    });
  }

  setupPagination() {
    const pagination = document.createElement('div');
    pagination.className = 'pagination';
    this.tbody.parentElement.after(pagination);

    this.stateManager.subscribe(({data, total}) => {
      this.renderTable(data);
      this.renderPagination(pagination, total);
    });
  }

  renderTable(products) {
    this.tbody.innerHTML = '';
    products.forEach(p => {
      const tr = document.createElement('tr');
      tr.innerHTML = `
        <td>${p.prod_id}</td>
        <td>${this.escapeHtml(p.prod_codigo)}</td>
        <td>${this.escapeHtml(p.prod_nome)}</td>
        <td>${p.prod_stock}</td>
        <td>${p.prod_venda.toFixed(2)}</td>
        <td>${this.escapeHtml(this.getCategoryName(p.cat_codigo))}</td>
        <td>${this.escapeHtml(p.prod_garantia||'')}</td>
        <td class="actions">
          <button data-id="${p.prod_id}" class="edit">Editar</button>
          <button data-id="${p.prod_id}" class="del danger">Remover</button>
        </td>`;
      this.tbody.appendChild(tr);
    });
  }

  renderPagination(container, total) {
    const pages = Math.ceil(total / CONFIG.itemsPerPage);
    container.innerHTML = '';
    
    for (let i = 1; i <= pages; i++) {
      const button = document.createElement('button');
      button.textContent = i;
      if (i === this.stateManager.currentPage) button.className = 'active';
      button.addEventListener('click', () => this.stateManager.setPage(i));
      container.appendChild(button);
    }
  }

  escapeHtml(s) {
    if(!s) return '';
    return String(s).replace(/[&<>"']/g, ch => ({
      '&': '&amp;',
      '<': '&lt;',
      '>': '&gt;',
      '"': '&quot;',
      "'": '&#39;'
    })[ch]);
  }

  getCategoryName(id) {
    const c = categorias.find(x => x.cat_id == id);
    return c ? c.cat_nome : '';
  }
}

class ProductForm {
  constructor(formElement, stateManager, notifications) {
    this.form = formElement;
    this.stateManager = stateManager;
    this.notifications = notifications;
    this.setupForm();
  }

  setupForm() {
    this.inputs = {
      prod_id: document.getElementById('prod_id'),
      prod_codigo: document.getElementById('prod_codigo'),
      prod_nome: document.getElementById('prod_nome'),
      prod_stock: document.getElementById('prod_stock'),
      prod_venda: document.getElementById('prod_venda'),
      cat_codigo: document.getElementById('cat_codigo'),
      prod_garantia: document.getElementById('prod_garantia')
    };

    this.populateCategories();
    this.setupValidation();
    this.setupSubmit();
  }

  setupValidation() {
    Object.values(this.inputs).forEach(input => {
      if (input.hasAttribute('required')) {
        input.addEventListener('invalid', (e) => {
          e.preventDefault();
          this.notifications.show(`Por favor, preencha o campo ${input.placeholder}`, 'error');
        });
      }
    });
  }

  setupSubmit() {
    this.form.addEventListener('submit', e => {
      e.preventDefault();
      this.form.classList.add('loading');

      setTimeout(() => {
        this.saveProduct();
        this.form.classList.remove('loading');
      }, 500);
    });
  }

  saveProduct() {
    const id = this.inputs.prod_id.value;
    const newProduct = {
      prod_id: id ? Number(id) : null,
      prod_codigo: this.inputs.prod_codigo.value,
      prod_nome: this.inputs.prod_nome.value,
      prod_stock: Number(this.inputs.prod_stock.value),
      prod_venda: Number(this.inputs.prod_venda.value),
      cat_codigo: Number(this.inputs.cat_codigo.value) || null,
      prod_garantia: this.inputs.prod_garantia.value
    };

    let products = [...this.stateManager.state];
    
    if (id) {
      const idx = products.findIndex(x => x.prod_id == id);
      if (idx >= 0) {
        products[idx] = { ...products[idx], ...newProduct };
        this.notifications.show('Produto atualizado com sucesso!');
      }
    } else {
      const newId = Math.max(...products.map(p => p.prod_id), 0) + 1;
      products.push({ ...newProduct, prod_id: newId });
      this.notifications.show('Produto adicionado com sucesso!');
    }

    this.stateManager.setState(products);
    this.resetForm();
  }

  populateCategories() {
    categorias.forEach(c => {
      const opt = document.createElement('option');
      opt.value = c.cat_id;
      opt.textContent = c.cat_nome;
      this.inputs.cat_codigo.appendChild(opt);
    });
  }

  resetForm() {
    this.inputs.prod_id.value = '';
    this.form.reset();
  }

  loadProduct(product) {
    Object.entries(product).forEach(([key, value]) => {
      if (this.inputs[key]) {
        this.inputs[key].value = value || '';
      }
    });
  }
}

// Inicialização
document.addEventListener('DOMContentLoaded', () => {
  const notifications = new NotificationSystem();
  const cachedProducts = LocalCache.get(CONFIG.cacheKey) || produtos;
  const stateManager = new StateManager(cachedProducts);

  const table = new ProductTable(
    document.getElementById('productsTable'),
    stateManager,
    notifications
  );

  const form = new ProductForm(
    document.getElementById('productForm'),
    stateManager,
    notifications
  );

  // Setup search
  document.getElementById('search').addEventListener('input', e => {
    stateManager.setFilter('prod_nome', e.target.value);
  });

  // Setup export
  document.getElementById('exportBtn').addEventListener('click', () => {
    const { data } = stateManager.getFilteredAndSortedData();
    const cols = ['ID', 'Código', 'Nome', 'Stock', 'Preço', 'Categoria', 'Garantia'];
    const rows = data.map(p => [
      p.prod_id,
      p.prod_codigo,
      p.prod_nome,
      p.prod_stock,
      p.prod_venda.toFixed(2),
      table.getCategoryName(p.cat_codigo),
      p.prod_garantia || ''
    ]);

    const csv = [
      cols.join(','),
      ...rows.map(r => r.map(v => `"${String(v).replace(/"/g, '""')}"`).join(','))
    ].join('\n');

    const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'produtos.csv';
    document.body.appendChild(a);
    a.click();
    a.remove();
    URL.revokeObjectURL(url);

    notifications.show('Arquivo CSV exportado com sucesso!');
  });

  // Setup reset
  document.getElementById('resetBtn').addEventListener('click', () => {
    if (confirm('Deseja realmente resetar os dados?')) {
      stateManager.setState(produtos);
      form.resetForm();
      notifications.show('Dados resetados com sucesso!');
    }
  });

  // Setup edit/delete handlers
  document.getElementById('productsTable').addEventListener('click', e => {
    const id = e.target.dataset.id;
    if (!id) return;

    if (e.target.classList.contains('edit')) {
      const product = stateManager.state.find(x => x.prod_id == id);
      if (product) {
        form.loadProduct(product);
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    }

    if (e.target.classList.contains('del')) {
      if (confirm('Tem certeza que deseja remover este produto?')) {
        const products = stateManager.state.filter(x => x.prod_id != id);
        stateManager.setState(products);
        notifications.show('Produto removido com sucesso!');
      }
    }
  });

  // Setup cancel button
  document.getElementById('cancelEdit').addEventListener('click', e => {
    e.preventDefault();
    form.resetForm();
    notifications.show('Edição cancelada', 'error');
  });
});