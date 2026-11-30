Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE78606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zsw7kZ/9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TI9Y9ADY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE97340621;
	Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WHKHcTeVbkji; Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2C7040619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032753;
	b=HWwkWCgtyihIvx8FRxJuLzjeaH/VvhXOdSVUY8YW5QAIaopvF5WH5EKpb0dOqefwQFNb
	 e5UvYiylAt6+XzgD8U7qzY2zFCMkB/IQJsp6BfjndNBZWppiSocEsrCaAR/2RmeF4Lc41
	 RLHqas08o4n6Kajk9v0novt3Yd9WZ7iHEOf6K4XYfF0yl/oINUHbUBhOVC5HRj+wzZQcs
	 DMOXl28zTEQo6GlHVyy1hlB/t8kD9DwvGJpOK3dkj8F4flTVahAmt756FFUpEnl+sMWFc
	 baafN76dinhOXHbVeZ5mlol2Ebmt9OdaH2Xi/e+NtsQSAtKX73L7O7eOiYTffXdswQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Dp1kyRyaQfQ7S2o+eLEpQp0rMIP3ArKGB/T6wekV0ZA=;
	b=iijeDjICS5vUmOyi1tb4UyOZC45YUoZ1wYUSy2EMSu73EyNz9+Pf2jqdktNFLhDJ6nk4
	 MTMhVqtAOu0Zc5woMj18H1ZzQ4bHBB04lzWSZHAokfYZsoaDoSUhQ0cUfE9IDyCr6F85d
	 nBGjIv2UQugslOPGfRkxum6Skw2hddORPAUKCzGg3kbfCI7ky9o0L4lNqZajaM7r5mnQz
	 qVszd5aZ+1ZVD9ge7DjHqB88HTHhIXWpANAHRDWxYSZ9DTxtpn1oWbN2bb+o6veMcaPgF
	 ro83NKgh5L8uXxmR2k31gDcRg1KlwcQK6aYl1ypAa0KRU9nlt3syioJoIb835OF3Jtw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032753;
	bh=Dp1kyRyaQfQ7S2o+eLEpQp0rMIP3ArKGB/T6wekV0ZA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zsw7kZ/9KXIu+3C9mUrAhQ9aM5VNBsTAumHTczIA9ZJMN0oSrT1A35x0P4ZYbt0NU
	 itt21lLcGKW5wc7l1uJhjOsa/lL7fbuAg3/dge0aSqErONIpIP2bOQN6/PtEnRiUmQ
	 1lFp/s4ydkhbhug/MNiNm0otetFC+ff97dQZu4JnB/snGxhxgDkR6Inu/FZKdsQxvD
	 Lg4mB3ce3PgE0vyBv71zZ1eZO0/BhaU/iKYv2DbkUpPs3eExjjTlNlxlQWft99mjN2
	 KF09x+u/VT+43sygZUylynFlJ6Jr5WqDIUDqX2DCkLPjmCMXDhnuKnSR/kqm66DM2n
	 NoAyi4MeTs6Mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B2C7040619;
	Mon, 30 Nov 2026 09:59:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D93BA373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF6B74018E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6FJox2GNI1tf for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CFDF740072
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TI9Y9ADY
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CFDF740072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xX; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=J/vyFRKh1/QpT2Pdu9RC6WCJrc8ADfoYBDQz/9oiO2k=;
 h=From:To:Subject:Date:MIME-Version;
 b=TI9Y9ADYmIrVggVOdEXZM+OvbKr+cPsThf/QvcpNokrBFX9KxzrrZYyj0DBMh/DOg
 s2u8Q66lxj1eOTW9/eB0DM6Bbn6qc7TBbWriK9x5sgbpkSJFmydVgMjzP2il5IkLCZ
 JLfiNj1WnH39GQi8GcMZY4zo3YheBS5YMxPM5aVd6dKZBYQ7jXU3FxS0gaNkZYTRY1
 +wxekvJWAW4+vHPEVzzbV3W0Yolw4MAIHeaA89YNu3NwG1WMBDpIHssJznN2GGnLCn
 IJ7V+u4gs71/C3jzMS1wPp/5vkwndO8B6fSdRFRdMebQff3rh7O3U0dMLE1otJ1ttM
 cMUiAmDhULVdA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:40 +0100
Message-ID: <20261130095900.2656857-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 26/46] board/octavo/osd32mp1-red: set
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
 .checkpackageignore                    | 1 -
 board/octavo/osd32mp1-red/genimage.cfg | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 3cac68c706..6369e61e72 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -30,7 +30,6 @@ board/nexbox/a95x/post-build.sh Shellcheck
 board/nexbox/a95x/post-image.sh Shellcheck
 board/octavo/osd32mp1-brk/patches/uboot/0001-Add-OSD32MP1-BRK-device-tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch lib_patch.NumberedSubject lib_patch.Upstream
-board/octavo/osd32mp1-red/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/olimex/stmp1_olinuxino/genimage.cfg lib_genimage.GptPartitionTypeUuid
diff --git a/board/octavo/osd32mp1-red/genimage.cfg b/board/octavo/osd32mp1-red/genimage.cfg
index bdad191489..e512fa1f97 100644
--- a/board/octavo/osd32mp1-red/genimage.cfg
+++ b/board/octavo/osd32mp1-red/genimage.cfg
@@ -5,19 +5,23 @@ image sdcard.img {
 
 	partition fsbl1 {
 		image = "tf-a-stm32mp157c-osd32mp1-red.stm32"
+		partition-type-uuid = L
 	}
 
 	partition fsbl2 {
 		image = "tf-a-stm32mp157c-osd32mp1-red.stm32"
+		partition-type-uuid = L
 	}
 
 	partition fip {
 		image = "fip.bin"
+		partition-type-uuid = L
 		size = 2M
 	}
 
 	partition rootfs {
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		bootable = "yes"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
