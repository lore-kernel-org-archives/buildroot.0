Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ACE606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N8LfSDih;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=idoyNYeM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 522C2606BF;
	Mon, 30 Nov 2026 09:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SPpjEQNnRpVe; Mon, 30 Nov 2026 09:58:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7BC5C6069B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032716;
	b=TPX3JC85kIguy9XD3VOAnZzTJH7eu7avGdVAT0TRHSqNtCH4VOfc2lFTEdEaieH4s8Ye
	 EPt3IzJ3bLGJRGNYjSeU+kmH7Q/xnn34krK3mx9UoFNVInC7EwW5Po6Rm3XpA9v8xDpZz
	 1HtgV8ePnfwjxRADob2HDG6WvoOY70tzfiZGTS4GdFlXwSNRkwlkp51mqc/DzI/D9h9p0
	 k7uL+l6AHgC1PwQLJAeTVe2iOgUz+dRzR+ZHs3ZJcAOYxkqKDI7lW6kyoBPSRUgRUMZq5
	 OrZjyQZpkf8tnL1Hki/M+c5aOqWyooq1Rm0+jkfBRKDJHLdMRpynB3d4UfS4BRZnGuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032716;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aixjgQhCYRIiZXkQ78+SuGRtoviYgve87TcfA/PV3u4=;
	b=nmKUG1q7lw9iQzUHf5rxS3z7SO2VPo1nvAwcozQOXqyFNkJ2OCE6TO36C4sYWH6Qqk/4
	 Q5wGZytA7E/2ezh9msvBeWvVaeSyymBQ5OgYE/RN2AO8xt6wb1OShMm95MRG12btXTx60
	 wEIn843x9lrfbZcojlddFOih08AQeur2LgdJ/SJGD1Za0VUx21xbWVp4icQFadzGjFX5d
	 pzIWzibELa6GSCT6xRJ9kBCb3ODlwjX3vjnMNFL/6yAExgmBEIXKJo85ZGFC/8n5FQbCu
	 Fovjy1+lgEhC2fibGIBenJUkDP0kkx3dr+lsNw5TRaRo+N06Q7eiN73Ypxre3z4xIvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032716;
	bh=aixjgQhCYRIiZXkQ78+SuGRtoviYgve87TcfA/PV3u4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N8LfSDih126YHGpK4T5DltZO0Z1qCBcy+7DqIENSWBeoREcMYmI5vQtbx/OuadfCY
	 8JQEmxDO9vrYC/jgU3yq/dgCMCopTlv0KqbWUruG0ZX4XoiY+cyVKXeAvkr19WEyYX
	 HFJZMjtBs/7ifxXL2WaoiDlzy9Bq7X68a2NtlRotuA5mrq1WTGdFkEqV26hD0pXt5F
	 f2CbjXqQuXRD8Qx/Dvt4aFby1SUrv1NB1ufuPjK934kad2P0MXD+VMJ/PMXUY08G76
	 T54Tj4ZVTUWZzX/uMMaW4P+qYJTvR5zfL8w+r9PtVmfdEPvjuB9wnH+mj/1ConO/+Q
	 LLa7+VqiN8p+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BC5C6069B;
	Mon, 30 Nov 2026 09:58:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA663D41
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C773C80C43
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lz6fIKOwlqVA for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC1F580A56
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=idoyNYeM
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC1F580A56
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4db; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=OyiftRXvktLTca8Fy5NubaTG082GmHJHOkojcsogovE=;
 h=From:To:Subject:Date:MIME-Version;
 b=idoyNYeM5xBPTMCaZ1xPSDtkCAiDZg81/+yABnx8OcvDHJs8SmPpwltJAJjlkx1qp
 1z60W75Q7iw6uoz7JEZ3yCZ7wem1P2ApcrfN6sYrBI3qirVO45/QrQGaWlAVQw//OG
 Ntrg0lKnkZLnbRrMa+ALxbUe8V+UrC3jjOF09zjBeT5CJyfSMIQefhopP+548v8caT
 JSamupmS/SVvDl4QgrFMW+pY3Q56w/RbDOXm5+uQGtkxXKJ41OgNDLmVjiFCKgx2rW
 kuhe2dOITvceF0OzUHyTe+LbzGaqLUMUGCMBXGPt3KpXq7I+UeAdupJcmYRm94nKPq
 1N5/l70LQwsHQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:50 +0100
Message-ID: <20261130095825.2623265-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 11/46] board/bsh/imx8mn-bsh-smm-s2-pro: set
 partition-type-uuid in genimage.cfg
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

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                          | 1 -
 board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index dc1e93b851..d081df1360 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -9,7 +9,6 @@ board/boundarydevices/common/post-build.sh Shellcheck
 board/boundarydevices/common/post-image.sh Shellcheck
 board/broadcom/northstar/post-image.sh Shellcheck
 board/bsh/imx8mn-bsh-smm-s2-pro/flash.sh Shellcheck lib_shellscript.EmptyLastLine
-board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/bsh/imx8mn-bsh-smm-s2-pro/post-build.sh Shellcheck
 board/bsh/imx8mn-bsh-smm-s2-pro/post-image.sh Shellcheck
 board/bsh/imx8mn-bsh-smm-s2/flash.sh Shellcheck lib_shellscript.EmptyLastLine
diff --git a/board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg b/board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg
index 10c52548cd..fec756c39b 100644
--- a/board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg
+++ b/board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg
@@ -12,6 +12,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 8M
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
