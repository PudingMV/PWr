#include <bits/stdc++.h>
using namespace std;

vector<int> computePi(const string& p) {
    int m = (int)p.size();
    vector<int> pi(m, 0);
    int k = 0;
    for (int q = 1; q < m; q++) {
        while (k > 0 && p[k] != p[q])
            k = pi[k - 1];
        if (p[k] == p[q])
            k++;
        pi[q] = k;
    }
    return pi;
}

void kmpSearch(const string& text, const string& pat) {
    int n = (int)text.size(), m = (int)pat.size();
    if (m == 0) return;
    vector<int> pi = computePi(pat);
    int q = 0;
    for (int i = 0; i < n; i++) {
        while (q > 0 && pat[q] != text[i])
            q = pi[q - 1];
        if (pat[q] == text[i])
            q++;
        if (q == m) {
            int start0 = i - m + 1;
            cout << "Wzorzec wystepuje z przesunieciem " << (start0 + 1) << '\n';
            q = pi[q - 1];
        }
    }
}

string readFile(const string& path) {
    ifstream in(path, ios::binary);
    stringstream ss;
    ss << in.rdbuf();
    return ss.str();
}

int main(int argc, char* argv[]) {
    if (argc != 3) {
        cout << "Uzycie: kmpSearch <wzorzec> <plik>\n";
        return 1;
    }
    string P = argv[1];
    string T = readFile(argv[2]);
    kmpSearch(T, P);
    return 0;
}