"""Extract the WW*D skill body from bootstrap's README."""
import re
import sys

readme = sys.stdin.read()
heading = "### WW*D Advisory Family"
sections = re.findall(r"^" + re.escape(heading) + r"\n.*?(?=^#{1,3} |\Z)", readme, re.M | re.S)
if len(sections) != 1:
    sys.exit("Expected exactly one WW*D Advisory Family section")

body = sections[0].rstrip("\n")
missing = r", and\s+`analytics-verify` gates any figure that leaves in a deliverable\."
body = re.sub(missing, ".", body)
if set(re.findall(r"`([a-z][a-z0-9-]*)`", body)) != {"wwed", "wwpd", "wwdd"}:
    sys.exit("The family guide changed its skill list. Check the pack before syncing.")
print(body)
