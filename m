Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B687B606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z3uRPHmN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPvQ/nu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BD1A80C5C;
	Tue, 29 Dec 2026 14:23:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id elXOEcF4nDXr; Tue, 29 Dec 2026 14:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C177B80C81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554196;
	b=gcfChHcHTayg18EzE175BsI6DioQAwI0Y0DeHLfzz1Q3Bh/7lY3SweSi34S+Z/qPQY1g
	 2josP1HeaDVdY4OcIabwO/YzsLY6Pbhbl5VDx1XW/Dq3c+VUOpVQGW1ziyfp9ENLUIrKm
	 wAz73/eIjMSwzNFsbuVYmKXcHyM2c67hYO34krx8ZbYHFrx8B8tzsS7czNgCEhuOlzXb4
	 Cd4cWqnLblhbACV13FHhHbI7hs4hQPdpkSbHqprs9/fg5UjcuIurlmMQEIyfbQ61DBTdw
	 d/SeF1cZRTP7LIFtrTg+metsd9uXbZzM+Wh+IdHPxOmq1jxUB6Nu1Q8B3uSuXCThdqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554196;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JBxDHe80kXpQj7KbXaJpaLHayv4VdD4J+MWHb5Qr2sc=;
	b=KkL+QcZr1cwhUHV30ZK54NbC4tIfQi9QKXj1vXsEKo8rnCGVldRLTGc/Vah1CXwZjSHW
	 DqHMbAI8vlpCUUGg58svqWbhigZzxYzQl65mn07isonL+wJ2fpQfSwcieMxyVAmwQ/V7B
	 r9/n1rGvTUQafjWMznBPv69Rbu9a5lEl6fTdQBY9XQH44pEJ2rlLtT0OoBC2ry78vEkEM
	 ojGe8ddb0Z9wHuOr5M57ECHIbvu9TjUMLGhqEm83IBHfj4FpBCuQ2dEomzPkvZa4DWWj+
	 b/wzETsNzRJVyahj+EgPqCRtgSRwZ7b6fz0pEmWQzEGRG0XALqGJT7p0WEOaWKzan4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554196;
	bh=JBxDHe80kXpQj7KbXaJpaLHayv4VdD4J+MWHb5Qr2sc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Z3uRPHmNaPWmt9KyIIvRMOmxYVres1FjpR98SYW7JSOnE1E4COGdjWRMqtnpTXSiM
	 sIvqXjhnlAIACgWz0tF4sGz48ukS2VTSUfTp9NoGVTQNxXoT6+kRHz6P6eA8/rOePC
	 KyK0E8G9H75ZjM+aYV3Lillqk/3LmZ/NP09phs9GoIXw6359j32EcBPvDPYuH5sWgQ
	 jmyjcJCjs9aoMJxsiiYSSxNsqJd1i4Tpmo3bCedFJ+DilJgT+NuzULiM1G+BjDvbi+
	 iN+lKiRpb2ijrTLIgZ+gzyF/8kqEjCBEmOE8HmQwsyMCx8WfPBx9eXLjQKCo0YS/+M
	 5OUU0slhW9QNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C177B80C81;
	Tue, 29 Dec 2026 14:23:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07E38296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE04A403A7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ipCjLOBqq-tE for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:23:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 00201403C7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AuPvQ/nu
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 00201403C7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so51831545e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554183; x=1799158983; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F8ziafBD9zuTwPCT6Wf3fxKHH24EG+JoRMBMm2qNFZ4=;
 b=AuPvQ/nuZJEDBy+g3epkoDBy8/7HwG6A51DruYntPHPbP+unIkFNZUoNehvtbnBeJu
 T4IOt1/L0XuvBFnjO3AiHw7mHpKSZOE1byBoXDIl/BfOg698Sor2cosTfrHvJax7FPMx
 w49f2dqBYgLrExFyVm6NsDl1stLLzD/zHdZYSn8ak/BVlxBeLnRC2FdP0HjxqQp5W3KS
 p7HtvtFcGHisRk5uHPZUecqkwgLylnFPVgbRpTZM+R/2CNVWB24f4D5nG+4TCZ+g2soc
 Rr6yO8D5nc1z3UuTOGqd2efqm8f6vEVEZ6dbdO/D1/SXSg0+crz/SEckqyGTfp9LsEYR
 wLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554183; x=1799158983;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F8ziafBD9zuTwPCT6Wf3fxKHH24EG+JoRMBMm2qNFZ4=;
 b=tdyd4Q86m220b8d7kOzHx35eEN9ya1EGP+J4wQSD6mGcINvp8NiyQWLuFPxuaOxjQV
 rX/3t7eNvuBwPCMYLaBkKQ9j/Jyp+hs+8f9jKLOHwN4kJjbtwe3qsB9OW9bbLLx3j55K
 BOXgauOjiIZRuZkZZZgep5TxV4cJsYrOJK/d5PwBdrIxKnMtfdr0/N2CO4c3uhXkORVn
 Xmn3ObAF5k7e0vW2six+/JlfGvMIxFQYvjnOcmqUTKS106eKPngECCl9SlUzJ6xqKTOl
 a8vMUgJL4u3wJ3ut5wCXJDmxkT9gIB3Kp86Fv479pUHN3MslH/C8gao6IPjAOSLGK4nf
 iSpA==
