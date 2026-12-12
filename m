Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D785606A327
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BM6lBv3g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nOgcxX7x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D3F48122C;
	Sat, 12 Dec 2026 15:45:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id beem8GSGy4OF; Sat, 12 Dec 2026 15:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D6EB812DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090310;
	b=piYRNaSBdx7C0BhuiLW1/aZ1gLDPIDQWS5LByW5Db0Rv1Zbgjh8zd16J1DOMmAFuX6DS
	 j0Rm8TduXRheak85nsmluImroJs2qS8Aakn0tyVUpZB3jt9KX7qcc9m5tB5GciGj2yaST
	 4beWLC3/AFUcxEoW7OrFZmHLmw4PPiyj9zR6EtFhq8AE3razP4uWvkswkV256j9qlgHDW
	 CJwZvoKClLWLDoQ+GTR9ODn7EI7u9mmO6RvomdE3rOY0d7X6Me627+a4EOKG6+wtJpPjn
	 vkYa9+5Uhuomng81A8PNe9tNSIXpPAD3jBOEeIsdgIg9YXINaHpRnqoOMpE3Uxpvu2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=o+Q7IXlEdkHbDcOsMrIpOVjoOyuKlvwYaVW3lpKnIYw=;
	b=TzyYQbf2I028nrdwp5DQEVoXH7rF5Gm9/Ccd9nLLzHhr/St/BqKAbrtMnqLrweU7CCOv
	 CiFBuY3/57LJ2modq2Vt44u2Ieka+k9XOMBRcq2isuzp6bZZMl0cJVWulOi7jPKcZon/m
	 cewYNa2YIlr+/yav6HUhspHPSnt3ItiDsQ+x8HZYlTTT/i3M1E6cocSXxsHca1KSlAdci
	 XgHhswsNaXfXQMui8VQHCcc6/6Nv9Z6oIbNsW8WJ0Z5urttSAppbCu6gDvyUDpO02oM7c
	 Can9104vQKYCRp47pDg8ht7UkUOY0aGPYmPALmVJyqx2PbH2YqxtWmaCEPMqZjFW3Mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nOgcxX7x;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090310;
	bh=o+Q7IXlEdkHbDcOsMrIpOVjoOyuKlvwYaVW3lpKnIYw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BM6lBv3gpUTmwFnOLeeds24qoaDG2A2LIq2u48a5Z6+QznDiuF42uF/s9bam4nj7z
	 hU6fvp7zJF+rDuRgwauA/0mBFDiU6T0NStt8MlEI3EbfzU5ZiRKF+jsVtPklcbT22n
	 KEKFFMgXcfixjkNP4NKyoXD/DntqBLzfTtfEBO06ZaKhjmZ18eqTO3ReQqxPg2Swuc
	 PQ1mh0l4Y3nZ78R2ZqIFyqAiaaL8PkSN7XSjUpN65EF6FvUCHGHTcndaKainXD7AsR
	 UjmWGXlz+oSrSrzTm2G7tQ72faKTL+1vwdbRVFvmNKmSt9mpFGx8wzA7QvJtzkVcek
	 CJIMVy+D47llQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D6EB812DC;
	Sat, 12 Dec 2026 15:45:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA0CF750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BFEE681203
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XFRfuhuVS9Bj for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6CE88811EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nOgcxX7x
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6CE88811EA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPHRxcPhciOfWcPHRxnDwB; Sat, 12 Dec 2026 16:45:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090301; bh=TCIYKCOga/fH+Eg8MZkZ1aauq9kxoHLUkrZOBH+XUck=;
 h=From:To:Subject:Date:MIME-Version;
 b=nOgcxX7xCPg5WPmhZ5EIIbvabuxEc8Idn/6qd/249tLggi2rgfIFceEnhPfbLV7lF
 5Ct1cJGYuE7uCQILMLfrR28/DqXpqS03ObqCqisi2cHy7jCo0TkgpkBxfYI5Mfa/R4
 q6uugWMMSPrhGtZcQO5THw7KSwud0L6BuOc4tO4DNqClDfV26J0f0kaJJS6huZIJ75
 PZKJ6T7ysCQIrGzQkNxwhNzP8BVOOL2oZKMSmNEqh40quaOoYDe0mVI48UvXuXUvPb
 COMzOWm/AjIg2z5TkBGAZoRAAZlHA0tz1PvzqEaAowA6C/EOewXm8Cn85FPKyW3/2u
 XSD9MJhKOvjOg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:59 +0100
