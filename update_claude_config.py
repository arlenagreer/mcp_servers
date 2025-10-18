#!/usr/bin/env python3
"""
Update Claude Code MCP configuration to use dockerized containers.
This script updates ~/.claude.json to use the wrapper scripts for context7 and playwright.
"""

import json
import os
import shutil
from pathlib import Path

def main():
    config_path = Path.home() / '.claude.json'
    backup_path = Path.home() / '.claude.json.backup'

    print(f"📋 Updating Claude Code MCP configuration...")
    print(f"Config file: {config_path}")

    # Check if config file exists
    if not config_path.exists():
        print(f"❌ Error: Configuration file not found at {config_path}")
        return 1

    # Create backup
    print(f"💾 Creating backup at {backup_path}...")
    shutil.copy2(config_path, backup_path)
    print(f"✅ Backup created successfully")

    # Read configuration
    print(f"📖 Reading configuration...")
    try:
        with open(config_path, 'r') as f:
            config = json.load(f)
    except json.JSONDecodeError as e:
        print(f"❌ Error parsing JSON: {e}")
        return 1
    except Exception as e:
        print(f"❌ Error reading file: {e}")
        return 1

    # Check if mcpServers exists
    if 'mcpServers' not in config:
        print(f"⚠️  Warning: 'mcpServers' key not found in configuration")
        print(f"Creating mcpServers section...")
        config['mcpServers'] = {}

    # Update context7
    print(f"🔧 Updating context7 configuration...")
    config['mcpServers']['context7'] = {
        "type": "stdio",
        "command": "/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh",
        "args": [],
        "env": {}
    }

    # Update playwright
    print(f"🔧 Updating playwright configuration...")
    config['mcpServers']['playwright'] = {
        "type": "stdio",
        "command": "/Users/arlenagreer/Github_Projects/mcp_servers/playwright/mcp-wrapper.sh",
        "args": [],
        "env": {}
    }

    # Write updated configuration
    print(f"💾 Writing updated configuration...")
    try:
        with open(config_path, 'w') as f:
            json.dump(config, f, indent=2)
    except Exception as e:
        print(f"❌ Error writing file: {e}")
        print(f"Restoring backup...")
        shutil.copy2(backup_path, config_path)
        return 1

    print(f"\n✅ Configuration updated successfully!")
    print(f"\n📝 Next steps:")
    print(f"  1. Restart Claude Code")
    print(f"  2. Run /mcp command to verify connections")
    print(f"  3. Both context7 and playwright should show as 'connected' ✓")
    print(f"\n💡 Troubleshooting:")
    print(f"  - Check containers: docker ps | grep -E 'context7|playwright'")
    print(f"  - View logs: docker logs context7-mcp")
    print(f"  - Restore backup: cp ~/.claude.json.backup ~/.claude.json")

    return 0

if __name__ == '__main__':
    exit(main())