X-Gm-Message-State: AB4q+uEr0N9au4tRieyz9BRVO5+9VHcZxkPxEjQzU5m0y46oYx7RgA0r
 gV+TiA8dEpkYXTFZ1+BIybmtcL09mbg3Nxc9N0Yvm7N77eiY9dT3rwOsgZjza7oS
X-Gm-Gg: AZFdTZdEic4lpr2ps9ocK91yC3zTRHYdBi8cRxfjSb0A4OMzdgUABXpK4Ij+lpEpRdn
 RKiST+W+RLS1psfr36udUb9U+ikqFC+7PYkytNKRFSBg2edqNSJyBe9qi9Sa05MNnw1HjsAiqq5
 E3JhFOBv0m4pEc23j5aNm+uSkQA1mDFL4o67PymzzLqQVWtOQcG97Mkq8ajmYB8OBVhEQhiy9gb
 Xmr3HD7ecFka/X+gKs1dTDHNshWlC02Sp2+4GA/7A84cckLFKfBUd29Ks8gjb5n4Zmd0hFQzTdm
 6Z02A+lyXcy1LXGkz9FDkFsSKamTyVN0T5cBKU5KmqVnltQXigZhK/DbbjhFmkoORk/2ljY8YUV
 dD3gNySuVS5b3xzYRvut/hmSUrTNgNTuf/jr/KwqxMWUXXsxI5VOkpkOOdDUOwf6iWOduQzvBHu
 0tDQpoY1pp1e80O7PUOby4gqYzQhfsRgKQUOsM6WfA+HDY/gimgx4vkrHKI+RIFeVqdsej0YEtU
 xezKAnCck/hx/4uWe1iMoezsloWvQw0vvfLOo2YQg/kXIgfa3JxlN0OjmBp+abF2ekqMzT0TPXj
 p7xB663xI5JE8WGawWfp8xWvhb3mf86T7AzmajpSubFWJNHCcsgvVgBSoeQykdMI759sv0jf
X-Received: by 2002:a05:600c:6708:b0:4bd:940b:dfa0 with SMTP id
 5b1f17b1804b1-4bdcf8e3473mr358674655e9.25.1798554183490; 
 Tue, 29 Dec 2026 06:23:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.23.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:23:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:49 +0100
Message-ID: <20261229142250.562226-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 5/6] support/testing: add python-matplotlib
 runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test draws a plot and saves it to a PNG file, with the Agg backend,
and to an SVG file. It needs no display and no Qt.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v7 -> v8:
  - New patch: a test of matplotlib without Qt, split from the Qt6 test
    [Thomas Petazzoni]

 DEVELOPERS                                         |  2 ++
 .../tests/package/sample_python_matplotlib.py      | 17 ++++++++++++
 .../tests/package/test_python_matplotlib.py        | 31 ++++++++++++++++++++++
 3 files changed, 50 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index eaf450b56b..9565b850d4 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -281,7 +281,9 @@ F:	package/sunwait/
 F:	package/sysdig/
 F:	package/uthash/
 F:	support/misc/Vagrantfile
+F:	support/testing/tests/package/sample_python_matplotlib.py
 F:	support/testing/tests/package/sample_python_pyside6.py
+F:	support/testing/tests/package/test_python_matplotlib.py
 F:	support/testing/tests/package/test_python_pyside6.py
 F:	support/testing/tests/package/test_qt6.py
 F:	support/testing/tests/package/test_qt6/
diff --git a/support/testing/tests/package/sample_python_matplotlib.py b/support/testing/tests/package/sample_python_matplotlib.py
new file mode 100644
index 0000000000..789e133512
--- /dev/null
+++ b/support/testing/tests/package/sample_python_matplotlib.py
@@ -0,0 +1,17 @@
+import os
+
+import matplotlib
+import matplotlib.pyplot as plt
+
+
+def plot(name):
+    fig, ax = plt.subplots()
+    ax.plot([1, 2, 3], [1, 4, 9])
+    fig.savefig(name)
+    assert os.path.getsize(name) > 0
+
+
+# Agg draws to memory: it needs no display.
+matplotlib.use("Agg")
+plot("/tmp/plot.png")
+plot("/tmp/plot.svg")
diff --git a/support/testing/tests/package/test_python_matplotlib.py b/support/testing/tests/package/test_python_matplotlib.py
new file mode 100644
index 0000000000..4a9fa01ea8
--- /dev/null
+++ b/support/testing/tests/package/test_python_matplotlib.py
@@ -0,0 +1,31 @@
+import os
+
+from tests.package.test_python import TestPythonPackageBase
+
+
+# gitlab-runner: large
+class TestPythonPy3Matplotlib(TestPythonPackageBase):
+    __test__ = True
+    config = \
+        """
+        BR2_arm=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV5_EABI_GLIBC_STABLE=y
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_MATPLOTLIB=y
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="250M"
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+    sample_scripts = ["tests/package/sample_python_matplotlib.py"]
+    # On the first run, matplotlib builds its font cache.
+    timeout = 120
+
+    def login(self):
+        ext2_file = os.path.join(self.builddir, "images", "rootfs.ext2")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-drive", f"file={ext2_file},if=scsi,format=raw"],
+                           kernel_cmdline=["rootwait", "root=/dev/sda"])
+        self.emulator.login()
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
