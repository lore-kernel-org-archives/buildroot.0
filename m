Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3383D606A6A3
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 02:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lEUKIQkj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=RiQ8kcH2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04B0C4062F;
	Tue, 15 Dec 2026 02:26:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8C_dfXsVg0B; Tue, 15 Dec 2026 02:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC63440627
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797301602;
	b=r6f7TayIJKMJuYv7e2pwccjsc8ahT/gpwbEku8I6INrqHW3Rtuk7v0mjtfoKa30wkjZN
	 +IDmweEuHX1A3k+foBMCgKO9HiuPLTG0YqxQxlgHapO2PK+3x1EIg2DM3MghX9hs5XgYx
	 zeSsWjA6X2FP5KdQKcN7UUAewucQdXYQIaYm10zeEPxQMfOC0RH2thlW5Ul3ZwU+1B0zZ
	 nU/L0ENSGRvc80KNvQyygw2uwOoZjN5lwN8f4c0PZBLiaLYIjy8E0S3ujXDgCutmLSp6V
	 cEsLZRb80C03VCGi/M6GVqE87Om5JBXyhIh/tcRjNpeRsU8cLLtK/3z2Rpa9dkWcwjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797301602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mhOefMaUOTATIIbuR90/dzOqlJ+TQF+u416XLHyZkvw=;
	b=jRO760tyunjLbDryYE9c+erJZvT44sdkpnjTI+ybP8qJxFqmV5h7O6AYXehsyRdzB/nn
	 5qDpgaM6A7catNaTobvenunED1qB+Uanxq03zK5sC+lFGBDB4QeT7A6Bgkkh7fjHFRe+X
	 3/Sl8hRj6sWiqfEJQCfC/x5NzqN7xGWmHNSK4QxwGH31epF0S7Ncp0/QimRNjbPfGMLMQ
	 eJ7e/gYQ+gg03BILIqIc7iJk7SJSDFzFzoSwu8dAl73RKNCBMzn4qy0xgdRksuAZU0OuD
	 +8JRVVGjbrQ7U1FH6yckhhb1yOFM0QAzBTLuP7kiv6ZxGo+51zSitjS448mple2gVmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797301602;
	bh=mhOefMaUOTATIIbuR90/dzOqlJ+TQF+u416XLHyZkvw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lEUKIQkjann5GT0HzePCMAphD6Rcf5MHmLPEh7DF6/5CQeCzbHJv//BtQDsB5q9Uk
	 NCteefUILCaEHp1kigyXk6eYyF1pThP4nEDdzeOStRxGBdsHFbZWn9aovejjLNFwqf
	 USWG0wXgXJ1qZKERN48sPaMPC7ErXIsQ3xNep7H8Dq3KDv3B/GOfVcExdwuw2n31Yd
	 8lK6KLCQqA4AUQm/vgOnVbBdPBRX9Tp4qJYberIL7lKs8bb9zb/1Q1ZYm23UtIA/8j
	 fJ/B4Sepm0qTgIiVm+Bq6zWQzjj8L9M0NX+9SOIjYB95K730zMBW+w0bqO8IL4npeE
	 Kc3Kaw0JRUIrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC63440627;
	Tue, 15 Dec 2026 02:26:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1834D7
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9764780886
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mSZBVeLCTBTi for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 02:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 184F48087C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=114.111.35.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.169;
 helo=cvsmtppost37.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=RiQ8kcH2
Received: from cvsmtppost37.nm.naver.com (cvsmtppost37.nm.naver.com
 [114.111.35.169])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 184F48087C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:26:38 +0000 (UTC)
Received: from nv1s-hmac-real-15 ([10.180.31.91])
 by cvsmtppost37.nm.naver.com with ESMTP id U33QVSasTX+Djpv1AAVK3w
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:26:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1797301596; bh=Y0jO/r3fFx0Nrbc9dbq9TrqM8LaVlxP5jwOk5mB8vVo=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=RiQ8kcH2ZTsgxkq1cnfBJJkNWBL+nfHhEZyuc1WTWxQl/Vl828d+V7U/XTyPPa2s3
 4Y3RPRNTdNaJv8WwSDfFkUU5YzhVv68U1pVl020vipOnA+D6KX9sLDn8a3A8+KnwQc
 H2j1zB4jGswY4GukXmx7bOR5oNUQe6/iHnhWIMNBnawpz3h+A9bUn/xmWOIzu5rdHg
 61V42zfhYJqrhQ5AlvRFVR/2j2WcJIAbdqEgK8m/Rv0RJGWg4fej1Y7k9836mjpOIk
 5mHt06K8gFzkXpmNXNXXpHVyzXX4LqaQMR38IVx6nTE3uE5FHaCxf4Y/7Ov4mMsjsY
 lwP5JElz1P04A==
X-Session-ID: 4oZ2FrwgRUWO82icVWl+zA
X-Works-Send-Opt: 4qFNWNkvjHwvb4enW4e0bqb/aBmmjAFYKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: sdKmKqblFqJZ+Hm9axEw+6E=
Received: from Linux ([125.132.232.68])
 by cvnsmtp004.nm.naver.com with ESMTP id 4oZ2FrwgRUWO82icVWl+zA
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 02:26:35 -0000
From: Cherniaev Andrei <dungeonlords789@naver.com>
To: buildroot@buildroot.org
Cc: adam.duskett@amarulasolutions.com,
	Aduskett@gmail.com
Date: Tue, 15 Dec 2026 11:26:35 +0900
Message-ID: <20261215022635.3586265-1-dungeonlords789@naver.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from buildroot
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
 board/mender/x86_64/readme.txt      | 11 ++++++-----
 configs/mender_x86_64_efi_defconfig |  1 +
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/board/mender/x86_64/readme.txt b/board/mender/x86_64/readme.txt
index 01cf4077b7..ddd73d3094 100644
--- a/board/mender/x86_64/readme.txt
+++ b/board/mender/x86_64/readme.txt
@@ -36,15 +36,16 @@ Run the emulation with:
 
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
+Note that OVMF.fd needs to be a valid x86_64 UEFI firmware image for qemu. The 
+easiest way is to generate it during the Buildroot build by set 
+BR2_TARGET_EDK2. Alternatively it may be provided by your distribution as a 
+edk2 or OVMF package, in path such as /usr/share/edk2/ovmf/OVMF_CODE.fd .
 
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
