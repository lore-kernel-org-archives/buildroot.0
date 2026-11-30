Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C14606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kXmbZ/KF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OE3VWd3g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB6DB4060F;
	Mon, 30 Nov 2026 09:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sd9lBhv46Hn0; Mon, 30 Nov 2026 09:59:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E83CA40621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032779;
	b=NVkOzdwIXfVb37HQvphKfmwduHOEj+PPC27xj+eCSWnzK5HFMfo0T3knXKoNibyVIdyC
	 fddYmOxIJdeMpdTTTBGtG7F7ohHIlr37O1M+bN6P25lTurmz76BFsvjpMYn9V4nCmfYiC
	 Rycuyhwv3gsASPqFCHTwRlFUGqJw0SnzQJmHNqfNTEUvdg4KEp77OntTTW4iZn+sWuJ9T
	 CDRpVJA2Ij05jAIsChmCTiRMVcJyssAOLT2qO14nrgMrkqmJIntHO4u88pjcSytFtHoDC
	 U4GvF+jHkqj/0XHlphanLyz8XYxBCkXqo/bxAgWeNdkS1fvNhrSAhjQRafIn8torVow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1hCnoahryiNBlvbKOZLVcgGEvlhPU0oyOQ6Lc3cp18o=;
	b=O27NcNLcWXeYIGFY7NLV4ycT67qcYL08XAMh7Vt2S/okH4SB2AjeG+OnZuGMa0KmjpBl
	 lsAEhyHwcBD+rIHTC48RhG+vaJDdLuv3sICs9c0fsLPZnHPXZG8tbxqbdLSsOQa+Bfgba
	 2caRljnW7YYkwG4Bt28Dvq0tIrKBxpmAyFfRhypvK9Um7l24SxiQuQIudbkECcysuLuYT
	 SB/gwAGCpxfg4UXbss/hr5JA3I0NHP/5x0K9x3pC0DvpJenybpwg8p/iZPUWEtznbZe9X
	 1/9IYY8L6oHNEUrsVyiuX5A+EWhvbHxR+V1pE95mhbNX46Cxtw044SufkMGlBx+EeYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032779;
	bh=1hCnoahryiNBlvbKOZLVcgGEvlhPU0oyOQ6Lc3cp18o=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kXmbZ/KFt56IUiCrFRMpkLVr9itPrcqtr7ZTyzzAopQ6DPgIKkguaqNcezpGenAnd
	 pPbhWKpUN6hTQtqXLVoiMNten94KJrCzrzl1275hafxr5gX3CtekCIthdii3uKH+lk
	 8gBjhmEQFSmGaWcpPgTllshtUdYKAwtEEaWbOXcKXKBiiReBq8hYbE7qTIDqDW89LO
	 tT+3KIA6p7P4RTh0qj8BFuxj4rqSeVDYQfyP5RIeTO5omTYcNUJAVdDfMWvmJP6G9q
	 k9XUv0s5xgg3BbVvcn73Z9sxamXkxRN1uxP/R0KP8U2jhyif42sAyLMV+SiAW398v5
	 1NzoHpdiNzmPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E83CA40621;
	Mon, 30 Nov 2026 09:59:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 53BE549D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45C4C40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpPBy81--RkS for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5941740122
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OE3VWd3g
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5941740122
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54s; Mon, 30 Nov 2026 10:59:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032754; bh=VNAZNhOw/z4WONAZ07EK2/GrbZv1sWrAtt4DFcvLMJk=;
 h=From:To:Subject:Date:MIME-Version;
 b=OE3VWd3gDPKF53Jtox5sFAM8pve+AYOxTDVOTZVf0OsXA4QkyUG1xm0Jk3CFUBuCX
 96RBrvDUII6MeckTpr03bwCFtW8BthcRkfkeNAyxtQMI2ctn1NWRLlFgU3tEXngtJv
 cD9t2NNGGgbABD2ckZ104zO9YvylNGbfUY752DGeeEgY0MXUAhCMCO0TLRGmkdDiyQ
 3RXC+4OkKRY4OZjJifloYqCuY6URcsPt4GdB2aQFE+eJG6jyPKe6GQ+6PNy00VoUom
 GC3doy7zCGWPFujlg/dYGXty/nXuxx+gPkhLahOyKbcOW4MLfGtIdOOvy8t5ziIHSa
 fYUV36w7oFmhg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:59 +0100
Message-ID: <20261130095900.2656857-26-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEdQhgRRX1hxxastRLDdMdKROfpM2MKL1061nyg7Ol1/OiMUcJ8L1ouCFsyzttbPbq4B2eC56dni27osdlVXLbugz7zpLAYZFSscZEnL+JLSzyc2RPUm
 A4pklU8TUmLQcZYH/otmSaOAu+sZwyBtfxmdT3IzHOHzkoUA1fPKSBWHLBBnvKrmUSXaHoaBdIbadPo3uJlDMl0o1UWMpaZQ5SonXXAR5yI9gZSvW/UTrfmP
 UpqQnvKd9SN4ywxmtSzQd1pZX0AwLtwRloGgZVb1x+w5Tgne7Hky/pSVZR1alwBe
Subject: [Buildroot] [PATCH 45/46] support/testing: test_grub: fix
 genimage-aarch64-efi.cfg coding style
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

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                                           | 1 -
 support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 512815443d..11d295dd30 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -980,7 +980,6 @@ support/scripts/fix-configure-powerpc64.sh lib_shellscript.EmptyLastLine
 support/scripts/generate-gitlab-ci-yml Shellcheck
 support/scripts/mkmakefile Shellcheck lib_shellscript.ConsecutiveEmptyLines
 support/scripts/setlocalversion Shellcheck
-support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg lib_genimage.PartitionTypeUuidShortcut
 support/testing/tests/core/post-build.sh Shellcheck
 support/testing/tests/package/test_opkg/post-build.sh Shellcheck
 support/testing/tests/package/test_xen/aarch64/genimage.cfg lib_genimage.PartitionTypeUuidCase
diff --git a/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg b/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
index 11615c885a..83e49084dd 100644
--- a/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
+++ b/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
@@ -19,13 +19,13 @@ image disk.img {
 
 	partition boot {
 		image = "efi-part.vfat"
-		partition-type-uuid = c12a7328-f81f-11d2-ba4b-00a0c93ec93b
+		partition-type-uuid = U
 		offset = 32K
 		bootable = true
 	}
 
 	partition root {
-		partition-type-uuid = 44479540-f297-41b2-9af7-d131d5f0458a
+		partition-type-uuid = root-x86
 		partition-uuid = UUID_TMP
 		image = "rootfs.ext2"
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
