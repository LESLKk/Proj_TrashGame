randomize();
level = 6;

var _dados = create_grid(level);
grid     = _dados.grid;
grid_ids = _dados.ids;
lista    = _dados.lista;

// É essa linha que estava faltando (ou com o nome diferente):
ports = detect_ports(grid, grid_ids, lista);