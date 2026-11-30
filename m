Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B74606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y5IaVpXY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P5l4uf8a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80466606BF;
	Mon, 30 Nov 2026 09:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NpTEP8F3ncLK; Mon, 30 Nov 2026 09:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A75806069D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032731;
	b=MBD/B6tV/C/pVrURcoKSn5EwxygnlDnfAj8gwXIGIMeLe9IR7PplTwS5IUwy6mDEfpQw
	 vvyRKqQT5sYakzl/HbsCnm4z4wa25dgOA2r6m5if0pzJ8S9cbc9porJ3jWzK70GSyP4xh
	 ILrWNhZBOl614P+OXW+uEC+Elxlc059ghire/ssEVBzExRAVo3ZDFiiBiP+J92YVD7nlj
	 9zje7L7lL64MxhOoBG9m/Fk70qyJcr1M500txyudmEMo/R4+UjK/ctLdgK3YsX5koPlAi
	 t32FII1LVsn88ijw9ftDw+rttYIsJdddXRO00gGXKcrVg6AL+PUKvBX7cRUwcoZ98Xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=cV4a4Lil05pK+8YazS7q6Nn6vC2sNKMxsmnZrlvFZ5M=;
	b=i3C6KGK7gDJZmgDoKOjNPYGgX4l6GwJH4hHvsaGPJPcCw853ocyKtRzwQCZsFrgrRguq
	 V/d7/9l48BgSie/6mEQaVgn/+1OtkPk5JeXnCZRRvfAyR1pDgg5gL5gdsbul52IUjqvh0
	 msJzggHGyihRncThmg3mZTKFYWcYTwhIcXeDBRabLPDpVDhtL+tiNz2dc5zRIcWdkk6q/
	 BTyWk1tiGy+vJ0c/36r16edWlgDdsRKcqfz5W5yejk8ZTGjAOqkEoErmr9nUzQ5SzwGX0
	 jXyvVjdH4qpfs7ZIlmKO5z26PadC9oBfKtbnXnwMQWidTpCFVan/M/b5QmaW3RiBWAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032731;
	bh=cV4a4Lil05pK+8YazS7q6Nn6vC2sNKMxsmnZrlvFZ5M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y5IaVpXYUAbRBXJVuP/TikaqHRgQz6ULHk9hA5lTbJe0SyLQI/zBAOqlJkqj+kbia
	 Z8L8WhkJiasMtFmy8W204Zw91twvTXHKrX1r5obEJCVfwKWQoO7igDfX/wX0E8UTkb
	 4Im829MJf9Lz8GVPgKzo0nNCSB5k1MO0afFOFO7BR708woDF1PJw4yHu8jOXHDLPGp
	 Gz1amQWhsw1Po8X3QUMgUMqH9lpQ38n5YzdaXq1+Fqy9nVooqI/xki+VpjFtYR5CqV
	 rQyXzS0Jzf7jBuh6Wi0wtTOoC/BLYJ8lL91pQYWayLidlmrLXPVdMv+UwwdaAHVD4/
	 5SUy+BWDQHT2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A75806069D;
	Mon, 30 Nov 2026 09:58:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4409B285B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36B3580A56
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7HtxRlpzRfm2 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABE8D80859
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=P5l4uf8a
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABE8D80859
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:27 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Rxu4dH; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=BqbfbopwlB3GiAJjjIzs2hD6V1mDMp5JY8VAyBXft+c=;
 h=From:To:Subject:Date:MIME-Version;
 b=P5l4uf8aRdjFt/oPrnj30N1fB0YVsBeYFzncpuP1KKRZBcAlinvKpuDKgX/OvkLob
 hziSgooW2vyQb20xULB/MB5eRLQ6mPDFeQY2Y8bqx2Q3yVvfYYWDV16JgIYBzrtoUe
 pYazx184L53ZxcVj+NddWbv8T4yNmVbtqOnkvdOr8Dwf+bIokhKy8xCWgcPdPHSG+v
 MP5IkcLG2qvCAjybFNBcyY/fc3R5QboWHmbgTJJqaLmTCSO+cdYycKDUq7OcEHwhvh
 4EtxbNMNWfGoR9JqU2lEQ7ze83LY0meMRRNpQtc5KBfTuHgzBLta8m3Nu9eyoLYJS8
 rfG4i82YRCoVA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:46 +0100
Message-ID: <20261130095825.2623265-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 07/46] board/aspeed/ast2600-evb: fix
 genimage.cfg coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - add the missing empty lines after nodes

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                   | 1 -
 board/aspeed/ast2600-evb/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 460a95a34d..8cda23284a 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -1,7 +1,6 @@
 board/amarula/vyasa/post-build.sh Shellcheck
 board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
 board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
-board/aspeed/ast2600-evb/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/aspeed/common/post-image.sh Shellcheck
 board/asus/tinker/post-build.sh Shellcheck
 board/atmel/flasher.sh Shellcheck
diff --git a/board/aspeed/ast2600-evb/genimage.cfg b/board/aspeed/ast2600-evb/genimage.cfg
index 56932d4787..e3f08274bd 100644
--- a/board/aspeed/ast2600-evb/genimage.cfg
+++ b/board/aspeed/ast2600-evb/genimage.cfg
@@ -14,6 +14,7 @@ flash nor-64M-256 {
 image flash.img {
 	flash {
 	}
+
 	flashtype = "nor-64M-256"
 
 	partition uboot {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
