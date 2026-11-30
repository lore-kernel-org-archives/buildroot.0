Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB15606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eN4SAO8y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=B8sAI/mW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 849E480BC0;
	Mon, 30 Nov 2026 09:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MZTSMGfWQ_EN; Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B58FF80859
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032713;
	b=HKYSpeTjzKTjye/3padvnOGfp97M9pwUBuAgn/MSAZ0Z54latSOh2+Jlksc73eMwIVWQ
	 HRezqFP48H45ezHDMQwMz9Zm5e9vxPoMU2cn8skAFED71WPEqufo4DbJ5qcuxSuY82/UO
	 MZhPjWD6n6rhTtKMUeGCxjjkRXH2FvJv59tnKoXzLEpmRh9F0UBBmzWyfD0jVnz8vhJSC
	 QpBLDRZUhQD4jPRLzkJX1MSpGqclo7WKSl1muCD7GOK4eBaQCb9OL+5b7SbQe9Nkugrft
	 n6xTFyMTxBp+qkKlEqnPm14zOW3D6fHNFBKrLoe9FN7xc7TT1nkSi6uMiFh14fRxeKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uKjQjkLFBicfeomJa/qIupIOyF8m71X3/VY9td8Inwg=;
	b=fGhsa1FJLLEUOlozCN+ucXEnxOiasogVIk6u/v+kCfEed3p3uCgMww7EW4Jkv3f44cEr
	 pFFnB5WVB2FbPYVdQW5umZdXEPJQZ0YQigFdm9MIAqgUH557dkIANDXi+bwoyVMsoIbn0
	 z0g3A/Hd4gLQOtlh2Wh80/pe9+5Bh5N1VLvosJnuZcZypTY3ghOCL36+lhOMH+sm+wDTC
	 94tfYx4Ez8ICRCizJg5WDaM3M+6r5nE3ehE8n3EIIUUpaHJKjFkareRAA3MQ7wUp9zU6e
	 UfvoXHj/Gki0BUcWHqa0LqNq/y+7lqicPT1Esd3h7Q5jwnOCF2CtyYC1GZ8wPtxg/dg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032713;
	bh=uKjQjkLFBicfeomJa/qIupIOyF8m71X3/VY9td8Inwg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eN4SAO8yOSQwTFjdA8KplcEOlRUcwkLlho/O3Y31Hn10AdxPDTPuRQAqD1XYMX8Uw
	 c/596bvn1NXURNlHm93V5YpGzmGAjIf2dAtHVVA15Dc2CsiXixlgRUogHUGB/6V2Ie
	 DsiQ+r/BDqsIOmbRD68/AY3zVg7dSl11SAyFVoyTNEj2UJhk93ZYTL98DEVhZb3/Dp
	 l0wDbiEfkE4Q3GZ3I4EW5X2caAGAIYIzFZz9Q/1ywIL9oiHrvi45uQFFPA7+/7wG2x
	 Q4yjPEMjs9ZeZ4y0ulwQpEHpAyLiofg8amZ6GYcwNjwUUDXyHf2ALcvgnWsBrslwbZ
	 WdZORafarIr0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B58FF80859;
	Mon, 30 Nov 2026 09:58:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CF539B6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C9FB640064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWE3gLSJMVlg for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DC65040072
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=B8sAI/mW
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DC65040072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Rxu4d6; Mon, 30 Nov 2026 10:58:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032705; bh=yEkQsQqeNVCQ75uoAS+Ygjneqq8ppOVZHpHghkwcRlg=;
 h=From:To:Subject:Date:MIME-Version;
 b=B8sAI/mWLbWhikgxQX8KwPsanFX4f42HHJaOlnp6Gev0aNJ+sK346JM8gjazGUW6T
 OpeLtYOgxwAFpU92TPUTH90umL0netSPp54j7gg0Ue3Anz5TXJr8rDSXK6zk+087Kh
 u9kQvLPCDZ9crjFDqiUuN8ronM0YRPB1CM5wcHxYAYOuLR+bt9UGkVHf0gJ8lz8hMn
 kinaEzX+w5WM47X3v5Y1PSIRI9BG+S+zTvtg10ip4rpaVEkiPMNQc5IUu5pqulyXNq
 f1QG3j1P1v9VsemDEjWqcQC7hcpQu6aMw7zIAOwFvjqd63kvHkXiZsduoJS7mltSsz
 6Jp+qkmEigyDw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:44 +0100
Message-ID: <20261130095825.2623265-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJT+tDORbL8tWz1fib5i9/3e1+f1zpZmfGwsVzIvqQztPBDUyuqoczZQX890zAmNN/x7Zrx7xhjFgrNSRIS8wCIkqRiKMghuK9N3GnUEwuL1SDvlzwPt
 jO/uAQVyclNGLET6b/F+1aEh4q3mL1r4f7HSb391vq73SzdEOSyuAXL1gjw/mFQbrwU0q+n5suzXtuftsivrhy7qxRBOK8li7GDXkAJP0TZnTlv7rL4jM0Kr
 y5VkjPPs4xTrlMJioagdlJMlBgUiCyHcRjxQaIzUpHJTfJXNGgo6OaT1hpEhNmjH
Subject: [Buildroot] [PATCH 05/46] board/arm/fvp-ebbr: fix genimage.cfg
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

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore             | 1 -
 board/arm/fvp-ebbr/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 0d13da087c..0e305f3aae 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -1,7 +1,6 @@
 board/amarula/vyasa/post-build.sh Shellcheck
 board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
 board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
-board/arm/fvp-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/aspeed/ast2500-evb/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.OptionAssignment
 board/aspeed/ast2600-evb/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/aspeed/common/post-image.sh Shellcheck
diff --git a/board/arm/fvp-ebbr/genimage.cfg b/board/arm/fvp-ebbr/genimage.cfg
index 1ca8332b9c..0d468953c1 100644
--- a/board/arm/fvp-ebbr/genimage.cfg
+++ b/board/arm/fvp-ebbr/genimage.cfg
@@ -25,7 +25,7 @@ image disk.img {
 	}
 
 	partition root {
-		partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae
+		partition-type-uuid = root-arm64
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