Message-ID: <3658e4d1410c3475efd0e59bb079f6b926e8ff36.1797090186.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMvfLsO+rk7Mp2pKMvSSr7/wLN7RdB0suVwuzwlYeo7KPk4F0VklaFCNVXQIlCMwYWMlvsLNHV/g+WZgYsHQKspfH1DVhN4K+Yv9RrKRL3u7L4Edlb34
 xVWXh/4rgwu6CXspk9ixjZdFeMb+S1kM9KSMaZG3Fy9F9AYVhz/AM2YGsI0x1Kq568RTJYfWlTIpLy6yxxEq810HWSKCIILCL/1YdMUqAQFyFtuws4yn2Z2r
Subject: [Buildroot] [PATCH 6/8] support/testing: add nfs-utils runtime test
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the NFS stack (libtirpc, rpcbind and nfs-utils) on a kernel
with both the NFS client and server: the target exports a directory
listed in /etc/exports, then mounts it over the loopback interface
with mount.nfs.

The test checks that the init scripts start rpcbind, rpc.statd and
rpc.mountd and that the RPC programs are registered, then reads and
writes files through the NFS mount, checks the export and mount lists
and the server statistics, and that the mount is refused once the
directory is unexported.

The RPC programs are checked by number, since Buildroot does not
install /etc/rpc, so rpcinfo does not show their names.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   2 +
 .../testing/tests/package/test_nfs_utils.py   | 102 ++++++++++++++++++
 .../package/test_nfs_utils/linux-nfs.fragment |   5 +
 .../test_nfs_utils/rootfs-overlay/etc/exports |   1 +
 .../rootfs-overlay/srv/nfs/hello.txt          |   1 +
 5 files changed, 111 insertions(+)
 create mode 100644 support/testing/tests/package/test_nfs_utils.py
 create mode 100644 support/testing/tests/package/test_nfs_utils/linux-nfs.fragment
 create mode 100644 support/testing/tests/package/test_nfs_utils/rootfs-overlay/etc/exports
 create mode 100644 support/testing/tests/package/test_nfs_utils/rootfs-overlay/srv/nfs/hello.txt

