#!/usr/bin/env python3

import os
from rich.console import Console
from rich.panel import Panel

console = Console()


def main():
    """Main function."""
    app_name = os.getenv("APP_NAME", "Python Script Template")
    
    console.print(
        Panel(
            f"[bold cyan]{app_name}[/bold cyan]\n"
            f"Hello, World!",
            title="[bold]Welcome[/bold]",
            border_style="cyan"
        )
    )


if __name__ == "__main__":
    main()