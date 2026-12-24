Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B66606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WOCd1a3c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ekU6SscL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5D9A80AD3;
	Thu, 24 Dec 2026 06:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CWPdweww_LD; Thu, 24 Dec 2026 06:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BEF5480FFB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095477;
	b=s1AXlQnH9CbLYrUC64Pt+h69UroUeUxtPoyn0PkOC0DW9TimvimBox6+4Km2ZySjOjfX
	 5J/2960zNZR2uSPbwPFmBlooiTkc7Q8AAjYv5CDiP6bqwvEjTmEbdU9vT1aM5gkiJLZdt
	 9DmfITh53Ua9IZQqkxNjfHZqTkeFLCBXGVhWBYFi86GOQtGGF+JsiiCXBwbE5ZpmKd4Qy
	 Ebj0QyhLhcflpmqq7BwYmJ/Y2hb+zd/NPpCwYgVosufWK4pEK1OKaiIrhI5UaR+UGxpgi
	 Yi0nrt49jMFB19k0HENDlhX9cljjhULirq1wGKWsdPcZN8nAlyhN5XMXg1StgTFqnCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=F9xFhuuyC01D1lTDBD5lLfa/sXJMmHv4vSIxaFEoBQU=;
	b=VBjruyu+q6xSvLNTlWXIOVIp+FunN64YDeIrh3Ktis2w8v4pQyJm5c+9tAG5x5XrdXgL
	 AVEYpdYF33joNC7zFhICrCexI3k+WFNTCk+0TmqE53EsvCMu8DoGqXyEbFUyp6NpuEHW2
	 12UcmHzoz3pBggqMnoSL5VhCgDMEVfT/6eEIrDM8mmCmnjgO+UAultUU0EJ8x34CFqI64
	 61eMe7BNRX+UgW1mAblhJVOC9EQjXCqUXkkJIHPiYCHEbroVXaEjJ896ZtZwN0T3vQJYn
	 fNb8L9ZWnOBWHSZaihGSvjTtPCXu7/DWYf0QHgVhEqwMCWqRjhKxamPQaJ8y0wPij2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095477;
	bh=F9xFhuuyC01D1lTDBD5lLfa/sXJMmHv4vSIxaFEoBQU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WOCd1a3chmelkLYC99sffsjg5XByC5/PLQkLRqxccblyIMB7WjaTPRbtu0fabMYgw
	 E7kkzkaug9gUrcgCj13rCzm7sNj4EKdL/YxoAtVcaPUHaZ27ycaQsZBIOy2hEvNMqN
	 oQlZNlxnmecA56lsP9UwMNOBT5BNNWCMh0n2+LaQ8CWTFSFUoCtE8g3NDN2Q8TbvKk
	 YUp8n20PIsflbnuZ2B77Wxpzn9ui7G2OGWj0o8DhTBhrC6KZbUreDiErjHMqyRbq5p
	 +daiLFJ/kJuDswEvzj3rV+YbM/1ur2Imh9FF2Ni4q0HaZl4NcjsxvpD26J+Wfrm23y
	 ovu8DbcngVZaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEF5480FFB;
	Thu, 24 Dec 2026 06:57:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 157FD3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF95E401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mFqj8VsKXx9c for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 65F784008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ekU6SscL
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 65F784008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:50 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcllxIOnOiOfWgclpx6MIQ; Thu, 24 Dec 2026 07:57:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095470; bh=3wzQ5cINtAoLlrSQJda7zUZuS1u4ZvqJxA+Lhu9/zFw=;
 h=From:To:Subject:Date:MIME-Version;
 b=ekU6SscLyruKuJnLCLB5CS9DF74QRnhrPV598yg0Y7vQHOkbk+V6Mc98ZF37qfYpm
 7Ai+B8iMf7DUN5ysYa0+wV7L4abPKf4KgMMTze6EkiOaWJBJMyw1Jvu2hru5JTJqfl
 uMq+xxSiL78EpWjxfzeMQSTXe6GR7qOnkH7PPORPTx4V3K93+9S3YH4smD+9rF7ME1
 8iMH95ggjB6pTiZrQKzeZnCCLg+qVYXajy47GtOap+MSM7UIinTJxbSTojOPGFWIq6
 z/3osno6xo7SWMCuzSqyEZEDWZqfzHMhwNh4nCDd717BLK/uAmAiZe+NxBGh48n1np
 BRY5frCpOvmeg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Anand Gadiyar <gadiyar@ti.com>, Bryan Brattlof <bb@ti.com>,
 Dick Olsson <hi@senzilla.io>, Dinh Nguyen <dinguyen@kernel.org>,
 Jagan Teki <jagan@amarulasolutions.com>, Julien Olivain <ju.o@free.fr>,
 Roberto Medina <robertoxmed@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Xuanhao Shi <X15000177@gmail.com>
