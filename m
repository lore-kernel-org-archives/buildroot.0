Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6746606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i1WG9fZk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FtSsjcoW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F9F2405D8;
	Mon, 30 Nov 2026 09:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UVgeD-mobN_b; Mon, 30 Nov 2026 09:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7DEF405E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032710;
	b=QNS24kjbT5QqbJjTQMKXDCbH8DW4U3v8Gf251nDQFLmXwD2sYKsHqOsrB+03zqcsV/dQ
	 9tM6X0r8s1jpPBpKHemI+fPJ5fyZedwmGkFDajBq+yY6cP8ESKn0jCTEl3shIAFnge7Yq
	 axo+g88iOWCdemNzyQDX0cnhuEEpZNQvV7V9OVdyqcrSNq2cdGEjX9CKlhrKTBV4PcPss
	 l0LhSvg4s/+azu41NvuQ9JFSXkxRyYNoSBB4bbjL5bYQ/luWVS7gVgumqeXv8y2NfRisN
	 hNfovJYpUpJLepzf6qrt1uE7cdzEZj5TyFpN2Rv5E0uHCfCHAGgYiv/JWJVVc5952PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LS90Os7d7chy+tXH+Y7MWG7Z9qky+iKEZna0OmXOujY=;
	b=kTygAvxM9UiB9xEwPglgjjcs2UhejUlBW/AN8nlAvQbMAzK44y+nNnh5V50JcmU+MQ1L
	 WkVwLSWT4Gn9xm6MXLEkXpo2DjU4rFHL9XWStGlZOZKPRIUNJFbqiBKyV5p+ZCd0MhBLh
	 TKRYr6YLAp/atewCMuIMrtlPnSEyyyNSGKSq0/OSpISE3ihN+2ZNXEOsMp/G2WNGpB+CH
	 8FStpTfJZZkZVuDOMBMH1lG9WkNJhVl5BqHyx2KyLbdWYdkjeJuCVybYi+ba9VzFQ68e+
	 QIlX5Pl+edbqXx9+N3wMjhXabjS/a8bS88qFMjZzHbDp0KGRE13MBIo52JvrjVfelUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032710;
	bh=LS90Os7d7chy+tXH+Y7MWG7Z9qky+iKEZna0OmXOujY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i1WG9fZka1Irb6bMQhKmMi9vA0KyTBNvBX4xfPQCyf+MnxGcUsqJoP27+cz90mVqp
	 2aaWHFCAo5aBr6Ij7W1WVTpqJLXPnCj8/h31CIB7hH8nBYNU8VQEfoq9F2t8cutlNH
	 En/19zGLSU2lU4ejBSbnG0r4DprAj0FoT6YvgscI3j5lFPZycR+1k0oTwJCUL193SO
	 GoXEvaQ+vg2DbHpuBqYybY6GK4vkgvXGRCEJVRopiHdYpJv9NMxsCwf+AdQzBRgQAf
	 7mUZrXOgjyv2jb2eMTko3rOPZtUkUYvdN67mFfZ/qudzYiSuxw2XySEoM5EzL8P4hb
	 7BP0Tzn4xa0+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7DEF405E0;
	Mon, 30 Nov 2026 09:58:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9948349D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 96E0060697
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OusWieFQThnO for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8370A605DE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=FtSsjcoW
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8370A605DE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:58:27 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy9Rx1eJG7fl5Xy9Rxu4d0; Mon, 30 Nov 2026 10:58:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032705; bh=hCs5hFmpDZAkm3sOQNica7BW2qA1+jZvqPt6pmkxZaM=;
 h=From:To:Subject:Date:MIME-Version;
 b=FtSsjcoWSMaTjc3Mfw/UerOWGOuNhsvp44Awp/1WBBP/Tf/iaxrOi4xCBzmEditMR
 +SuLJFPfAiajN7PEZ1+qywf2DLrFkKw4pRukNKpjvAy+qnlU0unOfh5SGl/07FsWKM
 zZhUDQsq9CU6h1UzHnj0mrbel2EZ/kOkpPyZwRCRX91tjnVB/GiCKu4vkEnDb2Y4Yi
 A0knsPkijmkVv/Ic8MmQfYciGmi0fRO983DCRFHiqU22UC5fpoc+csVZiHcyAjyxSK
 oHLWQKwYbnBLNiR7X8JZimD05r5Gfy2pmdD4zNlXiH2wN/uXSfkmvL6yhdvpkGPWj3
 Pcvbl2uouTy5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:57:43 +0100
Message-ID: <20261130095825.2623265-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJT+tDORbL8tWz1fib5i9/3e1+f1zpZmfGwsVzIvqQztPBDUyuqoczZQX890zAmNN/x7Zrx7xhjFgrNSRIS8wCIkqRiKMghuK9N3GnUEwuL1SDvlzwPt
 jO/uAQVyclNGLET6b/F+1aEh4q3mL1r4f7HSb391vq73SzdEOSyuAXL1gjw/mFQbrwU0q+n5suzXtuftsivrhy7qxRBOK8li7GDXkAJP0TZnTlv7rL4jM0Kr
 y5VkjPPs4xTrlMJioagdlJMlBgUiCyHcRjxQaIzUpHJTfJXNGgo6OaT1hpEhNmjH
Subject: [Buildroot] [PATCH 04/46] board/andes/ae350: fix
 genimage_sdcard.cfg coding style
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
 .checkpackageignore                   | 1 -
 board/andes/ae350/genimage_sdcard.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 62fa6f5e37..0d13da087c 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -1,5 +1,4 @@
 board/amarula/vyasa/post-build.sh Shellcheck
-board/andes/ae350/genimage_sdcard.cfg lib_genimage.EmptyLineAfterNode
 board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
 board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
 board/arm/fvp-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/andes/ae350/genimage_sdcard.cfg b/board/andes/ae350/genimage_sdcard.cfg
index 58c6f8f156..2b895e853c 100644
--- a/board/andes/ae350/genimage_sdcard.cfg
+++ b/board/andes/ae350/genimage_sdcard.cfg
@@ -6,6 +6,7 @@ image boot.vfat {
 			"ae350_ax45mp.dtb",
 		}
 	}
+
 	size = 2M
 }
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
