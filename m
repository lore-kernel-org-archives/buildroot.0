Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F020C606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bFU2oKDw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IPKzWEk6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC7E660AB4;
	Thu, 10 Dec 2026 15:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gP3y2akgSfEE; Thu, 10 Dec 2026 15:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65EA160A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916888;
	b=XwzRn3C1pSoXfsorY7AAMgwt9NmAaPrV3d1Gd7a6aEGPWKdO8/8lBKdihLf6+y1oY+zz
	 iI4J0K5PTa8iaEZTSRNdUeuKTfEoX4qFcNm+n/RlFasAfjaeNjJMlv861zx+MfevpXTKA
	 btA3QKXRTKmFPVOOYcOBmLt2EsIRIhv2sHHxkwUtgF/yr0ZDmpMJM/3qNcQonx3E4I2cl
	 hxDTehSWLllsuBfdW5ktYI/3Td8FISexLDUgabHtmEJEzt7MsEcUedq9qYI4ucK19Fyzx
	 qXyYyo8nEn7uQmVlpL0CXdbRdZxVzYgR9JbSJd+gF6IH3zYK6vKgCqjkHmx02ay4Dyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916888;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yxqj0/CLt80Hj3JmAGKivnwCR2+BXFKPVTpuw0Y4+fw=;
	b=Ks862FxKOErzZYD2h0aZGqYiWaLXHCewuCehK/+ePD2Z0lssG0k7Ww976qGzzMoQxL+t
	 hLOIg91bfns5oalosBeRJxJrs4Vmm9QvSGlNnpGO+zEYKc/kuvQqLKBXuH7wt6jbw96Eo
	 CbNJ15Fqzt3siHnPRurFwW9xjoMT+SyKV79xvvdkakgyYhlgqmGY2yOj6gm6qo2RUFZRj
	 sdMT80hK/fYCbJi+WIHT5HED4Zk49YHm6qEKpGfc8HClh83CtslgDAe5L3MuK1ERQAbpt
	 8nUAHKfEVDabjD03iajc+3PW0jWAHYgeIsMHqEITDvVtJyChOVCe6TDVGMTDs2ZJypw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IPKzWEk6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796916888;
	bh=yxqj0/CLt80Hj3JmAGKivnwCR2+BXFKPVTpuw0Y4+fw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bFU2oKDw6bT2LQVGfYkdC9xMkNqgFBnLGqZVFIumofM/zWcsefK1fomPMr6iqQ7Oi
	 Hj6HZqWFYCMzM0bPzLOLqSPKwzNhAs2CPnX88HUCOpcCVPDSTwwuSVPLHcwOkDgQbA
	 quoSerw9ob/DXH+a+INEza6ekb3VVRpKgNZF+lh0wiywmc6Z0egRAU23vonC3zJ+Kf
	 ZHn68qDtDPFhvWXKwnoui7OiIwIMN2DcR8TZqxexRdCKG85kh2UQB+/hyIfz6Y2/bC
	 oUGoFbsWfRAhcYrsxL7T7u+x5jI2s8nOz3jGD1aulj/5PlkWGNwb1buW7lJ7LgfTYl
	 h4wGbWrvqsrfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65EA160A58;
	Thu, 10 Dec 2026 15:34:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A1FDD478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:34:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DCA460A58
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:34:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e5zVZbhDaN_8 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:34:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4584E607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IPKzWEk6
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4584E607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:34:43 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgALxB0PnFYYXbgALx4aHb; Thu, 10 Dec 2026 16:34:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796916881; bh=kWSSPjRoddtZyqnvLvnUIbo9DSrIs8qp7p3M5W+2OrQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=IPKzWEk62e8fOzXQXeKXOVqvNbYm48Gzd+UIRmIvGMcrzRDm3iNYXUVtdD4aINR3I
 U64LKSgrmwRUQ9NAaaF/n5NVkMbC8qSRRY2OhcQU/T4It6/w4n3rU5Q6RQ75psA4rM
 EOVeKARp66vh953UtX+pTv+2mKfa5UrCXpWulerLwP//pDhwhfycRXQdjenB+Lqp3l
 t78zzBZRiVG7aorZZfWe+HhmJLlEdchZ7TGhTFFVENR5R12XBKXnOIYNvfZeimrIEU
 Qx8vB1h/+fMZOhLiul+b+jYgtFRqyspaKFccdatMyFbzZVz4Z+Od/ixMpdxQXltZjz
 X3Kclkd0q5jxA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 16:34:41 +0100
Message-ID: <20261210153441.4119161-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfADP5yXAkjijxmMgA+sFU+qbqcc202OWI+nerE5NZdojYFZ28xpz3mAnLimB8VR6A7Qxmmd2N02/eN7VtK5Pa3Lq/OdIKjee3lqEPBKOU0h8UeOoo2lA
 UArm/L45+KyTxrZAsNiG7TxylyHQOEyHx1RGRnuBGZ3hlvOB/kEplmr/z6RhN7qQIGbFqiw5XkL5LfrUIvtJKMX4QiA12G2PSSKY2sZeVTyuTbLl3QVG5+xr
 5oOiV1oqQbChPMzLDJjY+KG303qj7OhooslONfGImJ7wI/H3fc440BmTpW9MMVdz
Subject: [Buildroot] [PATCH] package/vim: security bump to v9.2.1509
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It fixes the following vulnerabilities (no CVE IDs assigned yet):

- GHSA-r77m-8m55-rpr6 (fixed in 9.2.1011)
- GHSA-vfc7-mhvm-gjp8 (fixed in 9.2.1013)
- GHSA-cvc5-p4x9-3f9f (fixed in 9.2.1014)
- GHSA-x9jf-rjm6-vxqh (fixed in 9.2.1090)
- GHSA-4xgr-vqh2-xfx8 (fixed in 9.2.1177)
- GHSA-x2w5-pj55-7hpc (fixed in 9.2.1178)
- GHSA-4vf6-278g-hq7j (fixed in 9.2.1201)
- GHSA-p99j-mfjp-r4cg (fixed in 9.2.1308)
- GHSA-26qr-jvfj-hcwm (fixed in 9.2.1309)
- GHSA-pp46-p33v-78rf (fixed in 9.2.1342)
- GHSA-cgcr-vx5v-wf6q (fixed in 9.2.1346)
- GHSA-j6wv-2276-36jq (fixed in 9.2.1352)

See: https://github.com/vim/vim/security/advisories

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/vim/vim.hash | 2 +-
 package/vim/vim.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/vim/vim.hash b/package/vim/vim.hash
index ec3e92aaa0..e7f6d47bee 100644
--- a/package/vim/vim.hash
+++ b/package/vim/vim.hash
@@ -1,5 +1,5 @@
 # Locally computed
 
-sha256  9b90b23241007b20ba89b7b00e6202008f4ff5b5278974d42aa199867c2eada5  vim-9.2.0943.tar.gz
+sha256  3d5052e8e02e106a7a707509d0028cd163832f19cf1cb3ed61de28b22ce80338  vim-9.2.1509.tar.gz
 sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
 sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
diff --git a/package/vim/vim.mk b/package/vim/vim.mk
index 623b8c18e1..a41ea97ea4 100644
--- a/package/vim/vim.mk
+++ b/package/vim/vim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-VIM_VERSION = 9.2.0943
+VIM_VERSION = 9.2.1509
 VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
 VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
 VIM_SUBDIR = src
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
