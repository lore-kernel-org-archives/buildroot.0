Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC23F606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rme3mCRz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK0ZPp+l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C27D381FBE;
	Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ItCF0Zwbkj35; Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB78C81FD9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942337;
	b=DqMWIkLCFiA1qIsH9UThWuM00Pg275/SDQYTXzWmwGJzQb0aNQwzoNTL/EwljWi7Nkjm
	 W5NJd30b7dagWDeJt1fO9eOSE1GZ5wMwfbEDpSAJDAKoQ/3roalmNUibL+MZdd5WqYuDd
	 QU7jYmjyjjtplzIcfLmrcTK0CyL8nyPtQdVhyJUmZ2H8R+adMDun0SKQ7fOarRh3I41mj
	 CuYkPNuDuwwQ6g86rLQwG2vCOAIpbFKIoNX90BFOo/GD77gtYJODU40GlM3Tr6FjSh+DV
	 JBl8GK+N4KLkkuXDeI8ERszcu4DDigEXkmkOBfoZ/iVAwyLgGevTnxVyvO97jZpCUlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=p/X0rsZIgY5U58tYJH3Drh23h0DSL484x078jLxvALE=;
	b=fNydNY/zFtiNz2WGXFcgVuj/2UZF8m0/FsDVF53ITBoHbleafPrmnVdV+6pwwXAq9sop
	 5hC32Y/z1YBe19Lh0cvHAKSPw6Zrpnf/q+N0ep5O8HWuzRF99r46HPx2SuBeNDHUkixxX
	 atX2AHsza9UCcQN54PhdPo+zuV0tsS1czYNVoBr/sYfTOel9EDdOSbv3R0uYl8bTm4RmW
	 heEYb09UPDub5Y/K49rM1QUyEzsMMSxzSXAexizexbj3bC+zvTZ5c1iTTFkL3g/fZk7ab
	 5luLSHi+j74duCsEJcctwZGjJb2fgbw0j5jvsFkuw91u0BpH+nMFfxXKZUxkrMkSJtg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942337;
	bh=p/X0rsZIgY5U58tYJH3Drh23h0DSL484x078jLxvALE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=rme3mCRzUS9NOrkqBDBDWZ5lWEisFj+hiv1a71xxpFU0vXA6vSXcJPpT0CxYj2rL/
	 vZV9EF7IGMKaykGaz3Umrl+Pl36/HPBYitZACpqppp7tmtXiCD57jAkOnloKFw6ZdR
	 Gh1vHoqoeIvIcLIPiQ6tnNwFueFXCo/3BkBZscSZPol59jr4hMIGyZCV53hDhT1H2o
	 2Cbpg9/aMbEX7/YOvj/ytNt3V+PEUYRUj/9rVN3OHOc450kEGwtY9hjqp5PPI/YdIU
	 AymYLPyvAy2B8+lSzm5e5fHBTm7K/Hfoj7/6NZGxAdaE7SoP9owjz4OYw13MpETJmL
	 PjIslSvDM9AgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB78C81FD9;
	Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B364364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F18A40C1D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rn5KQfABkWPm for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6945340C25
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VK0ZPp+l
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6945340C25
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:51 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-86103aaac12so42237a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942331; x=1797547131; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RtSIIvNG6Mg4amOPAgHCm/6oVKZkq6z3wjJiw26d/es=;
 b=VK0ZPp+l/6dxDMdnpW4tfz2RMl3yGv09XmYEkblghqemg4JeTwwc6O1oVqPCEuTSKC
 NmOkcduxjftLgOrLQakj2qqm/MNHZ6T/uT9cZvmS0EGpOoTcb6ldJOdfHdwUvP6Zn3gH
 lfhMal/gkDKoXti7BpmUB+FBjHUOdOXCcLbGJyeFKLmE2/AmSxzFz5dLrAsPnVgmKMU7
 8dxTSJATRB60LQxXcqF23tVcrfaowl+WhSHt3oGp6ZzEpBr2sZ9kBcTxa+h08Ve7xeb4
 Jzg+fm/G2/p5t56MR5Adj3OrjEzrlkSDwwwHkFR5bMBHO8nMqbAMNDJ8Y4z+BjyV5dxv
 SZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942331; x=1797547131;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RtSIIvNG6Mg4amOPAgHCm/6oVKZkq6z3wjJiw26d/es=;
 b=E3iksMhl8K2neKDH8shsT+25S8smbmY2UZJB5ba0vj6P3vSBWXmpWGdKhomQtj+O4P
 TDbnbJS5Z9v/yFyAgQzKoLz1wn8pZuBpCctYGpDant5AUDqYrHjSatOvzNNCw0AXzJDT
 MSQk7CWrbfSlx6EVAboOtii1Ec/kIEKKTvGtX3xoTlyDSB4owAX3fO98PoQfwPCSj06J
 RbHA50yKUo96z71ltsjypWGfqWXpogYxu8fXNjjFqE13c1TmR7nXsXs1dGbaCSi29v7O
 hUjRLuOa+NN7mLGvvUt40L0fn43xEdGN8j0nOD+4lusWM+gNxpbEKAOCA9uCVQ5iCJSf
 4T0Q==
