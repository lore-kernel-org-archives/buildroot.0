Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242CE606A334
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MfePtzEQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aQ7KWpLC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2690D4067D;
	Tue, 22 Dec 2026 08:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GuB5al_jpJam; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24B57405FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928805;
	b=mw9UyErwc5b5tA0IKW9SsDq0UqJTEBTq7rL9rrlmzSyPNPBYKzlcqGF3WtTvOL9tgUs0
	 +NwX4XAEPzn+kImfPkeO7wn0NA2ybUWOVWVADUFkcN96/+qe8lEQ2rKRDsymOPhsbVoe3
	 Sa2GRLA142ZvS+sYzaXh0Z0E7ATjCxXb+Rwko5xhAWAfFQLuHCSAxVMe9i0Y5xyiVhsW1
	 NOHgq+XXk+qga4usbQcxKydyMq3Mm4km2VnRVlBl2B4XAnseppd9PTS5U97C3KqdApzPM
	 vlai3C7Wdhr7o5A5+mrB7JeSqmrxHNvFKQxzk2BUkLnOZyegScWxjyvzpQSoNyh7HWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GemDj4hf6nbNgxSwvE5dOPmhqkHLvn9fSjbqHVsQJoo=;
	b=V8hFsi2IS+5WnWnRTdHWwDrlGoFjCeHD+eWdCuuePKGnaXZuJSCIJUKrvamvBdAsV2F+
	 kFfX1OyiOZD1EGMRU9+SN9Pf+/mhDpeL4aXMnWjW9yDPe+Chgee2to8hY9lLmRIhKWCAC
	 2QXd7a8R2WOEhttTQchbX5ao2gAM24vP32fxg7iooVRR2O90tgQ+nGmIDiGKOOznfTpX8
	 03Sl3dUv/KY4KuaDj/T1su1MZM4EhP5rTpKjvvdOgz3tjaO0a1MLP2Uqg5rvWdBRyMzcX
	 4DBdkIykn0KHSQUlJKnCnRsDIL1S+QT+S6XkGFQdSQThFjVmjrQEjIvZ6xnRewBmsHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928805;
	bh=GemDj4hf6nbNgxSwvE5dOPmhqkHLvn9fSjbqHVsQJoo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=MfePtzEQgQN5zP91l/2qCmlLt1FYUUnrI5Mkt6IBVRauWQE8/F2hGZq3CteshPkSF
	 NuBs1NtLc/kUm9iekGFoiQ2pQzyP+VFczm3am7IzFNjjK28PyVUGwwFVqq9z3P+iM7
	 QG9lbXaN6E2it2GhLqd+/XyJJwKKdFyf0sp/7NcsCcCL43MenJLnhGIew6EzQQ4qDR
	 AArSCVFgAwCLObf3u2PBwlHEZ2LAP8e1AcCCC9artbqp5a0amOdb6ACRUQaRQmjVH0
	 M4zjwVuxHEf0SP4Ob6q7jDxFDOQrFX/wp479QbCkbqlc6IqYZgrqTyErvyDKmd5Cpi
	 nqmzhMrEuI3vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24B57405FF;
	Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 70452349D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 50BCB401C7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6cgnIGvXFHE5 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D580F40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=aQ7KWpLC
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D580F40120
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPSx6cW4tleFfvPTxIb8N; Tue, 22 Dec 2026 09:39:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928791; bh=4n6cVus8e+WH9f66H7Y/thvK2wEdStpWYBbj7X3PfCA=;
 h=From:To:Subject:Date:MIME-Version;
 b=aQ7KWpLCQD4GVMUHCZ5Z5ObZbcF7WKkARDCecltrvbJ3fTA73qyBdyz6rgHedv86T
 IVmweT7hWBBl0mIf/F91InVo3DBb86QDOETsyWO2RmWWGOh4Ypx5EcYsAi2/C+6yEP
 zihl4YsVYOJfdoiyPH0kTH9/vCBZgozbSnv5NFkOVMY/aO4anH5n+DFQLkGBr7+kAq
 oG9kvgYbBFT/XUtGKhVtjvsddgZTI07j9NNzLA8uzCUF3WEad9C7pVG7WikRfbRUYX
 0pphN1/DkaYFvD8mCwx4y6lp1QOTpsBX3sFra6HKDl1JOsUZBzxnURFgX2hfJSyfPs
 XYY1ukDQJEXDw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:31 +0100
Message-ID: <20261222083950.198742-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBdWbjAh5EyMFlqjdSyz698/8BD0G9cVpGty4AS5Y/3mbkiH2PhX9IBQP2+sVW44uPMcGZUsCxiSQRMod4/lSJfpdpYYah0vy9hzghfvMaj47RLCJMdF
 /bKuCibiKIuuWYcdLL+VWtFVMccemftbDcWqvyYoh5mfajYtTFi285aKiniGv3gWUflDiIeg1MyUz/GZuAbxxemKHUGhBeM2wpDrFynIseoFj9OPOwk+YakJ
 eTnCnHJkrcGQt6kNHiEwSeDebBILJmXipO5ZYfkPi3dlv78+3WXxJDMGjioZj/i/tG7kcc2hIa/agN7B3Pb+tA==
Subject: [Buildroot] [PATCH 02/16] package/python-dateutil: fix build
 without host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dateutil lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch that drops wheel from these requirements, as setuptools
>= 70.1 doesn't need it. Upstream fixed this differently by moving to
hatchling, which is not part of any release yet.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/7287c264b551fcba99d6b49edd6d19694f79e937

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..42b4d57a47
--- /dev/null
+++ b/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 21 Dec 2026 00:36:29 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools >= 70.1 builds wheels without the wheel package, so listing
+wheel in the build-system requirements is not needed.
+
+With it, PEP 517 builds without build isolation, e.g. in Buildroot,
+fail unless wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Upstream: N/A, fixed differently by moving to hatchling in
+https://github.com/dateutil/dateutil/commit/71a0ec8af6
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 67ad619..ad96ff3 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,7 +2,6 @@
+ requires = [
+     "setuptools; python_version != '3.3'",
+     "setuptools<40.0; python_version == '3.3'",
+-    "wheel",
+     "setuptools_scm"
+ ]
+ build-backend = "setuptools.build_meta"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
