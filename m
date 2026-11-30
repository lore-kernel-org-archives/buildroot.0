Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5354D606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=alJTOkgZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=i1yNK0cH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 308C04060F;
	Mon, 30 Nov 2026 09:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AoySnqW_QiJt; Mon, 30 Nov 2026 09:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F322405F3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032725;
	b=oDLUBWC7XA0h3EJqNhRYtCq7hazrFJr4vlGeV2tqO56b6y0+Fce4V9Ls+Y90zhXSso78
	 b7xmNFfGM9pbV+6PgkBcabL5xBcFiNTLiH2DJR8QQ3TD+HhMwCIoDKFBeYN+BVPFzXQo1
	 CneNJk9IBK0a684Uz7FJFdBulhKu7NTOTpmjarQtTI7lngM+vs5V+bsWddFs4N7JqQ1WW
	 B7cr/76sdoSlqNN9EbQfpCnavAxOVvh5u9fdQkN5jOCeS5oiiVxUClmErszuzp03kmFF4
	 r68U7aMEpfWO8Ik1PoSyxnGAH5PlZnrjtXOeQVBjkSORYxdJ1NPc3zq7GcEo6EszaoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=unfri5/Al1c+vKM6IZwDCEpo5zxN/BovAGSCZA9DzbQ=;
	b=mnFJ2kxUAlHdra+Zs4dCJ24zsDlCDwor5NUKGVItHm62o5RxhN+kKKD7iT3xYvL69I4V
	 W+bnVpJkewQ0cTczIpc+lcNjDcIs5VG8Rv1r3yq2zZ4FmnaHjjsfDu0uqjUho9vlZtyKS
	 TNkM/ImGun1GONkCUeNdBURarsbcX01Py5Dxlw/Bjz+DRgZjGNqtablecc3k/PdTEEFlI
	 XGopvwlDLeRpk6QJvagwLJOVMpNis2P54+mFEw6bdtMyQdM67LFz83dGwNBB6v6EqSqpz
	 SjCrhJ5aHGbm6kdZ6nm2IOT985gOqXcZDjiiifDd+O/WuBnxNceUOXhVPB1He8ubbnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032725;
	bh=unfri5/Al1c+vKM6IZwDCEpo5zxN/BovAGSCZA9DzbQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=alJTOkgZ5dHxOX0+QqEIxT+vgycBxF69m46MUKweLZQw7aep15kGzGGfdFqexf7Um
	 +0yllNBSxerHoF8rSpo1ypkqsBjKOUAhlpRcGSyUQlN+zayECf9R5EH3LBVZl+2Cs3
	 SbOfHx3wFHn+MS3K0YSYzxfVS1vEMe73nIZhEdYZO8s3U0VALio2yqYzdS5WvBuoPt
	 dIyHwprnOK1r5InIn7JBSfraaoypyhE7zth0sEo2+eOEC+hHyJf4c365Rs7gNj0k/b
	 q8qKCDAwgiHB92WAa6Vcn3VUmCD7C0SkEy4x2pZgC9IgqOD9+fooBkQILKJflHgM5I
	 MR2iSxD30sh4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F322405F3;
	Mon, 30 Nov 2026 09:58:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F5FEB6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E523A40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g5OIE-Ow3bHl for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E09844018E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=i1yNK0cH
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E09844018E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4dg; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=uCZsegDF8G9/uKLj7nhAaOO2/Qyndo+A7niroKh4Czc=;
 h=From:To:Subject:Date:MIME-Version;
 b=i1yNK0cHDLFSBP7qjiIFKSIFP9P7GYOi/RJh3rNgkPTqE4i4bvhkY2R7EwnV+IMKW
 Q397irm423JipzX91dEDTkjrPOwNI35ZMkjuNVlfxzxxkIYWCT2mfX+T3TmLhR01AG
 piIRVFDr53bH7Iyyp1JEJD/O+miLEE94JSxJJRJx1zQJ4MKxTpvh3zhwnglKvQKr6w
 /XnO4CHTs1CmshZrH8i5K5JaEJ1CWrPNasxyzHR4zIFepAks5qtA4UHzKdlp/+dBAo
 lZBSiJp29GUiRIiK7jg1Jo1BGTnwseh9TJYP4Ar1aEN+xexFkNhW5IsfFwb5t/hLdy
 x8v4xZLTRjHOw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:51 +0100
Message-ID: <20261130095825.2623265-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 12/46] board/canaan/k210-soc: fix genimage.cfg
 coding style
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - add the missing empty lines after nodes

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                | 1 -
 board/canaan/k210-soc/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index d081df1360..6b9dfd68bb 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -13,7 +13,6 @@ board/bsh/imx8mn-bsh-smm-s2-pro/post-build.sh Shellcheck
 board/bsh/imx8mn-bsh-smm-s2-pro/post-image.sh Shellcheck
 board/bsh/imx8mn-bsh-smm-s2/flash.sh Shellcheck lib_shellscript.EmptyLastLine
 board/bsh/imx8mn-bsh-smm-s2/post-build.sh Shellcheck
-board/canaan/k210-soc/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/canaan/k210-soc/post-build.sh Shellcheck
 board/chromebook/elm/sign.sh Shellcheck
 board/chromebook/mksd.sh Shellcheck
diff --git a/board/canaan/k210-soc/genimage.cfg b/board/canaan/k210-soc/genimage.cfg
index da7d5dbafb..43c070ddbd 100644
--- a/board/canaan/k210-soc/genimage.cfg
+++ b/board/canaan/k210-soc/genimage.cfg
@@ -8,6 +8,7 @@ image boot.vfat {
 			image = "k210.dtb"
 		}
 	}
+
 	size = 4M
 }
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
