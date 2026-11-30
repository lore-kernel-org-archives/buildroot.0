Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D45606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UTZ5TrOh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bFzrquZG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50CDA607C0;
	Mon, 30 Nov 2026 09:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5y1a1GIVD540; Mon, 30 Nov 2026 09:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5185D607BC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032780;
	b=qDyqrt5osbM1dgOQZaXgiHqtxuUqRf3V6bEgrtKRs0zA2io+4yOCBV0dT7eVBaOGQ5jb
	 cxzpy0hJADuf0MurcIvYjGN+jNRihRiJDllcNiV0dsEvcjv7Ez43Qle28mWd0Pmp65VF0
	 hzNaoHh9fH7hjkUhKwVJlbTvuUfyioueY6jByHYLx1GS5/mCMcAlSypY/0YAyYwzJqgkY
	 SixQGJdgT4yJqn6zPrLcbzevzre0EehXiH2BFmxr1+uLIrTOL6Nv6OrMX1ELKHY+5ZEpr
	 0xFyebEUOoiVF052Fc970um/TCHrz+4q4xCKzIc/uSCpzvvHDRjghlQljxLolKLuq1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=stXG74nNEesA2EJvVze6FhU03ShfXi1olFfg2oJjQkk=;
	b=CK1ZXkW/l+WbuuPGqT7T0bhujqQQXzCJEFir9PzZfCPz8ss0FE24m2lzVwPV+gt7EO4J
	 D3ROwu2u0P1Clubyf/m/aCBv1iTzGPwbMMI9ncwoBFujm5gwjEjR0AKfIF5aXmHN1wUPq
	 XM/ovOIkHbOzK4s4Sve4dYNTkTfISFrCWJzyU7vGnNiQfE5KnLecqj/CtOpku9fReqcB7
	 ia6Q8Xbup4JLX6c/hvhWQ3c0rUOmZQlXE+ULwGT2V20QVvq1UmJA5nutDJqx7Wu8vlSVl
	 N/Ypc2xAOFiUudVndFTr9vSVOc0mqudXqJK8/aK+1EzD5EMia0KVdIdEhRmlKbcgIew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bFzrquZG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032780;
	bh=stXG74nNEesA2EJvVze6FhU03ShfXi1olFfg2oJjQkk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UTZ5TrOhzfyUCaExTKkYrV8LKcOaLHgXtsdLzOa4tncB8hoa3fuZlcyFY8JYmaitT
	 h7KsQ/p9SW/OaFxP9NrwkDy20BfRX+J205Zhv0BfEFc9NAZJXNMDm8C7rTitbLjhbW
	 4oDKKo/2Edxaq2aZKltO/orcg/CnURTDSmJr8Q1PEHiz9Qb67Dy6Q7hRJ7/tVjr19g
	 s02NcyErGje+AfiXtjyg+2u8PQ3yGRc4R8CNplqwQ33aLUd3ZiIka2Y9tbGdKPJhxN
	 sjCMpWNTxjbPC913CY2MfAgWH6tGjrtigzkGf+2y3ayuQn7ClSP4QZpyD2/vjJCsuO
	 ZvI+k33RkZP2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5185D607BC;
	Mon, 30 Nov 2026 09:59:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C60E49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 635FA6075E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EpRASNAL_Hu3 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 683FC6075A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bFzrquZG
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 683FC6075A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyAExu54z; Mon, 30 Nov 2026 10:59:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032754; bh=RORu4JHecgYZIcF8ErEMgTiUUe/9ZWGHw1sX9DSZxSI=;
 h=From:To:Subject:Date:MIME-Version;
 b=bFzrquZGiEwF+NZsyeIarl7vkjFNVlAQnjL/HXopFAooVEz9J5vp4S7WIvANYLtwR
 wQUKETYWEFWnGN0wlkE0ktuAYs5ozfKwIWEIkjjxc9wOYAK60Aa2K8IbmRgsKVw+m/
 62Ax/CDWg1BAlEMneNgpV+PjLJ6NiQajc+QGOypy/srkJmKF6R3hP3zD5GUZeT6l1j
 2mCuj7ES3iPTb7rfSZVOwygFdn4C5O+iNFrRie+AXJQxJGbqRcsMTKY7cSKunhH85c
 fm0GuA87x+xaxo6dr+2npXXj5M7fYaCafCbIgSUT4Pt36+HuUEFZOxT00lUrd/8CgV
 iL447RH0bhKJg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:59:00 +0100
