#include <bits/stdc++.h>
using namespace std;

vector<vector<int>> buildDelta(const string& p) {
    int m = (int)p.size();
    const int SIG = 256;
    vector<vector<int>> delta(m + 1, vector<int>(SIG, 0));

    auto longestPrefixSuffix = [&](int q, char a) {
        string s = p.substr(0, q) + a;
        for (int k = m; k >= 0; k--) {
            if (k == 0)
                return 0;
            if ((int)s.size() >= k && p.compare(0, k, s, (int)s.size() - k, k) == 0)
                return k;
        }
        return 0;
    };

    for (int q = 0; q <= m; q++)
        for (int c = 0; c < SIG; c++)
            delta[q][c] = longestPrefixSuffix(q, (char)c);
    return delta;
}

void faSearch(const string& text, const string& pat) {
    int m = (int)pat.size();
    if (m == 0)
        return;
    auto delta = buildDelta(pat);
    int q = 0;
    for (int i = 0; i < (int)text.size(); i++) {
        unsigned char c = (unsigned char)text[i];
        q = delta[q][c];
        if (q == m) {
            int start0 = i - m + 1;
            cout << "Wzorzec wystepuje z przesunieciem " << (start0 + 1) << '\n';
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
        cerr << "Uzycie: FA <wzorzec> <plik>\n";
        return 1;
    }
    string P = argv[1];
    string T = readFile(argv[2]);
    faSearch(T, P);
    return 0;
}
