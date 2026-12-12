Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3734D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E/A9Rf/1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dX/sN0wu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11C6040C24;
	Sat, 12 Dec 2026 15:44:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0y5tP6NGmJVE; Sat, 12 Dec 2026 15:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 153B740C88
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090287;
	b=jf2V+05CgRkuWo2L4xm5QMQJ5Ox+wqkvSdrWSeLqKH2UOHDsDOaGVCMJnDy672h1anxn
	 fNj/BS3VDRMotY4QE/O+UQG9/5lrpz7RN31nykC3TN5vZYf1X1lkLe9qYCcAFI6SVlfBf
	 tUOs3HDifpwlYZQXo2aHyIh9yRa7hUi0wTPhJsW91+GYssdhF/elKknkzdZp67raj2pVh
	 i2SltiFwsT7Z3RKESRPLYHOSeAPP1kXtOn++u8RheNSbHXszwk1AFLdSNT6ljXXoshq28
	 AFRX949yHYnwYskSa3Z8lxmFxE9ZK2NhwnlQD/2Cz99Acp54E+Pej13DFaViSsOwfvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JbocOH2/hgLkXQnX5E3AKbAnOrQhYGbo/hlGhkpmq5M=;
	b=s6MVXrVNt2XzdDP4vLLCf5cBlCJHgSDgMYznPvT0tgaAcuiCCQPz40nyNjnh8sR3m4eU
	 XL+7DCSHJsZutq0Jh4eRyOPyKLEI+40JX1OvpSzb32IQ27SH83pD1nTFyiuG3jNWP1ywB
	 bKGEcG5SupkuYwrb7kSKrCvv+j63YegIr0oJ1+cY6mA5sb5q+VzI1Q9YfN1RBuJI4vo5f
	 Prv646uQ5QTj5pFpDxX//oIFpXlCx18CVkdr8yZtjj1SShyCOTwJNyrlgId4B2PqtFYUE
	 eqxajhXZe0bpNr59ZdxvnOr+VO7hpDRU61YyVryYXODnjF/y/pBh5e9T1jMm0nQ4BlQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090287;
	bh=JbocOH2/hgLkXQnX5E3AKbAnOrQhYGbo/hlGhkpmq5M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E/A9Rf/1ghzhketXPuGOuXc1ZOq8GeStezmqmDbKdqh977Rh1T4iDmSU6mRjEjyDO
	 SO0sOMmK3NIb0E0RyhEnMAxEqPJvhQdM0ZxJwTGaCzS7noS5Z3cqu3egW/RY7N0zx+
	 Y4uS8jICvZGN/feybNi6mmwLzj8996fm6WZoQB/Oeg+dRFJkHIs1tuVuctiEzII7gA
	 d4dcjkJGO1+ZilHc6IwrngHLZY3fG5nz8v24XM2aPYe45Sblbm9/CmRca4rET8Aw8O
	 b3kg20ys+8xQ0kCvcqSdhQDuxi0bO7OTrN1ELqRyn/x5tMSlgfEjhLpSkzZelNM7RV
	 O6B9TI1gInbWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 153B740C88;
	Sat, 12 Dec 2026 15:44:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11B6E750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC84F400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6GuzPZsjt1Ne for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5510E400C2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dX/sN0wu
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5510E400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPH1xoWJ1PJBKcPH1xboxE; Sat, 12 Dec 2026 16:44:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090275; bh=URsRbapb7nxe6azi7XliEh//2K2Q3rcQkcNaxedjE0Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=dX/sN0wuqqSvWvJn/6mEkaDbGiLST857uhnv1I4U2P76Qxq+fJKdFwYv7btjxQpUj
 davBAkYAJYDSiE50pkrQo7wwofFplZ1vXhyEN9+sjFbG91EXBai/7RqDsC1ZysH9ll
 p8ZoT/UMqMLABsZJ2Id1mIbvIsVOhKMUOdVAnXLl+rWU01loYDYfVJL+jgVqwdz8vc
 CAafqgnZKTvI05RATbURzdWbhIN1uAUOfMPKjKie13geufB33NCZOuX8Yr1Pb5gg/g
 lB2fMd3AgXg95fwZj17VlecTqLSw9SQxBye5/dI9bjo52QIHXUTlNIJT6JeX/D/NXc
 il/97WLpYS0tw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:31 +0100
