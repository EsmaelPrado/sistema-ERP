// Dashboard Controller
class DashboardController {
    constructor() {
        this.initializeStats();
        this.initializeCharts();
        this.loadData();
    }

    async loadData() {
        try {
            // Simulando carregamento de dados
            const stats = {
                totalProdutos: produtos.length,
                estoqueBaixo: produtos.filter(p => p.prod_stock <= p.prod_stockminimo).length,
                semEstoque: produtos.filter(p => p.prod_stock === 0).length,
                valorTotal: produtos.reduce((total, p) => total + (p.prod_stock * p.prod_venda), 0)
            };

            this.updateStats(stats);
            this.updateMovimentacoes();
            this.updateProdutosCriticos();
        } catch (error) {
            console.error('Erro ao carregar dados:', error);
            // Implementar tratamento de erro
        }
    }

    updateStats(stats) {
        document.getElementById('totalProdutos').textContent = stats.totalProdutos;
        document.getElementById('estoqueBaixo').textContent = stats.estoqueBaixo;
        document.getElementById('semEstoque').textContent = stats.semEstoque;
        document.getElementById('valorTotal').textContent = 
            new Intl.NumberFormat('pt-AO', { 
                style: 'currency', 
                currency: 'AOA' 
            }).format(stats.valorTotal);
    }

    updateMovimentacoes() {
        const tbody = document.getElementById('ultimasMovimentacoes');
        // Simular últimas movimentações
        const movimentacoes = [
            { data: '2023-10-27', produto: 'Pendrive Kingston 8GB', tipo: 'Entrada', quantidade: 50 },
            { data: '2023-10-26', produto: 'iPhone 8 Plus', tipo: 'Saída', quantidade: 2 },
            { data: '2023-10-26', produto: 'Teclado Genius', tipo: 'Entrada', quantidade: 10 }
        ];

        tbody.innerHTML = movimentacoes.map(m => `
            <tr>
                <td>${new Date(m.data).toLocaleDateString('pt-BR')}</td>
                <td>${m.produto}</td>
                <td><span class="badge ${m.tipo === 'Entrada' ? 'success' : 'danger'}">${m.tipo}</span></td>
                <td>${m.quantidade}</td>
            </tr>
        `).join('');
    }

    updateProdutosCriticos() {
        const tbody = document.getElementById('produtosCriticos');
        const produtosCriticos = produtos
            .filter(p => p.prod_stock <= p.prod_stockminimo)
            .sort((a, b) => a.prod_stock - b.prod_stock);

        tbody.innerHTML = produtosCriticos.map(p => `
            <tr>
                <td>${p.prod_nome}</td>
                <td>${p.prod_stock}</td>
                <td>${p.prod_stockminimo}</td>
                <td>
                    <span class="badge ${p.prod_stock === 0 ? 'danger' : 'warning'}">
                        ${p.prod_stock === 0 ? 'Sem Estoque' : 'Estoque Baixo'}
                    </span>
                </td>
            </tr>
        `).join('');
    }

    initializeStats() {
        // Implementar animações de números se necessário
    }

    initializeCharts() {
        // Implementar gráficos se necessário
    }
}

// Inicialização
document.addEventListener('DOMContentLoaded', () => {
    const dashboard = new DashboardController();
});