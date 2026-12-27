import json
import os
import stat
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "plugins/workbench/hooks/evolve-check.sh"


class EvolveCheckTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        base = Path(self.tmp.name)
        self.project = base / "project"
        self.project.mkdir()
        self.state = base / "state"
        self.state.mkdir()

    def run_script(self, *args, project=None):
        env = dict(os.environ)
        env["CLAUDE_PROJECT_DIR"] = str(project or self.project)
        env["WORKBENCH_STATE_DIR"] = str(self.state)
        env.pop("CLAUDE_HOOK_EVENT", None)
        result = subprocess.run(
            ["sh", str(SCRIPT), *args],
            env=env,
            capture_output=True,
            text=True,
            timeout=10,
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        return result.stdout

    def test_first_check_is_silent_baseline(self):
        self.assertEqual(self.run_script("check", "SessionStart"), "")

    def test_new_tool_signal_gives_valid_json_tip(self):
        self.run_script("check", "SessionStart")
        (self.project / "cdk.json").write_text("{}")
        out = self.run_script("check", "SessionStart")
        data = json.loads(out)
        hook = data["hookSpecificOutput"]
        self.assertEqual(hook["hookEventName"], "SessionStart")
        self.assertIn("AWS", hook["additionalContext"])
        self.assertIn("add:aws", hook["additionalContext"])

    def test_dismiss_then_snapshot_stays_silent(self):
        self.run_script("check", "SessionStart")
        (self.project / "cdk.json").write_text("{}")
        self.assertNotEqual(self.run_script("check", "SessionStart"), "")
        self.assertEqual(self.run_script("dismiss", "add:aws").strip(), "Dismissed")
        self.assertEqual(self.run_script("check", "SessionStart"), "")
        self.assertEqual(self.run_script("snapshot").strip(), "Snapshot saved")
        self.assertEqual(self.run_script("check", "SessionStart"), "")

    def test_quiet_if_same_suppresses_repeat_tip(self):
        self.run_script("check", "SessionStart")
        (self.project / "Dockerfile").write_text("FROM scratch\n")
        first = self.run_script("check", "PostToolUse", "--quiet-if-same")
        self.assertEqual(json.loads(first)["hookSpecificOutput"]["hookEventName"], "PostToolUse")
        self.assertEqual(self.run_script("check", "PostToolUse", "--quiet-if-same"), "")

    def test_exits_zero_when_project_missing_or_unreadable(self):
        self.run_script("check", "SessionStart", project=self.project / "missing")
        locked = self.project / "locked"
        locked.mkdir()
        locked.chmod(0)
        try:
            self.run_script("check", "SessionStart", project=locked)
        finally:
            locked.chmod(stat.S_IRWXU)


if __name__ == "__main__":
    unittest.main()