Message-ID: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFJrhDv3FqdUXRophCgSeaHyPW5g9fwHapr8I7ndkyEwsWJ5qsJcskGVrmQ3OhfYxKVwxqm2KPqimRCv1ZuRmEh+s/Hk7BuCmK2gCZ+Gf/g+KlrTNHtt
 j3aEvYM8SdHKANl59ROAqKqCuE3LmQHB+BhAhDwYf8EXbb6K4cbkO5K/9Xxn95MbV1X7TFTiikiQm4GeMWE7w6dKeNCiD51ro5CdAmhf4R//7RSpHNfVcEbp
Subject: [Buildroot] [PATCH 0/8] Runtime tests for at, dash, libnss,
 nfs-utils, util-linux and vim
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds runtime tests for some of the packages I maintain:
at, dash, libnss (with libnspr), nfs-utils (with libtirpc and
rpcbind), util-linux and vim.

Writing them found two issues, fixed in the first two patches:
- at: jobs never run on the default skeleton, because /var/spool is
  a symlink to /tmp and S99at does not recreate
  /var/spool/cron/atspool, so atd fails every job with "Cannot chdir
  to /var/spool/cron/atspool". The at test depends on this fix.
- util-linux: the help text of the basic set lists wipefs, but it has
  its own option since commit ab4538c909.

The util-linux and nfs-utils tests use the qemu aarch64-virt kernel
configuration with a small fragment (loop devices and minix for
util-linux, NFS client and server for nfs-utils). The other tests use
the armv5 builtin kernel.

All tests pass with support/testing/run-tests in the reference CI
container (utils/docker-run).

Giulio Benetti (8):
  package/at: fix jobs never running when /var/spool is a tmpfs
  package/util-linux: drop wipefs from the basic set help text
  support/testing: add at runtime test
  support/testing: add dash runtime test
  support/testing: add libnss runtime test
  support/testing: add nfs-utils runtime test
  support/testing: add util-linux runtime test
  support/testing: add vim runtime test

 DEVELOPERS                                    |   9 ++
 package/at/S99at                              |   6 +-
 package/util-linux/Config.in                  |   2 +-
 support/testing/tests/package/test_at.py      |  54 ++++++++
 support/testing/tests/package/test_dash.py    |  54 ++++++++
 .../test_dash/rootfs-overlay/root/test.sh     |  36 +++++
 support/testing/tests/package/test_libnss.py  |  64 +++++++++
 .../testing/tests/package/test_nfs_utils.py   | 102 +++++++++++++++
 .../package/test_nfs_utils/linux-nfs.fragment |   5 +
 .../test_nfs_utils/rootfs-overlay/etc/exports |   1 +
 .../rootfs-overlay/srv/nfs/hello.txt          |   1 +
 .../testing/tests/package/test_util_linux.py  | 123 ++++++++++++++++++
 .../test_util_linux/linux-util-linux.fragment |   2 +
 support/testing/tests/package/test_vim.py     |  58 +++++++++
 14 files changed, 514 insertions(+), 3 deletions(-)
 create mode 100644 support/testing/tests/package/test_at.py
 create mode 100644 support/testing/tests/package/test_dash.py
 create mode 100755 support/testing/tests/package/test_dash/rootfs-overlay/root/test.sh
 create mode 100644 support/testing/tests/package/test_libnss.py
 create mode 100644 support/testing/tests/package/test_nfs_utils.py
 create mode 100644 support/testing/tests/package/test_nfs_utils/linux-nfs.fragment
 create mode 100644 support/testing/tests/package/test_nfs_utils/rootfs-overlay/etc/exports
 create mode 100644 support/testing/tests/package/test_nfs_utils/rootfs-overlay/srv/nfs/hello.txt
 create mode 100644 support/testing/tests/package/test_util_linux.py
 create mode 100644 support/testing/tests/package/test_util_linux/linux-util-linux.fragment
 create mode 100644 support/testing/tests/package/test_vim.py

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
