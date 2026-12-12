Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2B0606A325
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pCh+z6HZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dx2lU9ma
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB12881223;
	Sat, 12 Dec 2026 18:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IFQpPefvtBS1; Sat, 12 Dec 2026 18:50:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BABA4812C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101415;
	b=g7DSEKE6QSnpiLsN4fTMw8sCzYpWJMM6XI92jTlyQrzeLCS1qizN4biUkihwIR85kki7
	 kAkGjkSamv5v4hmlxdWR0G72igyKfxaSxaZs84LFLs9445O6doqyxAW9jZF7nN6so6M7t
	 EAC6xJb46ipo4eH7T3MIy5NVJGhEXobNak1MS5jXJv1YK/6bIpnsHEBGwiDuzACVSGqIN
	 iDK0a97m1J7ws5+Bo8RiDfs5g1K3lpFH1bG8DLwpQxKs5BJXzgbzm1XhixFVqme3VsicY
	 gMF9pLdhkawbcoyxJeVWyDcs7Rmk3FsZ3W8hmOWYCjrdLilq8DVv/oLM/3Z4bxDA/bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101415;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/z/939Rt6z8SCAWsnLctW/7o/u5Mm/+Zzyupk92c0iM=;
	b=ViBlpyevrJ2yrY3Ix3eXys+QqJ9h4tX8BFCbZfCAd2C0kRj+clWa6y6rVTXD4C7mOWrE
	 OnPt+rPATURLSEBfwsC/thZz6VpHVlT8IfEudmTH+0nWMJbqs+HsV1wQqlvJZdzl+HNbB
	 9zfb+Szp0WT7J3aI4AorJ5fuM6XqUb2g7HiC48HTdWRuDDKQvDPSybiOHwLLBsWGGnq09
	 yysB31JdPz/eG0mpr5zi8WaNNtt1vTqqgCD4w4VyzO7WFUi4ABG9TAEODmfBjzdCkVvuq
	 bFvOry9aEA1yge6utrWb0gnEdA5FJGx0ju+4++8KYllXfrC5DQr7ltMJN3zkkxUllYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101415;
	bh=/z/939Rt6z8SCAWsnLctW/7o/u5Mm/+Zzyupk92c0iM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pCh+z6HZmNnOUKKdxN7vDR+BK+ZcrXVIxiuER+IM8jMbaXj3jSBFnAdf09tQzrx7Z
	 uVzEadtEbpWolDy64qPZ6DUVfgre7QMI/7vHMOh4D9B38AoIWJgAL9kR1TvjCT+y1p
	 mX+pyboLLLsdhP9bvBX4faJqMP74jnXmFAyF7k9htWbZKkxtMUzFp5iX8jL6NlWDlW
	 XY64QLAVxi4f34BpB6FjjpzPIU30RcPSOC1/iUvnAw+FzcOBQkbtZSSE18kPl9Cfpi
	 QfsyP4slBkymdmtF6RDP9wEZvZEnH3FvlAz1z1U2D9yx9Q5J6yy954dkvxSnHSvjc/
	 /fkq/HPhRVpJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BABA4812C9;
	Sat, 12 Dec 2026 18:50:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 65B8F2DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6382260675
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F1Ye5ce0IvVh for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:50:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E56F8606A3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dx2lU9ma
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E56F8606A3
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:11 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSAaxq0t4PJBKcSAbxcM1X; Sat, 12 Dec 2026 19:50:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101409; bh=ekDGz7Ib7sToetVKguRn/Ld+dR16SB3kKR0sbsmc/ec=;
 h=From:To:Subject:Date:MIME-Version;
 b=dx2lU9ma3vS9xjZR9WOhTqg9lOtVmu3Nf2Y1HDb3KGElaOElEDA6/vs3A5n+qEBI9
 dflMEXsMJxDPKipef8ne6coZfzPX4r+BRaEGcKLxRXDXeftWmfWDdL8dLaXuroyOLI
 uvDEonidM2ANxjUmQqlYnoqqDLwD8ii8A/+JyAFfsxApxbi/Q+z9RVK3phWZKP2boc
 n8MWlIcGvzozSxng1BhCIg0GqK017QhRjy5sp3PVMHYtaXZ57BchUanoCOOvhpLDyx
 0BffNwb1engLJGlupkv/f6DKcMmnPrPdjSw2ddH6V8yhtp6jSzvhKQdMn3W8G37JhB
 CyknMPm9X+YLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:50:07 +0100