Date: Thu, 24 Dec 2026 07:57:42 +0100
Message-ID: <1dd6bad1f1aee1578b5358505ab7b31e97728df1.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMPc73nV4FMPAaJLBYwHNVpgHnUDZHOf0m9Q6deuP+2wkswJ/LbPgfI3NxslCIYE/mjfZXYq22H9tcD6QIuRlM9eZAKyVkeRqOsJYGsgLfjoyNzIHRRC
 vw1yp2nlaPuQtFVqwrZT/FnXLdijdAC7fYlE+dS7OuWDvlCHcop/TUlJC80SdfXs+b0xw4Y6hiVyH0+cyon0ly9+8UcL6pISABXcmbftDw5PCiRfC8JzAgNe
 cmedFlHwX7/7tMokC4gLr0zc+I659tomyq2RMLuJoXS+9RA5uGFAKR4UE/klDQb9bidPVSIpeCMM6hb//CQuHimyLFA5OS+WOz7ctCdVq+uSgOhlbPwM0CEG
 It/MHwaY23pi/5mh5hETAGovTgkbG8dZoiHG2S7N+MVs5SnFfhilGxuKZvFfVuLZP0lBh2JJjm4rrDkT5Ntgq3U69gzEAbuRdk4Va0ubgAn1ZOHKoIPwVcEo
 BcRAkwiee7hRFdHRVg4/8owkXkqzCtNKJ1GdMlto6iZwn4JlZcX6/B0A8b2sMHT1RDIAJMfSNUhN3AYSOAZWgGla2xYFlWwELkPjxw==
Subject: [Buildroot] [PATCH 19/21] boot/arm-trusted-firmware: fetch git
 submodules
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v2.14, TF-A uses git submodules for some of its libraries
(contrib/libtl, contrib/libeventlog, then contrib/libtpm and
contrib/mbed-tls in v2.15). Since v2.16.0, libfdt is no longer
bundled in lib/libfdt but comes from the contrib/dtc submodule,
which is needed by most platforms. As our git download does not
fetch submodules, building v2.16.0 now fails with:

  lib/libfdt/libfdt.mk:11: contrib/dtc/libfdt/Makefile.libfdt: No such file or directory
  make[1]: *** No rule to make target 'contrib/dtc/libfdt/Makefile.libfdt'.  Stop.

Fetch the submodules when TF-A is downloaded from git, i.e. for the
official versions and for custom git repositories. Custom tarballs
are left as they are.

Versions up to v2.13 have no submodules, so their generated tarballs
do not change. The tarballs of v2.14, v2.14.0, v2.15.0 and of the
Altera vendor tag used by socfpga_agilex5_vendor_defconfig now
contain the submodules, so update the hashes of the boards using
them.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash      | 2 +-
 boot/arm-trusted-firmware/arm-trusted-firmware.mk               | 2 ++
 11 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 5a935a0d16..251ef73b61 100644
