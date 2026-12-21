Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7956C606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Fq5VcT55;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XxPEPurG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59B1680D96;
	Mon, 21 Dec 2026 17:05:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_A7q-nPoF7V; Mon, 21 Dec 2026 17:05:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89B6C80D85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872745;
	b=rrfyVGEqCzrQp83OtUh4JXLL6/LqMMkx6/8pnY/PS9pNaQK3v5+rvCJiEfhTj4ZehiEO
	 ZSpdm1Mtm2iRNG65caCbMPXOOi8SY11HCg8i50PsMz6U8x3h70kzu+CzarnApad6EypKa
	 PS0+CpyuDk/BD0MDfB6K5mNz5oa4q2CniMvrAqvqZQpha/MyUcyNFaZBNqg4LJZ5eOq/5
	 5HORw4bl5cvXEd6Sjy/+N8q48V83OjWx4UQSkoODZKrOZp5J265NRBtFgqvUSQt9MUYKL
	 IAhePdhhErH6nHWIhqpYBQYBXi+u6ufMK97PQO6ncUSB1GCc3Wp3v+MDrhkkIuJrsjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872745;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=BM9mDU8jvGiO8pCs939CdoFGKbEda6ALPqfTOOPFgD4=;
	b=YnXnfjgQAhIVymjY+QyvfiGSqjxRnLDCsdNgnMvxMguRMusMCmSPu9NaQdfE9KGUvEOa
	 axYsrJq2z7VYMnZxVouzEvt4BtOHANTMExl+6U/AthrXvaYH8PWTMFjCir+m/D70XLItK
	 ZmwZ2aDRzLdyYfOk+NMJahDOu2gMn+QtN7auCgNRWHMmknmfVsH2P7KVZdhQTht3LicRZ
	 kOfUpu23AqJtQypaCNeUb2qYoZeSDDg3AxDqDjFT/olpCrNmaEzPrFfDipUAUGHEysrp9
	 rpE5kxUmBQ6wRa1koWIykCA5OQi9KMa+dB58ZGkOrKfUTvlYvCNZi1kinDOAe6snMXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872745;
	bh=BM9mDU8jvGiO8pCs939CdoFGKbEda6ALPqfTOOPFgD4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Fq5VcT55W9gvnQ/ReWpQ45zJRYL0H3DhlasoJCUxCBDszeEgv/Abrf8DFVOYI0qZT
	 ku0iDFM3VsawkaYsHEqlbxhBJs4p8AX3MuMNdXj2tvV9Kg7jLPWUFrIZUHFmkxTk1X
	 0bdfm8AO7VengsfmddPmnWzYU5S9PtX/13iqON1Sj/2lm/r1e0L+tEydm1LXiPBB48
	 6o0ilPghxU00zXssue9AphWmsD5TWjuq4r+m9YpT6FzjBGcPHAD66pB4qW++Zflp5p
	 tvWgfHwjwbwDIOHwwxK44rH4l2JLb6Xx3a+Ifz8T2qGzbiWkDlzVvA1WdK6+wglN29
	 Vf71YmdGzp6rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89B6C80D85;
	Mon, 21 Dec 2026 17:05:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B74B2330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A8AFC606AF
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E311Kuv5yXJN for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:05:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8AFC66060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=XxPEPurG
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8AFC66060C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:05:40 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fgpOxLFlq2DgZfgpOxNZQx; Mon, 21 Dec 2026 18:05:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797872738; bh=ml4RoecyaY8VoL7IN3/xAUFLxwr774rlUFJ9IzUUZBU=;
 h=From:To:Subject:Date:MIME-Version;
 b=XxPEPurGd2dje46LGbtjvV0rg7LimhLmF9R+dnjePMraIYAjWyD6sOOclNQuGrn6U
 KniztENLypzQxZ38LkF7jHqMxylxgk4UFjkPAIi8IOLdbQhKuGpPlq+JW4VdzpNzQz
 kAYQNLOHJBBCsR3b8nkFQtK6qcHOCbJJh9CTy0L850xitrCfn1b9YHhPOitsO6qSuy
 MLASrNKoOaBTJaxig9Acd5bYRJGo9KAX741nm5GoPqCh1PTgyRHzLWy4KiUolKOYht
 QeIX5QyI4vZq5EAHOwkXy5yZ0iKRZlAU3iIUjhkj2KvTSLX2Q6HWLldFJyppW/U/18
 Ux0grMMWAqiVA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 21 Dec 2026 18:05:38 +0100
Message-ID: <20261221170538.2149831-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH5RSHP2SS3yBcpwTTn45UcPBQIPsdK2ox8B624CkB4Qr8UGpz2A5hi0CKYRCMgE7D645eYOJVVs+FAtVpfdn/Bc0/e5Qwb29PJPPgxyniGJE67I1GwC
 oHSW9UN3enDmD6A85u6l3rm96Czw6ITgB3BXvNKTDwUqm7ieXIrsfJR7eCopw3RkDIQaqHhHiJ03dWWIobyCbY5eawAgvcxqp2qqD6vFZT60QQ676dsikmSJ
 0mlBg5nImdAw/8bEHJo8Luuc/Sc8qo0pKDmg5DaJgDk=
Subject: [Buildroot] [PATCH] package/vim: security bump to version 9.2.1563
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

It fixes the following vulnerabilities:

- CVE-2026-154491 / GHSA-hrrc-wp6p-3mc7 (fixed in 9.2.1540)
- CVE-2026-155334 / GHSA-2x85-p3fc-4wmv (fixed in 9.2.1541)
- CVE-2026-155335 / GHSA-f3v7-jmv2-27hx (fixed in 9.2.1542)
- CVE-2026-155336 / GHSA-p5j4-cw3q-3rm2 (fixed in 9.2.1543)
- CVE-2026-155337 / GHSA-32ch-fj3c-5m5h (fixed in 9.2.1544)
- CVE-2026-155333 / GHSA-vm8h-xq7x-9f6x (fixed in 9.2.1545)

See: https://github.com/vim/vim/security/advisories

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/vim/vim.hash | 2 +-
 package/vim/vim.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/vim/vim.hash b/package/vim/vim.hash
index 8f5059dc2b..f3a6dd0e35 100644
--- a/package/vim/vim.hash
+++ b/package/vim/vim.hash
@@ -1,5 +1,5 @@
 # Locally computed
 
-sha256  09da98db231b37235f0f87c275d6dab18912c681e96848c56564374eb56ca6b0  vim-9.2.1536.tar.gz
+sha256  9e404c8faa78fbdce286c812ab5c39218d165ee06a744b8db7f37f776716a3d9  vim-9.2.1563.tar.gz
 sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
 sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
diff --git a/package/vim/vim.mk b/package/vim/vim.mk
index 17d6b4d5a1..4204de835a 100644
--- a/package/vim/vim.mk
+++ b/package/vim/vim.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-VIM_VERSION = 9.2.1536
+VIM_VERSION = 9.2.1563
 VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
 VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
 VIM_SUBDIR = src
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
