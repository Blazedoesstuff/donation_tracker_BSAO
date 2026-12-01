
import sys
from pathlib import Path
from streamlit.web import cli as stcli

if getattr(sys, "frozen", False):
    app_path = Path(sys._MEIPASS) / "app.py"
else:
    app_path = Path(__file__).parent / "app.py"

if __name__ == "__main__":
    sys.argv = [
        "streamlit",
        "run",
        str(app_path),
        "--global.developmentMode=false"
    ]

    sys.exit(stcli.main())