--- a/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/altera/agilex5/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  59bed1328131f1eb1ee10f16c94d8f0bbf5600d7573d42d0cf987b8edffe2f6a  arm-trusted-firmware-QPDS26.1.1_REL_GSRD_PR-git4.tar.gz
+sha256  286cc8ec0a985f8721ae488e4ded2e1a733038980f0473272b7dd33fbd8885ef  arm-trusted-firmware-QPDS26.1.1_REL_GSRD_PR-git4.tar.gz
diff --git a/board/arm/fvp-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/arm/fvp-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index b52b00722f..4cf471f5b2 100644
--- a/board/arm/fvp-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/arm/fvp-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  a899100d9d92ceb1290fd4d61f5dd3b8af6b0e937cebc3c711cb514ac5acfaed  arm-trusted-firmware-v2.14.0-git4.tar.gz
+sha256  882e83971741ab2e4164837508804681c1261c8e624f7f467b2be44a59f97688  arm-trusted-firmware-v2.14.0-git4.tar.gz
diff --git a/board/beagleboard/beagleplay/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/beagleboard/beagleplay/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 2e24bcd0de..09208fc1d0 100644
--- a/board/beagleboard/beagleplay/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/beagleboard/beagleplay/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+sha256  aebab07dfca6275720030d525953f0872eee0d588182f70e96b7f599b6e19fe9  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/board/firefly/roc-rk3399-pc/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/firefly/roc-rk3399-pc/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 0bf70b5542..6b5f60745f 100644
--- a/board/firefly/roc-rk3399-pc/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/firefly/roc-rk3399-pc/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
+sha256  b37f1c23fec6c390b1f6a9e83c484148260aad869bb4719b54d5bce7acd90125  arm-trusted-firmware-v2.14-git4.tar.gz
diff --git a/board/freescale/imx93frdm/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/freescale/imx93frdm/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 92b3645fb7..7548e94510 100644
--- a/board/freescale/imx93frdm/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/freescale/imx93frdm/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,3 +1,3 @@
 # Locally calculated
 sha256  c7b92f0da1a154ebabd4425a1627a726d8e0206e8b417d8c87b5a9636b52a3e5  imx-atf-lf-6.18.37-2.1.0.tar.gz
-sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+sha256  aebab07dfca6275720030d525953f0872eee0d588182f70e96b7f599b6e19fe9  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/board/pine64/rockpro64-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/pine64/rockpro64-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 0bf70b5542..6b5f60745f 100644
--- a/board/pine64/rockpro64-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/pine64/rockpro64-ebbr/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
+sha256  b37f1c23fec6c390b1f6a9e83c484148260aad869bb4719b54d5bce7acd90125  arm-trusted-firmware-v2.14-git4.tar.gz
diff --git a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 0bf70b5542..6b5f60745f 100644
--- a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
+sha256  b37f1c23fec6c390b1f6a9e83c484148260aad869bb4719b54d5bce7acd90125  arm-trusted-firmware-v2.14-git4.tar.gz
diff --git a/board/ti/am62ax-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/ti/am62ax-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 2e24bcd0de..09208fc1d0 100644
--- a/board/ti/am62ax-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/ti/am62ax-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+sha256  aebab07dfca6275720030d525953f0872eee0d588182f70e96b7f599b6e19fe9  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/board/ti/am62px-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/ti/am62px-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 2e24bcd0de..09208fc1d0 100644
--- a/board/ti/am62px-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/ti/am62px-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+sha256  aebab07dfca6275720030d525953f0872eee0d588182f70e96b7f599b6e19fe9  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/board/ti/am64x-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/ti/am64x-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 2e24bcd0de..09208fc1d0 100644
--- a/board/ti/am64x-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/ti/am64x-sk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+sha256  aebab07dfca6275720030d525953f0872eee0d588182f70e96b7f599b6e19fe9  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index cc4785801c..83da9ad9e2 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -18,10 +18,12 @@ ARM_TRUSTED_FIRMWARE_SOURCE = $(notdir $(ARM_TRUSTED_FIRMWARE_TARBALL))
 else ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_GIT),y)
 ARM_TRUSTED_FIRMWARE_SITE = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_REPO_URL))
 ARM_TRUSTED_FIRMWARE_SITE_METHOD = git
+ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES = YES
 else
 # Handle stable official ATF versions
 ARM_TRUSTED_FIRMWARE_SITE = https://git.trustedfirmware.org/TF-A/trusted-firmware-a.git
 ARM_TRUSTED_FIRMWARE_SITE_METHOD = git
+ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES = YES
 endif
 
 ARM_TRUSTED_FIRMWARE_LICENSE = BSD-3-Clause
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