X-Gm-Message-State: APuU4Z/d/tCJaRloYUY2CDm6JvLCeW/ha7qhjvHW9e5zOJiqsvNdGc5b
 q3/3mtkyREskPdv9HPef/juc/sNegcQS627b9J4ynvKKGpBeAIPeV3C/np2H6moK610=
X-Gm-Gg: AZFdTZfy4iqbPbqH3TJFPtxQ+ST/U6L76K2pdG2aqH2B1I0xM2+erETNRoVmrZ2SfFp
 LlOSmfuZ34KaEvUwc/lNQ4F71jSYV1mon+aAK4y5Kt8N0cMgWyNPDsNn5EqXGjZBh6A4zU+7uB/
 x/qBurwb8iwFPRBvCXvECl3dR8LW3iattXjvxJtoy5XfkbfGdmw/3lnI/rVL5Xx/YuB+ApJxRlT
 o1MWGU6oa/jqB0Dm+J/w6SBRLptMvne6gKJEf1LmZAp34/Ky/05M2nNTvevNdfR5jJg0jVZf0LD
 4o1G5lr2htUDoMn12Hb6Luo8wnfix8MCdrUulOq+1VVNkVIHsBr8qhsuqPtWz0kmbs7HDW5LTWB
 fvEEhfY8p//cJfj2+YzqxFzFvfBf0CxwHSjUBeKFVCGhwz4AFs4+t7YDNQGKwwsxDpV1v+kp/OV
 YHS6LckiJ6zoLLlO7JG2TjPhXHaJ5ruGLnnmFoTcngVwFIJCevwibF0O2NIepHaRvhnLkrP0Yjc
 AbqaLQiJJ4lqUnywJTfax6RiWxRnuVjCbo+Vtr9nd+SmZ1K03oSTZk0XoFbUczMawbZM7s7Vn0Y
 d9vv8JJGDpauIHj1c9wl/O8rchv1A8xT4q7I5bMJF0YaZ/fHk8kVRPiOPMsv32x68OAGHRrCoD1
 nNx5EVTrvtIuwiqryUH2h//U3NJ5hyctWOUMukfW20cRI0U/lDectNV06bt67+o4C034Z4UujpZ
 pAKTmm9H4OZS/jRGWzEUt2GBe/gN0jmgjicVhpE7SaPcsKVXYU0ELbiytkrj26uJ6+tFN/q5LlY
 N6sbWhazy/v52/BxDZQHM6J
X-Received: by 2002:a05:6830:442c:b0:864:4f3c:dbdc with SMTP id
 46e09a7af769-8645cb408a4mr359773a34.23.1796942330999; 
 Thu, 10 Dec 2026 14:38:50 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:21 -0700
Message-ID: <20261210223840.3536640-7-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-docutils: bump to version 0.23.1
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-docutils/python-docutils.hash | 4 ++--
 package/python-docutils/python-docutils.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-docutils/python-docutils.hash b/package/python-docutils/python-docutils.hash
index fc3ae0ec80..e4ff00c68a 100644
--- a/package/python-docutils/python-docutils.hash
+++ b/package/python-docutils/python-docutils.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/docutils/json
-md5  39d10acfd1fc81b87f5de84418b88be9  docutils-0.23.tar.gz
-sha256  746f5060322511280a1e50eb76846ed6bf2342984b2ac04dc42caa1a8d78799e  docutils-0.23.tar.gz
+md5  b7816d0258f7ba2ce4a8954c9b51b009  docutils-0.23.1.tar.gz
+sha256  8a83ac8810e41228b6f20e96a183abd2460a1757f78e2603e3d4b31fe7d29622  docutils-0.23.1.tar.gz
 # Locally computed sha256 checksums
 sha256  6ab4f27c76c74f96e5e692da5944a6f82968f3bddaac5660a4aa723e70eb5d8f  COPYING.rst
diff --git a/package/python-docutils/python-docutils.mk b/package/python-docutils/python-docutils.mk
index 9de630d786..64c4f3697e 100644
--- a/package/python-docutils/python-docutils.mk
+++ b/package/python-docutils/python-docutils.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DOCUTILS_VERSION = 0.23
+PYTHON_DOCUTILS_VERSION = 0.23.1
 PYTHON_DOCUTILS_SOURCE = docutils-$(PYTHON_DOCUTILS_VERSION).tar.gz
-PYTHON_DOCUTILS_SITE = https://files.pythonhosted.org/packages/39/a4/5180d9afc57e8fca05601dd652bdff19604c218814037fe90ffc7625a50a
+PYTHON_DOCUTILS_SITE = https://files.pythonhosted.org/packages/aa/ff/f2b6db8d41a56842f480de6ee43f5112f5b40981d99327d3733731b1c376
 PYTHON_DOCUTILS_LICENSE = Public Domain, BSD-2-Clause, BSD-3-Clause, GPL-3.0+ (emacs mode)
 PYTHON_DOCUTILS_LICENSE_FILES = COPYING.rst
 PYTHON_DOCUTILS_SETUP_TYPE = flit
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
