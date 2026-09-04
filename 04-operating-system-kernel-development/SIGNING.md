# Loading modules with Secure Boot enabled

If `insmod` fails with:

    Loading of unsigned module is rejected
    Key was rejected by service

Secure Boot is blocking unsigned modules. You need your own signing key,
trusted by your firmware. One-time setup per machine; survives kernel
upgrades.

## Do you need this?

    mokutil --sb-state

If it says "SecureBoot disabled", stop here - unsigned modules load fine.

## Prerequisites

    sudo apt install mokutil openssl build-essential
    sudo apt install linux-headers-$(uname -r)

## 1. Create the key

    mkdir -p ~/mok-keys && chmod 700 ~/mok-keys && cd ~/mok-keys

    openssl req -new -x509 -utf8 -sha256 -days 3650 -batch -nodes \
      -subj "/CN=Local Kernel Module Signing Key/" \
      -addext "extendedKeyUsage=codeSigning" \
      -outform DER -out MOK.der -keyout MOK.priv

    chmod 600 MOK.priv

Both files are required: MOK.priv signs, MOK.der is what you enroll.

## 2. Queue it for enrollment

    sudo mokutil --import MOK.der

Asks for a password twice. It is used once at the next boot, then never
again. Use lowercase letters and digits only, e.g. kernel2026 - the
enrollment screen runs before your keyboard layout loads, so symbols may
not type as expected.

## 3. Reboot and enroll

    sudo reboot

A blue screen appears. Choose in order:

    Enroll MOK  ->  Continue  ->  Yes  ->  (type password)  ->  Reboot

The password does not echo as you type. If the machine boots straight to
your desktop you missed the ~10 second window; run sudo reboot and retry.
Needs a physical keyboard, does not work over SSH.

## 4. Verify

    mokutil --test-key ~/mok-keys/MOK.der

Should say "is already enrolled". A kernel trusted keyring warning beside
it is harmless.

## 5. Build and load

From any module directory:

    make
    sudo insmod <module>.ko
    dmesg | tail
    sudo rmmod <module>

`make` prints "SIGN <module>.ko" and prompts for your sudo password,
because sign-file reads the private key and rewrites the built module.

With no key it prints "SKIP signing" and still builds - the module just
will not load while Secure Boot is on.

Rebuilding strips the signature, so the Makefile re-signs every time.

## Configuration

Default hash is sha512. Check what your kernel expects:

    grep CONFIG_MODULE_SIG_HASH /boot/config-$(uname -r)

    make HASH=sha256                  # different hash
    make MOK_DIR=/path/to/keys        # keys elsewhere

## Keys

Kept in ~/mok-keys/, outside this repository and gitignored. MOK.priv has
no passphrase so signing runs without prompting for it. Keep it chmod 600
and off shared machines - anyone holding it can sign modules your kernel
will trust.

## Troubleshooting

Key was rejected by service
  The key is not enrolled. Recheck step 4.

Worked before, fails after a rebuild
  Rebuilding stripped the signature. Run make again.

invalid module format
  Built against a different kernel than the running one.
  Run make clean && make.

sign-file: not found
  sudo apt install --reinstall linux-headers-$(uname -r)

Operation not permitted on insmod or rmmod
  Use sudo.

Loads, but dmesg says tainting kernel
  Normal for out-of-tree modules. The load succeeded.
