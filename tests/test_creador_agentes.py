import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from src.creador_agentes import design_markdown, demo_answers, slugify, split_values


class CreadorAgentesTests(unittest.TestCase):
    def test_slugify(self):
        self.assertEqual(slugify("Agente creador de Agentes"), "agente-creador-de-agentes")

    def test_split_values(self):
        self.assertEqual(split_values("una, dos; tres"), ["una", "dos", "tres"])

    def test_design_includes_approval_gate(self):
        design = design_markdown(demo_answers())
        self.assertIn("pendiente de aprobación", design)
        self.assertIn("¿Apruebas este diseño", design)


if __name__ == "__main__":
    unittest.main()