diff --git a/DEVELOPERS b/DEVELOPERS
index 07d50ca303..08403f7bc8 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1394,6 +1394,8 @@ F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_libnss.py
+F:	support/testing/tests/package/test_nfs_utils.py
+F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_nfs_utils.py b/support/testing/tests/package/test_nfs_utils.py
new file mode 100644
index 0000000000..0a8cf2dc80
--- /dev/null
+++ b/support/testing/tests/package/test_nfs_utils.py
@@ -0,0 +1,102 @@
+import os
+
+import infra.basetest
+
+
+class TestNfsUtils(infra.basetest.BRTest):
+    # Test the NFS stack (libtirpc, rpcbind and nfs-utils): the
+    # target exports a directory with the in-kernel NFS server and
+    # mounts it over the loopback interface. The kernel needs both
+    # the NFS client and server.
+    kernel_fragment = \
+        infra.filepath("tests/package/test_nfs_utils/linux-nfs.fragment")
+    rootfs_overlay = \
+        infra.filepath("tests/package/test_nfs_utils/rootfs-overlay")
+    config = \
+        f"""
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.2"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{kernel_fragment}"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_PACKAGE_NFS_UTILS=y
+        BR2_ROOTFS_OVERLAY="{rootfs_overlay}"
+        BR2_TARGET_ROOTFS_CPIO=y
+        BR2_TARGET_ROOTFS_CPIO_GZIP=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57",
+                                    "-m", "256M", "-initrd", img])
+        self.emulator.login()
+
+        server = "127.0.0.1"
+        export = "/srv/nfs"
+        mnt = "/tmp/mnt"
+
+        # The init scripts start rpcbind, then the NFS server.
+        self.assertRunOk("pidof rpcbind")
+        self.assertRunOk("pidof rpc.mountd")
+        self.assertRunOk("pidof rpc.statd")
+
+        # The NFS services are registered with rpcbind. Buildroot does
+        # not install /etc/rpc, so check the RPC program numbers:
+        # portmapper, status (statd), nfs and mountd.
+        output, exit_code = self.emulator.run(f"rpcinfo -p {server}")
+        self.assertEqual(exit_code, 0)
+        programs = [line.split()[0] for line in output[1:]]
+        for prog in ["100000", "100024", "100003", "100005"]:
+            self.assertIn(prog, programs)
+
+        # The directory from /etc/exports is exported.
+        output, exit_code = self.emulator.run("exportfs -v")
+        self.assertEqual(exit_code, 0)
+        self.assertTrue(output[0].startswith(export))
+
+        output, exit_code = self.emulator.run(f"showmount -e {server}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn(export, "\n".join(output[1:]))
+
+        # Mount it with the nfs-utils helper, then read and write
+        # through NFS.
+        self.assertRunOk(f"mkdir -p {mnt}")
+        self.assertRunOk(f"mount.nfs {server}:{export} {mnt} -o vers=3", timeout=60)
+        output, exit_code = self.emulator.run(f"grep ' {mnt} ' /proc/mounts")
+        self.assertEqual(exit_code, 0)
+        self.assertIn(" nfs ", output[0])
+
+        output, exit_code = self.emulator.run(f"cat {mnt}/hello.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["hello from the NFS server"])
+
+        self.assertRunOk(f"echo hello from the NFS client > {mnt}/client.txt")
+        self.assertRunOk("sync")
+        output, exit_code = self.emulator.run(f"cat {export}/client.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["hello from the NFS client"])
+
+        # The mount is known to mountd.
+        output, exit_code = self.emulator.run(f"showmount --all {server}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn(f"{server}:{export}", "\n".join(output))
+
+        output, exit_code = self.emulator.run("nfsstat -s -3")
+        self.assertEqual(exit_code, 0)
+
+        self.assertRunOk(f"umount {mnt}")
+        self.assertRunNotOk(f"grep ' {mnt} ' /proc/mounts")
+
+        # Unexporting the directory makes mounts fail.
+        self.assertRunOk(f"exportfs -u {server}:{export}")
+        self.assertRunNotOk(f"mount.nfs {server}:{export} {mnt} -o vers=3,retry=0", timeout=60)
diff --git a/support/testing/tests/package/test_nfs_utils/linux-nfs.fragment b/support/testing/tests/package/test_nfs_utils/linux-nfs.fragment
new file mode 100644
index 0000000000..3e50f6eeca
--- /dev/null
+++ b/support/testing/tests/package/test_nfs_utils/linux-nfs.fragment
@@ -0,0 +1,5 @@
+CONFIG_NETWORK_FILESYSTEMS=y
+CONFIG_FILE_LOCKING=y
+CONFIG_NFS_FS=y
+CONFIG_NFS_V3=y
+CONFIG_NFSD=y
diff --git a/support/testing/tests/package/test_nfs_utils/rootfs-overlay/etc/exports b/support/testing/tests/package/test_nfs_utils/rootfs-overlay/etc/exports
new file mode 100644
index 0000000000..041ba21f7c
--- /dev/null
+++ b/support/testing/tests/package/test_nfs_utils/rootfs-overlay/etc/exports
@@ -0,0 +1 @@
+/srv/nfs 127.0.0.1(rw,sync,no_subtree_check,no_root_squash,fsid=1)
diff --git a/support/testing/tests/package/test_nfs_utils/rootfs-overlay/srv/nfs/hello.txt b/support/testing/tests/package/test_nfs_utils/rootfs-overlay/srv/nfs/hello.txt
new file mode 100644
index 0000000000..fc2c96f90b
--- /dev/null
+++ b/support/testing/tests/package/test_nfs_utils/rootfs-overlay/srv/nfs/hello.txt
@@ -0,0 +1 @@
+hello from the NFS server
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
