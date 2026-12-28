Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3538606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OUU0bP/4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GJXFM7v1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A595A40573;
	Mon, 28 Dec 2026 16:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id plRL23NWoYIk; Mon, 28 Dec 2026 16:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CE93040581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474216;
	b=eHLBmJKkP6Ymfz2deRwXxRMJE7qyjOKBacJ9XBIvirn0HmYTW7ckatOEwaBJ3mZ4RX+J
	 fw7gTFv1M4x4OiEpp0UR5lLhUy8Yfpp2Xb6o0iduoohckMOj27PoG0qUxN2+ixBTZzPzp
	 shAx0MysxUE7wNw15J/xYDBhHeqSv1feBFEF7FwKNC39PLe2n2ol/bqOzun/vP4tUh9dn
	 wCxNb6hkeLBDhtbTetrOMc4xoXkijeW0G+LOzXREqd6/5S296JqlD9kWQYibVUWNayqYL
	 6kdJfPGP11Ih5vuCpgZt2d0GO3Xg3GgLhPKfCIWWpizpnTyP8jz2BE8cOP45TUs9JIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CpLkmd/uQPKL2QX+UUNA1jVGMIxq7CpEY653xAoWFxE=;
	b=QhlCGRTA0wjRyg4UQkYFElsZFetFvinCK3KevTnIXWOEe96z7W74CMfO9zlnHyrOiC7/
	 lWqLz6Aef3V4b+F+EDXNMQ2Ilg6axFIGWpN8enoHNZ4ekbkPsEfJ62wwc2FMhNkn5Gojc
	 rrrs42s1hWAfb0IGH7qep3QanigwNXeDl4vH6ECA4eQfqRYqAV80Zpfyb8qgiwN7i1sl2
	 IsUF/sDoe4AP2oN+UVdwZsbDk1mO0mkcICi/H2O57jyODANFCBPR3+ney7Tgr8Ya0lN0m
	 Y56C/YrVbX4CPJIQTmkS/wXd0WdD3wmnWQ/UWb4259cfJH3hKcPg88j44H+bM2Sh/2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474216;
	bh=CpLkmd/uQPKL2QX+UUNA1jVGMIxq7CpEY653xAoWFxE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OUU0bP/4Itwzr4ZCKzVmgLaTf3PZwgH5SA8DRXCqD9elXsU939Lec4jj63E/GY0Xj
	 Z81M/Ghjvbau6TZpYxQxtlzsvxl4F767gehKEusSAFUMdLx9uaqO1T2U7ZIZrZFkpo
	 zRjdLnc3feijxaxXbMC70nb4h7U0DUE1lh/IORIimdPxb/1RdOM8CykudFbR2d+/oE
	 e8HXK4PxKpHXWL2Qw/vcLjv+dYdi2YNw+D8cnA6IyXQGF3f0MK/OaEW/vLfn/X+/5p
	 flPaPjRr9Twiyq0L0WW9PCC7TbdsPj1LKMoTVGpV3kb+TH8qUrPs+aatBUPJ4doydW
	 TwcVcUlXPajdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE93040581;
	Mon, 28 Dec 2026 16:10:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD7DFBEC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CDCC5809C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vOjklbwhHifr for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 10E2F8082C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GJXFM7v1
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10E2F8082C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDIVxLFIJFYYXiDIVxZmmw; Mon, 28 Dec 2026 17:10:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474207; bh=YBzjDhsutrMKPzRHZkq6aQlZ5fWYFuesvd/i2XcCT7s=;
 h=From:To:Subject:Date:MIME-Version;
 b=GJXFM7v1GtP4l/CbWQZ0SBrEA0+aXaApOjnaLn9DGyEIqdybIoQbGhNtm9OuRwno2
 ECyB2lHh54qderPGTJ4jE5wxn8+N87WCHDwGyEDZstp9Rvo8057lESlzJIzO3Rc1N/
 +abQWxDx3HSt2KHk281CNfUGlSD/BamNIFQrqy8c2vCWLEeezTnHoAhSPuvHqbXBP6
 CxQ5LRV6SU/guS7+BBZBKjZtiKFQW5HNuvUsMUKRGWzCa7NWopv2lFmvzd2R0tJQnO
 bNfMbWOLxU2LTt5DalbkUlf1wVm5nv+tTVmkLSrtGyBnh/Sg/vZ6AKjudgqMtct3zh
 gCqPyI+HOFbzw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 28 Dec 2026 17:10:07 +0100
Message-ID: <20261228170951.1736480-01-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMeLI8KTjDoVDUCkTcfUL3LRElooEzvMRyVzJyd2pU+U+2bukVgSdzdLmkLv2foLjL7W7DSE3dj8cP3drxYFUGWeaDY7R3KGkmygNffFm76jQRtUWNwi
 nvOzEa0Eo6pNrp5q0beunorxeqcqrBBqjIoCorQ6w+uRQpxBz3DQLpYagzBSy/uPwq9WvS4timfb6H0uixmhGaht5oYqNMSKrRlymnV/1Z0plhCLGMEB+/Ub
 SQX05hSfblXodTGJgvrzo4E9RF46fOGleLroJ5at2Rc=
Subject: [Buildroot] [PATCH] package/vim: security bump to version 9.2.1616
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It fixes the following vulnerabilities:

- CVE-2026-160590 / GHSA-7xr8-23mp-36rv (fixed in 9.2.1606)
- CVE-2026-160589 / GHSA-jph8-cmhh-37fc (fixed in 9.2.1607)
- CVE-2026-160591 / GHSA-f7c2-f595-5frh (fixed in 9.2.1608)
- CVE-2026-160592 / GHSA-jjw7-3x6c-rj82 (fixed in 9.2.1609)
- CVE-2026-160593 / GHSA-fp5m-83jm-j4j8 (fixed in 9.2.1610)
- CVE-2026-160641 / GHSA-5q3g-mrj2-w34q (fixed in 9.2.1611)

See: https://github.com/vim/vim/security/advisories

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/vim/vim.hash | 2 +-
 package/vim/vim.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/vim/vim.hash b/package/vim/vim.hash
index f3a6dd0e35..a3b9a40a2d 100644
--- a/package/vim/vim.hash
+++ b/package/vim/vim.hash
@@ -1,5 +1,5 @@
 # Locally computed
 
-sha256  9e404c8faa78fbdce286c812ab5c39218d165ee06a744b8db7f37f776716a3d9  vim-9.2.1563.tar.gz
+sha256  52bc163efbe5c23506245b013ec35b3fcc9e992211ca4321094f9e953fd3f52c  vim-9.2.1616.tar.gz
 sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
 sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
diff --git a/package/vim/vim.mk b/package/vim/vim.mk
index 4204de835a..efb57cb652 100644
--- a/package/vim/vim.mk
+++ b/package/vim/vim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-VIM_VERSION = 9.2.1563
+VIM_VERSION = 9.2.1616
 VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
 VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
 VIM_SUBDIR = src
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
