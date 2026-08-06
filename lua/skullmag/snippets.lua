local M = {}

local configured = false

function M.setup()
  if configured then
    return
  end
  configured = true

  local ls = require("luasnip")
  local s = ls.snippet
  local t = ls.text_node
  local i = ls.insert_node
  local rep = require("luasnip.extras").rep

  ls.add_snippets("dart", {
    s({ trig = "stless", name = "StatelessWidget", dscr = "Create a Flutter StatelessWidget" }, {
      t("class "),
      i(1, "MyWidget"),
      t({ " extends StatelessWidget {", "  const " }),
      rep(1),
      t({ "({super.key});", "", "  @override", "  Widget build(BuildContext context) {", "    return const " }),
      i(2, "Placeholder()"),
      t({ ";", "  }", "}" }),
    }),
    s({ trig = "stful", name = "StatefulWidget", dscr = "Create a Flutter StatefulWidget" }, {
      t("class "),
      i(1, "MyWidget"),
      t({ " extends StatefulWidget {", "  const " }),
      rep(1),
      t({ "({super.key});", "", "  @override", "  State<" }),
      rep(1),
      t({ "> createState() => _" }),
      rep(1),
      t({ "State();", "}", "", "class _" }),
      rep(1),
      t({ "State extends State<" }),
      rep(1),
      t({ "> {", "  @override", "  Widget build(BuildContext context) {", "    return const " }),
      i(2, "Placeholder()"),
      t({ ";", "  }", "}" }),
    }),
    s({ trig = "testw", name = "Flutter widget test", dscr = "Create a testWidgets block" }, {
      t("testWidgets('"),
      i(1, "renders correctly"),
      t({ "', (tester) async {", "  " }),
      i(0),
      t({ "", "});" }),
    }),
    s({ trig = "scaffold", name = "Scaffold", dscr = "Create a Flutter Scaffold" }, {
      t({ "Scaffold(", "  appBar: AppBar(" }),
      t({ "", "    title: const Text('" }),
      i(1, "Title"),
      t({ "'),", "  ),", "  body: const " }),
      i(2, "Placeholder()"),
      t({ ",", ")" }),
    }),
    s({ trig = "futureb", name = "FutureBuilder", dscr = "Create a FutureBuilder" }, {
      t("FutureBuilder<"),
      i(1, "Result"),
      t({ ">(", "  future: " }),
      i(2, "future"),
      t({ ",", "  builder: (context, snapshot) {", "    if (snapshot.hasError) {", "      return Text('Error: " }),
      rep(1),
      t({ "');", "    }", "    if (!snapshot.hasData) {", "      return const CircularProgressIndicator();", "    }", "    return " }),
      i(3, "Text('Ready')"),
      t({ ";", "  },", ")" }),
    }),
  }, { key = "skullmag_flutter_snippets" })
end

return M
