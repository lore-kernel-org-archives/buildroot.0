Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB4D606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ULZK043Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Hx0kt/jl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70CF360720;
	Mon, 30 Nov 2026 09:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDYqQvYKU2-L; Mon, 30 Nov 2026 09:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40B86606F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032733;
	b=EDtiwwqMi9YnvBIn+oh4FZhpRbF0HkQGCKSEBI+ISsuVcAxDkoOi1678hxKIINvbZCtr
	 RJoMhsUySQD7u/lG9TKMW50/zafNBhrmBASI7jUxneYb0yY91mzB31fdobfTTWYL+P5f4
	 GuKxEz3X3E+jNR+XB4M77OeV2Y6oFkT3YvRC6PaNSq0yJeneS3Jm1+wXAWAVrVgOEtBr1
	 lGFzeKgY76T6B78o0eHwB9SqabZaxDgPhr+xZg/fkMnXSQl8JHB0k9hRJJoBLX3oGTUmr
	 0rzx/DRqw/VFBF9CfZ6TOcSIwey8q2cLtk/MuIj7j/mU+qFIgTmrVNCT5SAEBpcxt/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=3lebwl8k3OfSbBdUgfnzvyCY8u5l0YY1RH6doOooidY=;
	b=QyMJVtNW6fYLHQYf7XKroi3eCzQewHRgORmbJyv83fPvN/1erExeeTF5AsGOnwNSAa0N
	 12g6HBKbgvTDlh4Sr3jxKL1pp0IAsf8RzzdW7P1BuPYwh8puqS0QHeXlddbTUzc2ZW8IL
	 FLiKynrVNIRPNb7ALW+vI0ABVk1kYseV1lIWSB/zxLZJ2PCcy4qMe2W5LTJGo6o9ho4Ty
	 9tW2Bnvhu9/TKc7vhK/0tw4L+SZzeZ5J1G0AODxsk93H5xp6wSgUZYuwGUHb0yLNIhJwD
	 6UQGN5Fc1nUnln4loZjmQxVb0GecKwbbt/ZcDt/SVHyIc/+u+rEC3ajcbWNaKZlewVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032733;
	bh=3lebwl8k3OfSbBdUgfnzvyCY8u5l0YY1RH6doOooidY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ULZK043YGEu6/fBvoJmFtkfLTt+DckG6p2HNxRB3T2WCzBuJI5+pYuILj12Tq9gPk
	 6uoSJHrDN5HdrWNgEroW2YRsajeEaWeRtuuc8WNFIdzpZOTz4VqFzqhvfZB5uNhxqj
	 ZMU4wvcoDleoEnfAtoBN88ane7fvLeIzDGriKVzLuV0jb+cBuU4gj2ahDpIEwdBbz9
	 G5DTTyVKKK06OYxHIOKO1s4RHtmCpUJovBqYxr0l/0dh1kPoCelBjH4X0iq5uHaa8X
	 NUeCyypCnKew1dJluUbria6PIJ8PeVAA+Vkxmp+fJ4xn35UvboR1B9zqMJ/FUrFULb
	 QAXTgXP+FGPYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40B86606F5;
	Mon, 30 Nov 2026 09:58:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 41EF449D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EE9B809BB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohAG_aE-rTiW for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04BE080BD6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Hx0kt/jl
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 04BE080BD6
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Sxu4e8; Mon, 30 Nov 2026 10:58:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032706; bh=A8y+CGaqm4I8UViK+hc4ZEoakWL+w674NQeg+Baw6fQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=Hx0kt/jlu2IdTJ8dE2B5wzQ95DnGKWXqJ5ZsqnX+9FCWakb7gr5jpaVt4DffWPdHr
 xzXiAbC6Qying5mWSjUowh5xeSbO3crOchXW6nQ0vfy6cFn0yYP2qNleBJamtIR/oT
 g4tZAu685x5LgyT3Ev9JtRtQjOEHsAMHCgTTQL3blBXFnFr+Y6Ndu7h4qY7yFb3p1m
 2hz/41XHZrJh/AHs2u1S4RSFCcibUVP2WknmAeCPSygXgwVGGGzCQwojE3VHr8ULH0
 3IqLhPMej/P+t39MvXnTi1HuzSEW9XIWCw48gvuTAUPU0m8Jh8GOTP2hA1B5pMKYGp
 4dWer3d0mv8Kw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:56 +0100
Message-ID: <20261130095825.2623265-14-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfATARTf4+w8dEgtZLedXQ4TyaIswhKPrc0YtcsHGp3zqy8QgoANG2o2iusCrh+M8/jQFbg9oH/lrR0pVnZGYoI+ZO+3YIuS624eMgtkMOQgCqAOQSNCK
 RwRjz0Yj/Y8V7v0tG4ldFfyWOqmcUewV7EHCsZd4MAai1njPiAqUoFLgxKq84Rvh7aq0CTOhg3sX1M88/3nfSmJqAYCBjevqoBPgVq9OHmUVy2Q+7pxYFIoh
 YYZOlpGvxGLxFf2+zaMiAjqzUFI3i+k5HAbNaOLASCg06cHUqUMRWdi7+KUeyT67
Subject: [Buildroot] [PATCH 17/46] board/kontron/bl-imx8mm: set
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 .checkpackageignore                  | 1 -
 board/kontron/bl-imx8mm/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 167ff8dd55..21c168d431 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -22,7 +22,6 @@ board/freescale/common/mxs/post-image.sh Shellcheck
 board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
 board/hardkernel/odroidc2/post-image.sh Shellcheck
 board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
-board/kontron/bl-imx8mm/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/kontron/smarc-sal28/post-build.sh Shellcheck
diff --git a/board/kontron/bl-imx8mm/genimage.cfg b/board/kontron/bl-imx8mm/genimage.cfg
index c98bc4f150..1d4358e3f9 100644
--- a/board/kontron/bl-imx8mm/genimage.cfg
+++ b/board/kontron/bl-imx8mm/genimage.cfg
@@ -12,6 +12,7 @@ image sdcard.img {
 
 	partition rootfs {
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		offset = 8M
 		partition-uuid = %PARTUUID%
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
