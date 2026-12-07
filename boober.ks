# boober.ks
# Boober: a Fedora Xfce remix

%include /home/mehdi/fedora-kickstarts/fedora-live-xfce.ks

# Fedora's Xfce default (6 GB) is too small for us
part / --size 10240

repo --name=boober-local --baseurl=file:///home/mehdi/boober/repo
repo --name=boober-local --baseurl=file:///home/mehdi/boober/repo
%packages
# Tools for the later layers (detection, containers, bot)
audit
python3-pip
git
curl
bpftool

# Branding: swap Fedora's logos for neutral ones
-fedora-logos
boober-logos
%end

%post
# --- Branding: turn the Fedora identity into Boober ---

# Identity file. sed edits the existing lines, so VERSION_ID and PLATFORM_ID
# stay as Fedora set them and package tools keep working.
sed -i --follow-symlinks \
  -e 's/^NAME=.*/NAME="Boober"/' \
  -e 's/^PRETTY_NAME=.*/PRETTY_NAME="Boober 0.1"/' \
  -e 's/^ID=.*/ID=boober\nID_LIKE=fedora/' \
  -e 's/^VERSION=.*/VERSION="0.1 (Xfce)"/' \
  -e '/^\(LOGO\|CPE_NAME\|DEFAULT_HOSTNAME\|HOME_URL\|DOCUMENTATION_URL\|SUPPORT_URL\|BUG_REPORT_URL\|REDHAT_.*\|SUPPORT_END\)=/d' \
  /etc/os-release

# Older release files some tools still read (they are all links to one file)
for f in /etc/fedora-release /etc/system-release /etc/redhat-release; do
  echo "Boober release 0.1" > "$f"
done

# Welcome message
cat > /etc/motd << 'EOF'
Welcome to Boober
EOF

# Installer sidebar: show the Boober logo
cat >> /usr/share/anaconda/anaconda-gtk.css << 'EOF'

/* Boober branding */
.logo {
    background-image: url('/usr/share/anaconda/pixmaps/sidebar-logo.png');
    background-position: 50% 20px;
    background-repeat: no-repeat;
    background-color: transparent;
}
EOF
%end

%post
cat >> /usr/share/anaconda/anaconda-gtk.css << 'EOF'

/* Boober branding, product logo layer */
.product-logo {
    background-image: url('/usr/share/anaconda/pixmaps/sidebar-logo.png');
    background-position: 50% 20px;
    background-repeat: no-repeat;
    background-color: transparent;
}
EOF
%end
