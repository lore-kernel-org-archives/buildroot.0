Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E66606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d3K8oKKl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DzeJs/TK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 387D981ECB;
	Thu, 17 Dec 2026 14:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LMakZWqM2nRI; Thu, 17 Dec 2026 14:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 758AC81EE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797516713;
	b=az0G9qhSBV0ksaOhWtyj3rYcZ9k+YrPp5hmY9AysGbIg4Qbw+Fu/TVuoq4A2tCyW+Rve
	 zvPulZe+jZP5xPeycIg+admtrug9fjPxadUgTjPXv3NvRvgRJZDZdHUkSSoHDWr3ODcWU
	 LOFyA8TpYahevTc/ewdN/BXE8lmTmko42CYspD+it5eaiIiZfbxU0PeyszJFLyWZ7FuJE
	 kdkA7WSP/ZLX/rQ3IKhHNL4o+Zk9GTrJI5v+Heo0Np7BBYXsCA4KV9gO62JLk6XkgEDq/
	 sTcOTtx1AD9BW0mwNVB7+hgLqvYaDVLwdbv8SBwWuni0HBb5017+gRlfAn30AUpzncw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1xylBOBrRHIlCuSW2ZX0IMv6TRG4gIsitwuksbzFioE=;
	b=bOS5AdLQovnBZOngRg+Zx7vqlpfIFqaiR5dLqLOyct2VBROG1hpElPcVms1WWRRDWFZR
	 PamN6H2pqPd8RtinfvPdt5Hs87k2gsNdjlpy+8dpRIlEAqr7XBZ5/ya8kt211L8rdDQLY
	 ex5alBhiM+xpskLrRJfRny7o2bMODNzsYNQU73HEk42CTcYB0aNXerMA2I8Aw9E2H4ACB
	 YNaj10fjRQ+zI+eJ9byGvw5U8FU9sPPSl5GLHcRlmPVesS6BocfxIRYyYJt+/mkdV9EWa
	 qR/JCZ43P72BiuEk3KKuCRUSOLjFfrZBZAmNN4PQXVhhgYw5tlXn/eRQjc3jniQg9Cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="DzeJs/TK";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797516713;
	bh=1xylBOBrRHIlCuSW2ZX0IMv6TRG4gIsitwuksbzFioE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d3K8oKKl6m2QyguJ/pOEtzW1ib5P2tq6j0Gtd2z3uYipt+f7OdyADIEW9ZX8mQ+hf
	 AT+F1YYn5xgPABbGr8nq1HNGIzLTzlpC5CTw11IpSBIaSANMoWomt6Wi2Cqih9RaQt
	 z1hC/aCtYbflgpGkCQwnJHNrJiKs9TUTBPZcZrLy/HFlu2e5EhfJe9Rj4FokLSLAU0
	 tem00mWZuYV4j8GipBuTj0fA3TyIdpnOxmlu/FrcRGW5Q4oqQIycMtKjRK4NaHAW9r
	 YCuI2cznycZ7KjzJt2YYtrI977XDuKholcCac6gDzDyHBuNFifyRzZ75Q5O0pyKH1r
	 oGfqAA+oBUaRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 758AC81EE8;
	Thu, 17 Dec 2026 14:11:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 64F50F3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4B17481EE8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9thgvHjNx-y for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 14:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA45281ECB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.148
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.148;
 helo=smtpdh19-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=DzeJs/TK
Received: from smtpdh19-1.aruba.it (smtpdh19-1.aruba.it [62.149.155.148])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BA45281ECB
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 14:11:49 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id eCCxxuQu51OaIeCCxxbEF0; Thu, 17 Dec 2026 15:11:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797516707; bh=6UDWBdyJJtd/FSKK2t0fP8hUJlVrAxccGi7K2/LKorM=;
 h=From:To:Subject:Date:MIME-Version;
 b=DzeJs/TK9aE6M4GmmUcVm80SbOvjYKk5xMaSRAE3P1107c+340svKpNcC/mcM6NNO
 ZtwB6mv7mQFBs9rBzojpB+iNSNQq7RgU3lLxp7ISaX784jasknzljLRWW6Ncm7RIDh
 I+nUfGb180ILNSOJOw/rE+IO+urbq6Fg6wRDzPuC4aXzbJRHaGo5kBaFc6qta0p2aq
 bFAZ5/kcIdP6pG8DOuJmUSNtkc3ZDmCneWBRbcV+47o7l6rIkIT5rascKdL0bd3Nin
 DW3AgzY0Pi2CeRg53l+2KoaM+aKxix4DH96ql36X86+8DFa0e0/ubx78Gev5tNrgeP
 CEpeJnoo9rWEQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 17 Dec 2026 15:11:46 +0100
Message-ID: <20261217141146.3481299-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJCbrjnpnvoUVhGoJA1ZRz2ZgenUcXUN7Hx4avqPKz9G4z+d6LJgHzYzMwz/siYpSQ9udIvE92oz3cmBfP6TgSXWBJawtDtvhym2PCKr11aeESMP7iYy
 DLfstnxfID5rTtUQzE3uTZlwKB9WBkW2hgZv2GDqSn66xWtQhTSdtzk+exlhw+9GGKlrOqsUhVCZ4ctzBHkd3u5SSJ88eepCa1QQgIPM6izFMpIHv6yemMQ+
 SrvZ0+7Ge/BvJu1P+zmnra9wLhZ4WRvSaB/npZz3RSU=
Subject: [Buildroot] [PATCH] package/vim: bump to version 9.2.1536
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

No security advisories were published between 9.2.1509 and 9.2.1536:
https://github.com/vim/vim/security/advisories

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/vim/vim.hash | 2 +-
 package/vim/vim.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/vim/vim.hash b/package/vim/vim.hash
index e7f6d47bee..8f5059dc2b 100644
--- a/package/vim/vim.hash
+++ b/package/vim/vim.hash
@@ -1,5 +1,5 @@
 # Locally computed
 
-sha256  3d5052e8e02e106a7a707509d0028cd163832f19cf1cb3ed61de28b22ce80338  vim-9.2.1509.tar.gz
+sha256  09da98db231b37235f0f87c275d6dab18912c681e96848c56564374eb56ca6b0  vim-9.2.1536.tar.gz
 sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
 sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
diff --git a/package/vim/vim.mk b/package/vim/vim.mk
index a41ea97ea4..17d6b4d5a1 100644
--- a/package/vim/vim.mk
+++ b/package/vim/vim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-VIM_VERSION = 9.2.1509
+VIM_VERSION = 9.2.1536
 VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
 VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
 VIM_SUBDIR = src
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
