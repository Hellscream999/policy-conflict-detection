"""Fail-open propositional screening for a normalized conflict policy."""
import json


def contradiction(*required):
    """Return an explanation if Boolean propagation proves inconsistency.

    Treat comparisons as opaque atoms. A derived truth value follows from
    the input conjunction, and the same expression always has the same value.
    """
    nodes = {}
    facts = {}
    clauses = {}

    def key(expr):
        identity = json.dumps(expr, sort_keys=True, separators=(",", ":"))
        nodes.setdefault(identity, expr)
        return identity

    def require(identity, value):
        node = nodes[identity]
        if isinstance(node, bool):
            return {"expression": node, "required_value": value} if node != value else None
        if identity in facts:
            return {"expression": node, "required_values": [facts[identity], value]} if facts[identity] != value else None
        facts[identity] = value
        op = node["op"]
        if op == "not":
            return require(key(node["arg"]), not value)
        if op in ("and", "or"):
            children = tuple(dict.fromkeys(key(child) for child in node["args"]))
            if (op == "and") == value:
                for child in children:
                    conflict = require(child, value)
                    if conflict is not None:
                        return conflict
            else:
                clauses[identity] = (children, value)
        return None

    for expr in required:
        conflict = require(key(expr), True)
        if conflict is not None:
            return conflict

    while True:
        before = len(facts)
        for identity, (children, wanted) in list(clauses.items()):
            values = [nodes[child] if isinstance(nodes[child], bool) else facts.get(child)
                      for child in children]
            if wanted in values:
                continue
            unknown = [child for child, value in zip(children, values) if value is None]
            if not unknown:
                return {"expression": nodes[identity], "required_value": wanted,
                        "reason": "All children have the opposite value"}
            if len(unknown) == 1:
                conflict = require(unknown[0], wanted)
                if conflict is not None:
                    return conflict
        if len(facts) == before:
            return None
