Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124C8606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 13:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BwcO88ek;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=GpoF++sB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F27540A61;
	Fri,  1 Jan 2027 13:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWDj49fqOFFK; Fri,  1 Jan 2027 13:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BC873407B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798809910;
	b=qrjyO0oKtuos6ci6qTdAAPrYuCp/SMolMzBwRqYLZengoWsdawcjK+HHO5FL4o97E/w+
	 nOmirNywd5gy3PM+SCYZNo5HZJzUruYX5m4uNRjNlZnstsLPKtVOXmskFtDnVyUJfZoLC
	 65lomP428DYXfgXjmcaa7JGElEdSTd+c17gy4sC/r9qZyc3rFzYqqRXsNLGjwaBPqQnVf
	 Ydvx2EGrWsSSvOhph6lZk5nCisAPpD/28er4Lo/kJc99VIKiwnzFRxjSVKV2s0ePH/F2l
	 LniaLNhJFGsw1PonMNPV4NFVYZN1iXwzyBliGAKq1YXMLs9RZ47DqKwNwjfggZI6tSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798809910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+Sv0Qf1mJ2Cnw1HHdZTrqlVJ4/da9E5KYHAWWgbJ5Dg=;
	b=nwd616iGc+NuOxJnsVoh+kVWieXa1m6Btriv12Xukbzm7e2gSuB2y774WOgNe9KPqaKE
	 brXJVOXJZYid9g0UPGW3eMvFTcYky+VKGGbqqo+gHNQJ0mDLmKexEXe+HtEu8WKHnn0qQ
	 mzToCtcqHpEVCZJuDVHfmaX0HfwMa1WnqPsXZf4hJCT7r73rb8zEem2hNYHGqQWxWJQlI
	 EbJbRhoAaL9aw1FAu5kEk/l+9EN98Qffcz1TQvLF1ZvPdAFITThHQvXsIIms5gxNV+pkP
	 nGpUIKW1//Nyu7/wqr1wp0ee1Y+UVkNsFHj2hNmIfAT64iUtxn33og8Y6cpuLwl0RAg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=naver.com;
	dkim=pass header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=GpoF++sB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798809910;
	bh=+Sv0Qf1mJ2Cnw1HHdZTrqlVJ4/da9E5KYHAWWgbJ5Dg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BwcO88ekXnZfk7xtiMaL17wfLryCNN5aV92ysVvIVfH62FSh+ihLOjWJrPV31MU3J
	 J8428XNb9MZjVy8N8jT2jD9ccjKFFR+43ourBeitX4OklbwGAtQjtwOOgQmjW5V8bV
	 K1P4f9lKsPxaPp49HyzkOy4pkIun7/PArUPGhIZIJCKnOJx6FVsgH+YIJZRQdsifKK
	 RzvFswuutNRofKNHr55vvLv2jOMwPoEO3s+ZKWE1l0733BM0iBL4+DWFm1q53L7bcL
	 E9MX+Sh6Eup90p7p5X/iIHVT3SJhGmIQ8Y+zmw1joAXzY0MUBA6lFrcisHEE64FwrO
	 i9HUeAA+x9UmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC873407B3;
	Fri,  1 Jan 2027 13:25:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA93ED2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:25:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AFBDB4063E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8Mz6nhUM0kw for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 13:25:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 617BE40682
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=114.111.35.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.28;
 helo=cvsmtppost09.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=GpoF++sB
