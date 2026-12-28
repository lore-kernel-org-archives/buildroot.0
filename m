Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EB8606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bm8azLgF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C62740545;
	Mon, 28 Dec 2026 16:49:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ucAbr2mTOtpN; Mon, 28 Dec 2026 16:49:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91953405E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798476540;
	b=qIdiPP1vq3uKOV2f4uGjFrsz0IM+HDFpr0Kq7Qqt8mqm02QbtHzJcDw/iKrj3ObrxTO/
	 0CAVuK/GmBn3jObkvcIgpDq7z0gpQMBHeBIsSwbwVag9XczlLoXw4DUf7lQJ9OiBWyjgr
	 U9Vmml7H8C1h5ACRMaBvkkb31XHOofoqtIR+gLN2twgigO2LhF7BDsZI7SHNhp2o/lTNz
	 IIT/Zo00c6HqBoNZLaveG1p1SP7HeS2fi2qbKAE+nFbvCeOSZvAJ25MYwJjsNgDmbNcqp
	 7X0etPGDlnTtLoZOZCIsEEKCtvfH5YUxmRAGByhQFInAZgA7vMBhwz47lMxKEDyD+PA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798476540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pPUSyWk0oSFzc9h3pBrMQt3uBlBURFdKUl5YcSmavHQ=;
	b=tFTUA1/4oj7G1gqyFIUTeeD0+KaaIlKK5ooc1sioLwKARuu/sRJoauYTIJXjIMCTWgu/
	 zDKo7LOQLLHw07vK7Hgs0NGzEVUBI64L/FgsZvefxPe3CCTAlKqs0KrM1784oOtt1a/SK
	 BFUsS78kDIXgzzKXH+HZke56DZmM2/MrR0XJFBF+owkpetsY9fXDO65A8TJ5lup58yI4C
	 tkqbnQrxhR7h4gQsKQ06OwfYwyRMMfYZJTiTO4lJc/At5L06Z4Le5FHdbnpnMGmu/dtkb
	 oXLXEzdSZy2eMKkzZEMnC+bUqGxK2TTNN2aWjFbQY2HIw81C+FEvaT/yaEi/JCG8z7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798476540;
	bh=pPUSyWk0oSFzc9h3pBrMQt3uBlBURFdKUl5YcSmavHQ=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Bm8azLgFjJxNsQL06kRXhGoh504VFi/wUQ/iUnu15mN+X4Ci+NFxjKgUN11hlnt05
	 QC6fAatS6fSen2nbPB2obcszMiAUhDnLPyLy9uKdTrjTxV5rFKq2SyoYQY8O3tcfF2
	 Zenke804wSu4Qeha47FyjARfD8pHkzg+4A7xXSHeygf1IiLh1PH/OcO+etNWnzcczO
	 ZkExAoGrIxAgX1jp3xoa+g0QV+afQMf42ZRVL0pb6ULOSXY2UwZkFp2TFkZKBw3h5i
	 UgdubvNEsRhxM1pDARv62lQFLtRW32/lb7MixHdPgROe372Kf902xf/u/2dlvgDdLm
	 bAhU8mp2oNgYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91953405E8;
	Mon, 28 Dec 2026 16:49:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9BF443
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:48:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B5E840145
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:48:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r493EG9jKzaY for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:48:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F3ECF40135
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.91;
 helo=sender5-pp-o91.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com
 [165.173.182.91])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F3ECF40135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:48:56 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 1798476524707371.86902099432143; 
 Mon, 28 Dec 2026 08:48:44 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 00:48:13 +0800
Message-Id: <20261228164813.137644-1-kingxukai@zohomail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228163833.137317-1-kingxukai@zohomail.com>
References: <20261228163833.137317-1-kingxukai@zohomail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: zu080112277431833fc7c243a3848652840000fc629dbccff4568959aba8c0ccb7bf8a8bf3c69248015b7c08:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External
Subject: [Buildroot] [PATCH v2] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Xukai Wang via buildroot <buildroot@buildroot.org>
Reply-To: Xukai Wang <kingxukai@zohomail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 13b242fdaf77, host-python-setuptools no longer depends
on host-python-wheel.

However, python-farama-notifications explicitly lists wheel as a
build requirement in its pyproject.toml, causing the build to fail
when host-python-wheel is not available.

Add an explicit dependency on host-python-wheel to fix the build
failure.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705
Fixes: https://autobuild.buildroot.org/results/536053795e3187b3f28d8872f01bc3e4ca0dc367
Fixes: https://autobuild.buildroot.org/results/926fc89baecd456158a3d28560d263d980c51d3a
Fixes: https://autobuild.buildroot.org/results/6cef7c994b369c19b87e09c3e5c21ec211e66761

Changes v1 -> v2:
  - Remove the unrelated python-gymnasium patch accidentally
      included in v1.

Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
---
 .../python-farama-notifications/python-farama-notifications.mk   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/python-farama-notifications/python-farama-notifications.mk b/package/python-farama-notifications/python-farama-notifications.mk
index 14759d3b1d..691f124e91 100644
--- a/package/python-farama-notifications/python-farama-notifications.mk
+++ b/package/python-farama-notifications/python-farama-notifications.mk
@@ -10,5 +10,6 @@ PYTHON_FARAMA_NOTIFICATIONS_SITE = https://files.pythonhosted.org/packages/ec/91
 PYTHON_FARAMA_NOTIFICATIONS_SETUP_TYPE = setuptools
 PYTHON_FARAMA_NOTIFICATIONS_LICENSE = MIT
 PYTHON_FARAMA_NOTIFICATIONS_LICENSE_FILES = LICENSE
+PYTHON_FARAMA_NOTIFICATIONS_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