Message-ID: <20261130095900.2656857-27-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEdQhgRRX1hxxastRLDdMdKROfpM2MKL1061nyg7Ol1/OiMUcJ8L1ouCFsyzttbPbq4B2eC56dni27osdlVXLbugz7zpLAYZFSscZEnL+JLSzyc2RPUm
 A4pklU8TUmLQcZYH/otmSaOAu+sZwyBtfxmdT3IzHOHzkoUA1fPKSBWHLBBnvKrmUSXaHoaBdIbadPo3uJlDMl0o1UWMpaZQ5SonXXAR5yI9gZSvW/UTrfmP
 UpqQnvKd9SN4ywxmtSzQd1pZX0AwLtwRloGgZVb1x+w5Tgne7Hky/pSVZR1alwBe
Subject: [Buildroot] [PATCH 46/46] support/testing: test_xen: fix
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use lower-case GUIDs for partition-type-uuid

The generated images are not modified.

Drop the corresponding entries from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                                         | 2 --
 support/testing/tests/package/test_xen/aarch64/genimage.cfg | 2 +-
 support/testing/tests/package/test_xen/arm/genimage.cfg     | 2 +-
 3 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 11d295dd30..6a64d06fc9 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -982,6 +982,4 @@ support/scripts/mkmakefile Shellcheck lib_shellscript.ConsecutiveEmptyLines
 support/scripts/setlocalversion Shellcheck
 support/testing/tests/core/post-build.sh Shellcheck
 support/testing/tests/package/test_opkg/post-build.sh Shellcheck
-support/testing/tests/package/test_xen/aarch64/genimage.cfg lib_genimage.PartitionTypeUuidCase
-support/testing/tests/package/test_xen/arm/genimage.cfg lib_genimage.PartitionTypeUuidCase
 support/testing/tests/utils/test_get_developers/0001-package-binutils-change-.mk.patch lib_patch.NumberedSubject lib_patch.Upstream
diff --git a/support/testing/tests/package/test_xen/aarch64/genimage.cfg b/support/testing/tests/package/test_xen/aarch64/genimage.cfg
index f792dea503..99e963c09d 100644
--- a/support/testing/tests/package/test_xen/aarch64/genimage.cfg
+++ b/support/testing/tests/package/test_xen/aarch64/genimage.cfg
@@ -35,7 +35,7 @@ image disk.img {
 
 	partition guest {
 		# Linux reserved
-		partition-type-uuid = 8DA63339-0007-60C0-C436-083AC8230908
+		partition-type-uuid = 8da63339-0007-60c0-c436-083ac8230908
 		image = "rootfs.ext2"
 	}
 }
diff --git a/support/testing/tests/package/test_xen/arm/genimage.cfg b/support/testing/tests/package/test_xen/arm/genimage.cfg
index cdb3dafa68..424abbdec3 100644
--- a/support/testing/tests/package/test_xen/arm/genimage.cfg
+++ b/support/testing/tests/package/test_xen/arm/genimage.cfg
@@ -29,7 +29,7 @@ image disk.img {
 
 	partition guest {
 		# Linux reserved
-		partition-type-uuid = 8DA63339-0007-60C0-C436-083AC8230908
+		partition-type-uuid = 8da63339-0007-60c0-c436-083ac8230908
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
