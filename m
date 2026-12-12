Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2E5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SYtz5h3i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LaZ6nZNG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DC4E81223;
	Sat, 12 Dec 2026 18:49:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-QGr12hANgv; Sat, 12 Dec 2026 18:49:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 857588122D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101354;
	b=T9TnF14p1Ks8MyPH6DMWGYFKRr9ku8GzACoiRE68RnrpYWUdvk96psLqh+S+kj0JIa81
	 MMi0a0dKv5uXESGM/xu6s7Y5ajOI97EyMaWHSCGQyScRmIY5DeKfGaeKObKSNbIBOslbM
	 ieeEMfvQ3wIdvcfzaGaMvGSg3xuQj8HsjATaCaZbKbc1GBd9Na2iomdsCquM1LHmD3QVW
	 9XN3W//EQDrRk/ETGmgSAr5M2er833uJ5agLo8JTxopkCQXh1AENqhO4B6PiLDS50YG1j
	 +nHyh/JG1y/3DxJWm+/LHOjiOXcla7mJO9k+jG1ZqSenZItvvU/asEmAQijFxRpUcAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=p+G2VRgxa4n+zhd2HtV6kq4Xq4UHwSmSYBQt3gatR3w=;
	b=HsFJnK8lRzE5UVlCilene/hgmu9s4VvDegZhaC7NYb7K7rt3w6vnS+guuEgBZRXfLW3a
	 c0XpVCDrXWVCbbNMJhRkuv7U7pR0BojGUheaywyB2Il01JqQhnS8B/54TmkPOvIQCgs+r
	 /Di2YXAJY23jnhUxxKijzeRKeYVC5NAFFcyV72YDJCHolINAfk7tHwWkZD/TGy0VQk+5c
	 Q1w2Nr6VFmqAjEDR2sVdV0vHwNnmAOlN8Dz6uujYbqddqO9JynwSNa5GmEZWcaHKLgHth
	 BL7BpmNa4qdnrln19VcMaz78zig+1F1BsrvRMWdcfog1xR7ItNMNf4kTFMFQzJeEwxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101354;
	bh=p+G2VRgxa4n+zhd2HtV6kq4Xq4UHwSmSYBQt3gatR3w=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SYtz5h3i8SbdqP7pUmBmjT2+pRsab6o6Pqjox2teyT7/kAEK5HT2XuuoDqJeWwaox
	 vq2drqDZmlISDdUMJZdktGqOdp0oOeiZaxiA38bagUsTtXpuAnddxEi2fHpA6+b24z
	 S0xijrqEcuEiQwAyobSLMjwaWJ4b85UWoBgOwTzgyxarWSmOhxNegcZGKDhx0ii5Ze
	 FrQXsx9aTs9FJvDUrigYzqGmzSwmV3G+8BrMgPqosOTVmoLw2EKlI2SEv5zJshEozj
	 JiYSvPDYLi1ZBBN9GQ82gDabHOfGZz0ibheqH+Uum1g2mrNU8tUvjF5oaWlF9uE7yX
	 y8HVJ1XN89pJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 857588122D;
	Sat, 12 Dec 2026 18:49:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F23A2DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 352C6406A5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJjNHHjUn0sL for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0895406B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LaZ6nZNG
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0895406B7
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cS9axeZroiOfWcS9axoV7n; Sat, 12 Dec 2026 19:49:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101346; bh=Hz0o4jMpwpo3BCaU1kdevthLqaNMwCsCsQ7BxwHfr3g=;
 h=From:To:Subject:Date:MIME-Version;
 b=LaZ6nZNG7hLk29gpPcjeCloRQX7r8l4GDiv+n2oqgx45I8QsqQsw9EDA/bu/784iK
 YJRMGg9j6+2IiEt8zKCSZoBLeTnZZ8FGYPASIeSn1nJCnHu6MHdryaw3Wkeun1bnX4
 v9nlJLSkgTAZWsaLuspqdCMmHu73LgY+MBzHqSj9KfeVzrF6/BjookYQV3HY+3JNLm
 SWPGL61RvKQoz+P+k+L5cXI6zp1iLSdroY22BKu7c0dd1m7O2n5veB7A1WGZKS6zh7
 74Gap1py+wkVIaOv5FQ9BtZjyRcVBSkPxHiUdgrYo4OYBi5XznY1zMwcOrLHiY0911
 kfcE7fOoqgZiQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:02 +0100
Message-ID: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLsmieYuQFtKhwiLwhfOIq5KL0wsEP16rkMA9dNlK7INEyZkVklHuZ7fySXFQE5K10TRYqY6UvS6CF4fvETn4fYReDUI7fHBpHNdeGeC1nVSLnVb59Qz
 m42lKQIENeX4lChKHQ/hNUQpxXROeF4e9/wlkgCjcLIn855x2RejhE37CzarFXugs6B31SIaumM6jpyBa9ipoqdzFljkwgH8ZT8jk1xTouM19vDro6Et/b5R