Received: from cvsmtppost09.nm.naver.com (cvsmtppost09.nm.naver.com
 [114.111.35.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 617BE40682
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:25:06 +0000 (UTC)
Received: from nv1m-hmac-real-32 ([10.174.201.121])
 by cvsmtppost09.nm.naver.com with ESMTP id Spy08ULhS36nSY9v2Dojfg
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 13:25:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798809905; bh=y7XzGAJNku/iwTgrA8YNQnVSFd1J39rJ/axMsb07rbU=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=GpoF++sBulL9m+xzphO+fKX0hgD7AwrE1iw9BSnqVmrwMlCMr+RE7IW2/QGLHCvC6
 xEYEWE84c1cWO4K3O0yFLTRtbx+8tEsSLj7xpdISPHiER2rS1PDM+NPKDfIyP0qthR
 SR2xHcOPn+xwbkkLCTcqQz+tMh7cLDztBpZc4bzXsj+v3uX7jqsOuP0bRTCQZ6NLSl
 lasSuLGrSUk9hUKNKxHF62eUQbboQrfM2ig6k+H0Of7CXDw7uyZFjsAJz9LXqWiRFP
 USzip9gzwCgbbSUd7N3SAJnbHUX+ySWkmoYtFJ3F4bCFJsSh3mQ/X/kAf60GsZaGY/
 4lYe2c+l54BtQ==
X-Session-ID: YBSJnKAWRUadSRpfGVNo0g
X-Works-Send-Opt: 4qFNWNkvjHwvb4enW4e0bqb/aBmmjAFYKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: IdYmaA2lFqJZ+Hm9KAvl+6E=
Received: from Linux ([125.132.232.68])
 by cvnsmtp002.nm.naver.com with ESMTP id YBSJnKAWRUadSRpfGVNo0g
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 13:25:05 -0000
From: Cherniaev Andrei <dungeonlords789@naver.com>
To: buildroot@buildroot.org
Cc: adam.duskett@amarulasolutions.com,
	angelo.compagnucci@gmail.com
Date: Fri,  1 Jan 2027 22:25:04 +0900
Message-ID: <20270101132504.1529335-1-dungeonlords789@naver.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022635.3586265-1-dungeonlords789@naver.com>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] board/mender: switch to edk2 from buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The readme.txt asks the user to find an OVMF firmware to run the image in  QEMU. Build it with Buildroot instead, as qemu_x86_64_efi_defconfig  does.
---
Tested on the host machine
```
a@Linux:~/buildroot/output/images$ lsb_release -ds
Ubuntu 26.04.1 LTS
a@Linux:~/buildroot/output/images$ qemu-system-x86_64 --version
QEMU emulator version 10.2.1 (Debian 1:10.2.1+ds-1ubuntu3.4)
Copyright (c) 2003-2025 Fabrice Bellard and the QEMU Project developers
```
Prepare for the test. Install the virtual environment package (if not already present)
```
sudo apt update && sudo apt install -y python3-venv python3-pip
```
Create and activate a virtual environment
```
python3 -m venv myenv
source myenv/bin/activate
```
Install pexpect via pip
```
pip install pexpect
```
To test the script was created
```
(myenv) a@Linux:~/buildroot$ cat << 'EOF' > test_qemu.py
import pexpect
import sys

qemu_args = [
    "-M", "pc",
    "-bios", "output/images/OVMF.fd",
    "-drive", "file=output/images/disk.img,if=virtio,format=raw",
    "-net", "nic,model=virtio",
    "-net", "user",
    "-serial", "stdio",
    "-display", "none"
]

child = pexpect.spawn("qemu-system-x86_64", args=qemu_args, timeout=60, encoding="utf-8")

# Uncomment the line below to watch the UEFI & kernel boot logs live:
# child.logfile = sys.stdout

try:
    # Wait for Buildroot login prompt
    child.expect("buildroot login:")
    child.sendline("root")

    # Wait for root shell prompt (Buildroot default root has no password)
    child.expect(r"# ")

    # Run uname -a
    child.sendline("uname -a")
    child.expect(r"# ")

    # Extract and print the output
    output_lines = child.before.strip().splitlines()
    uname_result = output_lines[-1] if output_lines else ""
    print(f"\nCaptured output:\n{uname_result}\n")

    # Cleanly shut down the guest
    child.sendline("poweroff")
    child.expect(pexpect.EOF)

except pexpect.EOF:
    print("\n--- QEMU exited unexpectedly! Output before exit: ---")
    print(child.before)
except pexpect.TIMEOUT:
    print("\n--- Timed out waiting for prompt! Last output seen: ---")
    print(child.before)
EOF
```
Run the script while your virtual environment is still active
```
python test_qemu.py
```
The result of the test
```
(myenv) a@Linux:~/mystorage/buildroot_qemu/buildroot$ python3 test_qemu.py

Captured output:
Linux buildroot 6.18.59 #1 SMP PREEMPT_DYNAMIC Tue Dec 15 02:13:25 KST 2026 x86_64 GNU/Linux
```
It means the qemu can boot the image.

Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>
---
 board/mender/x86_64/readme.txt      | 8 +++-----
 configs/mender_x86_64_efi_defconfig | 1 +
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/board/mender/x86_64/readme.txt b/board/mender/x86_64/readme.txt
index 01cf4077b7..eb6a288c2d 100644
--- a/board/mender/x86_64/readme.txt
+++ b/board/mender/x86_64/readme.txt
@@ -36,15 +36,13 @@ Run the emulation with:
 
 qemu-system-x86_64 \
     -M pc \
+    -bios output/images/OVMF.fd \
     -drive file=output/images/disk.img,if=virtio,format=raw \
     -net nic,model=virtio \
     -net user \
-    -serial stdio \
-    -bios </path/to/OVMF_CODE.fd>
+    -serial stdio
 
-Note that </path/to/OVMF.fd> needs to point to a valid x86_64 UEFI
-firmware image for qemu. It may be provided by your distribution as an
-edk2 or OVMF package, in a path such as /usr/share/edk2/ovmf/OVMF_CODE.fd.
+Where OVMF.fd is the UEFI firmware for QEMU, built by Buildroot.
 
 Optional arguments:
  - -enable-kvm to speed up qemu. This requires a loaded kvm module on the host
diff --git a/configs/mender_x86_64_efi_defconfig b/configs/mender_x86_64_efi_defconfig
index 9cd68e5f62..7a3796768c 100644
--- a/configs/mender_x86_64_efi_defconfig
+++ b/configs/mender_x86_64_efi_defconfig
@@ -43,6 +43,7 @@ BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
 # BR2_TARGET_ROOTFS_TAR is not set
+BR2_TARGET_EDK2=y
 BR2_TARGET_GRUB2=y
 BR2_TARGET_GRUB2_X86_64_EFI=y
 BR2_TARGET_GRUB2_BUILTIN_MODULES_EFI="boot linux ext2 fat squash4 part_msdos part_gpt normal efi_gop loadenv hashsum echo halt gcry_sha256 test regexp sleep"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