Message-ID: <42a1046ca2c5891a66f89b595c83e919891cb8f5.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN2yk7e79u3XB+gf18NeyLDu2VBMNYw2GFreEe6ymSyCYAtPDrB1bbSe5JXQW1BMENjqWZjQvHfjzDfBRltB+0cN/46PtROZoeBUvqTKJkQ26kvCMsM0
 32hAUMhGeC9VdDrN+m9y7R3lUA0aJRDJKmfILTKldGt8yQCuhVoig0VVz9noQhzIy523IWtjky1oDZj0Y1cRCBcARJSB+mkA5UEEAq+LqfHFdlwtUfAVPNQX
Subject: [Buildroot] [PATCH 11/12] support/testing: add wireshark runtime
 test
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the command line tools only, capture pings on the loopback
interface with dumpcap, dissect the capture with tshark, and check
capinfos and editcap.

The root filesystem is too big for an initramfs in the memory of the
emulated machine, so it is an ext4 disk image.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 .../testing/tests/package/test_wireshark.py   | 66 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 support/testing/tests/package/test_wireshark.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 5a52c49839..70a52fc242 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1419,6 +1419,7 @@ F:	support/testing/tests/package/test_udisks/
 F:	support/testing/tests/package/test_util_linux.py
 F:	support/testing/tests/package/test_util_linux/
 F:	support/testing/tests/package/test_vim.py
+F:	support/testing/tests/package/test_wireshark.py
 F:	toolchain/
 
 N:	Graeme Smecher <gsmecher@threespeedlogic.com>
diff --git a/support/testing/tests/package/test_wireshark.py b/support/testing/tests/package/test_wireshark.py
new file mode 100644
index 0000000000..24d42a1c3f
--- /dev/null
+++ b/support/testing/tests/package/test_wireshark.py
@@ -0,0 +1,66 @@
+import os
+
+import infra.basetest
+
+
+class TestWireshark(infra.basetest.BRTest):
+    # Only the command line tools are built: tshark, dumpcap and the
+    # capture file tools. The Qt GUI needs udev, so it is not enabled.
+    # The root filesystem is too big for an initramfs in the memory of
+    # the emulated machine, so it is an ext4 disk image.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_WIRESHARK=y
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_4=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        ext2_file = os.path.join(self.builddir, "images", "rootfs.ext2")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-drive", f"file={ext2_file},if=scsi,format=raw"],
+                           kernel_cmdline=["rootwait", "root=/dev/sda"])
+        self.emulator.login()
+
+        cap = "/tmp/capture.pcapng"
+
+        output, exit_code = self.emulator.run("tshark --version", timeout=60)
+        self.assertEqual(exit_code, 0)
+        # tshark warns first about running as root.
+        self.assertIn("TShark (Wireshark)", "\n".join(output))
+
+        # The loopback interface can be captured.
+        output, exit_code = self.emulator.run("dumpcap -D", timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("lo", "\n".join(output))
+
+        # Capture some pings on the loopback interface.
+        self.assertRunOk(f"dumpcap -q -i lo -a duration:20 -w {cap} 2>/tmp/dumpcap.log &")
+        self.assertRunOk("for i in $(seq 30); do grep -q Capturing /tmp/dumpcap.log && break; sleep 1; done", timeout=60)
+        self.assertRunOk("ping -c 3 127.0.0.1")
+        self.assertRunOk("wait", timeout=60)
+
+        # Dissect the capture: 3 echo requests and 3 echo replies.
+        cmd = f"tshark -r {cap} -Y 'icmp.type == 8' -T fields -e ip.dst 2>/dev/null | wc -l"
+        output, exit_code = self.emulator.run(cmd, timeout=120)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["3"])
+
+        cmd = f"tshark -r {cap} -Y 'icmp.type == 0' -T fields -e ip.src 2>/dev/null | sort -u"
+        output, exit_code = self.emulator.run(cmd, timeout=120)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["127.0.0.1"])
+
+        # The capture file tools.
+        output, exit_code = self.emulator.run(f"capinfos -c {cap}", timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertRegex("\n".join(output), r"Number of packets:\s+\d+")
+
+        self.assertRunOk(f"editcap -F pcap {cap} /tmp/capture.pcap", timeout=60)
+        cmd = "tshark -r /tmp/capture.pcap -Y icmp -T fields -e icmp.type 2>/dev/null | wc -l"
+        output, exit_code = self.emulator.run(cmd, timeout=120)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["6"])
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
