#include <bits/stdc++.h>
using namespace std;

vector <vector<int>> readDirectedGraph(int n, int m)
{
    vector <vector<int>> graph(n+1);

    for(int i=0; i < m; i++)
    {
        int u, v;
        cin >> u >> v;
        graph[u].push_back(v);
    }
    return graph;
}

vector <vector<int>> readUndirectedGraph(int n, int m)
{
    vector <vector<int>> graph(n+1);
    for(int i=0; i < m; i++)
    {
        int u, v;
        cin >> u >> v;
        graph[u].push_back(v);
        graph[v].push_back(u);
    }
    return graph;
}
vector <vector<int>> readGraph()
{
    char type;
    cin >> type;
    if(type != 'D' && type != 'U')
    {
        cerr << "Wrong type of graph!" << endl;
        exit(1);
    }

    int n, m;
    cin >> n >> m;

    if(type == 'D')
    {
        return readDirectedGraph(n, m);
    }
    else
    {
        return readUndirectedGraph(n, m);
    }

}
void DFS(vector <vector<int>> &graph, int v, vector <bool> &visited, vector <int> &order, vector <pair<int, int>>* tree)
{
    visited[v] = true;
    order.push_back(v);
    for(int i=0; i < graph[v].size(); i++)
    {
        int u = graph[v][i];
        if(!visited[u])
        {
            if (tree) 
            {
                tree->push_back({v, u});
            }
            DFS(graph, u, visited, order, tree);
        }
    }
}
void BFS(vector <vector<int>> &graph, int v, vector <bool> &visited, vector <int> &order, vector <pair<int, int>>* tree)
{
    queue <int> q;
    q.push(v);
    visited[v] = true;
    order.push_back(v);
    while(!q.empty())
    {
        int v = q.front();
        q.pop();
        for(int i=0; i < graph[v].size(); i++)
        {
            int u = graph[v][i];
            if(!visited[u])
            {
                if (tree) 
                {
                    tree->push_back({v, u});
                }
                visited[u] = true;
                order.push_back(u);
                q.push(u);
            }
        }
    }
}
void runDFS(vector<vector<int>>& graph, vector<int>& order,
    vector<pair<int, int>>* tree)
{
vector<bool> visited(graph.size(), false);
for (int i = 1; i < (int)graph.size(); i++) {
if (!visited[i])
    DFS(graph, i, visited, order, tree);
}
}

void runBFS(vector<vector<int>>& graph, vector<int>& order,
    vector<pair<int, int>>* tree)
{
vector<bool> visited(graph.size(), false);
for (int i = 1; i < (int)graph.size(); i++) {
if (!visited[i])
    BFS(graph, i, visited, order, tree);
}
}
int main(int argc, char* argv[])
{
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    if (argc < 2) {
        cout << "Usage: " << argv[0] << " DFS|BFS [tree]\n";
        cout << "  tree  - optional: print DFS/BFS tree edges (parent child)\n";
        return 1;
    }

    string mode = argv[1];
    bool printTree = (argc >= 3 && string(argv[2]) == "tree");

    if (mode != "DFS" && mode != "BFS") {
        cout << "First argument must be DFS or BFS\n";
        return 1;
    }

    vector<vector<int>> graph = readGraph();

    vector<int> order;
    vector<pair<int, int>> tree;
    vector<pair<int, int>>* treePtr = printTree ? &tree : nullptr;

    auto t0 = chrono::steady_clock::now();

    if (mode == "DFS")
        runDFS(graph, order, treePtr);
    else
        runBFS(graph, order, treePtr);

    auto t1 = chrono::steady_clock::now();
    auto ms = chrono::duration_cast<chrono::milliseconds>(t1 - t0).count();

    cout << "Order: ";
    for (int v : order)
        cout << v << ' ';
    cout << '\n';

    if (printTree) {
        cout << "Tree:\n";
        for (const auto& e : tree)
            cout << e.first << ' ' << e.second << '\n';
    }

    cout << "Time: " << ms << " ms\n";
    return 0;
}