Subject: [Buildroot] [PATCH 00/12] Runtime tests for ten more packages,
 with zlib-ng and bind fixes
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds runtime tests for more of the packages I maintain:
bind, libfuse3, liblo, libnvme, mmc-utils, putty, qt5, udisks,
wireshark and zlib-ng.

Writing them found two bugs, fixed in the first two patches:
- zlib-ng: on ARM, zlib-ng adds -mfloat-abi=softfp when CMAKE_C_FLAGS
  has no -mfloat-abi option, which is always the case in Buildroot.
  On soft-float configurations, gcc then uses VFP instructions, so
  zlib-ng crashes with an illegal instruction on CPUs without FPU,
  like the ARM926EJ-S of the qemu versatilepb machine.
- bind: S81named runs rndc-confgen with the -r option, that is fatal
  since BIND 9.13, so the control key is never generated and rndc
  can't control named.

Some packages are tested through another one using them: libfuse3
through fuse-overlayfs, libnvme through nvme-cli, and zlib-ng through
pigz.

libfuse3, libnvme and udisks use the qemu aarch64-virt kernel
configuration (with loop devices for udisks and NVMe for libnvme),
mmc-utils the armv7 builtin kernel for the SD card of the vexpress-a9
machine, the others the armv5 builtin kernel. qt5 and wireshark use
an ext4 root filesystem, too big for an initramfs.

It applies on top of these two series, since all of them add lines to
the same DEVELOPERS entry:
https://patchwork.buildroot.org/project/buildroot/list/?series=2588
https://patchwork.buildroot.org/project/buildroot/list/?series=2591

All tests pass with support/testing/run-tests in the reference CI
container (utils/docker-run).

Giulio Benetti (12):
  package/zlib-ng: fix illegal instruction on ARM CPUs without FPU
  package/bind: fix rndc key generation in the init script
  support/testing: add bind runtime test
  support/testing: add libfuse3 runtime test
  support/testing: add liblo runtime test
  support/testing: add libnvme runtime test
  support/testing: add mmc-utils runtime test
  support/testing: add putty runtime test
  support/testing: add qt5 runtime test
  support/testing: add udisks runtime test
  support/testing: add wireshark runtime test
  support/testing: add zlib-ng runtime test

 DEVELOPERS                                    |  14 +++
 package/bind/S81named                         |   2 +-
 package/zlib-ng/zlib-ng.mk                    |   7 +-
 support/testing/tests/package/test_bind.py    |  78 ++++++++++++
 .../rootfs-overlay/etc/bind/db.example.test   |  13 ++
 .../rootfs-overlay/etc/bind/named.conf        |  13 ++
 .../testing/tests/package/test_libfuse3.py    |  89 ++++++++++++++
 support/testing/tests/package/test_liblo.py   |  41 +++++++
 support/testing/tests/package/test_libnvme.py |  86 +++++++++++++
 .../package/test_libnvme/linux-nvme.fragment  |   1 +
 .../testing/tests/package/test_mmc_utils.py   |  52 ++++++++
 support/testing/tests/package/test_putty.py   |  74 ++++++++++++
 support/testing/tests/package/test_qt5.py     |  40 ++++++
 .../test_qt5/rootfs-overlay/root/test_qt5.qml |  42 +++++++
 support/testing/tests/package/test_udisks.py  | 114 ++++++++++++++++++
 .../package/test_udisks/linux-udisks.fragment |   1 +
 .../testing/tests/package/test_wireshark.py   |  66 ++++++++++
 support/testing/tests/package/test_zlib_ng.py |  53 ++++++++
 18 files changed, 784 insertions(+), 2 deletions(-)
 create mode 100644 support/testing/tests/package/test_bind.py
 create mode 100644 support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/db.example.test
 create mode 100644 support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/named.conf
 create mode 100644 support/testing/tests/package/test_libfuse3.py
 create mode 100644 support/testing/tests/package/test_liblo.py
 create mode 100644 support/testing/tests/package/test_libnvme.py
 create mode 100644 support/testing/tests/package/test_libnvme/linux-nvme.fragment
 create mode 100644 support/testing/tests/package/test_mmc_utils.py
 create mode 100644 support/testing/tests/package/test_putty.py
 create mode 100644 support/testing/tests/package/test_qt5.py
 create mode 100644 support/testing/tests/package/test_qt5/rootfs-overlay/root/test_qt5.qml
 create mode 100644 support/testing/tests/package/test_udisks.py
 create mode 100644 support/testing/tests/package/test_udisks/linux-udisks.fragment
 create mode 100644 support/testing/tests/package/test_wireshark.py
 create mode 100644 support/testing/tests/package/test_zlib_ng.py

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
