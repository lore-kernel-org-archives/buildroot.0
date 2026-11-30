Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F350B606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Npg2Va/o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MgUBnx8a
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D376A405E9;
	Mon, 30 Nov 2026 09:59:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FdUVTYuXVp-a; Mon, 30 Nov 2026 09:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 03EDF404EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032769;
	b=DxKUOdfgVoIaa6AX4kZK/jLEATLMF+pNk0uFox5aa6ihH2ItZaz729jbRYBkwusL22Rj
	 Pha+yT0UeBNKNWHzezLidCPS/Ca7Jq7kpLOmruupWSxLtKyTzLVarHa6rcZxSbILb4qpU
	 cQyezHs+qL9wj3mHrqywEvY7PaImfgfhfqZHwWy8irZbJzaqFqmlspofZ/bemG2HhGtIx
	 8aHkDm0P2dQEoKCNa1eBCfMD98SjgCpx3LViX+o1ZrUApXY6/OmO+6q6sshkYqbWEdaQt
	 cVzyp8WitCklMZiIbkEYgJZY4biLHXOgcFzJ0d2GGQgKUne2kOzmiKQGTfvsr6UkQRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=oKFsMo2nJHO8f/lWynsLTTZYD86dBcfbroePIq76pKg=;
	b=ESpScSBvWu/kUusaWjPxl8xjegHanlJlCToCR9GzA5sKRnl+Sj+WPIMTG5Q6uWOWBrvm
	 /FT6tWCokEN5yWNgD7bZrS2QKYMDsXOHszyTTXmC5ymJuEuCIqOPVLfaefLX/xMH3+sXY
	 erEtHIzUPbDgZyPv4uYNMUEnTuznEWMVcm0Wl2WJlPE1qqB+GR67e/vgtC/u9rU3Mz32e
	 gx/GGrCn1339FbSyMCVPx0dajZGCiyu2an3TsBu8d7I+TKB68Tr+M/JQJvViy5gJQr4+M
	 jloZ7uL7gDfneO1x6BoHrihoYU6sNwlThVNPaKQozzQjaTnJMjziR2WQuh87hnJV+1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MgUBnx8a;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032769;
	bh=oKFsMo2nJHO8f/lWynsLTTZYD86dBcfbroePIq76pKg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Npg2Va/o9JE56uRUvqyFCX2fiuvZoPXEu2oGWRCh9tBbEbs1KWjSVy/UUXn9/Ltsl
	 9GEMX5qFm1udC7cu1PutYhXzGeIKEnIAqHESsDwkw+wWQ/h2Yo2tKOv5jJYjEMbPpU
	 DTOIxtWY/iI2pUpp680fhNSWPOkWOEfwQMWWwf9JWgvnMpwT3Y9ee43WJ/PEQthJe5
	 N/kaUHaECqkdbXfnGffBdlAM3rH2N4OgSBuMYwklMngzdZZFIWdYNIXNKiRLZAQmoS
	 5JuwwzeeoD6nrANTlLiu0bsSeP6EC87wmGa2UGWoqkbkWXaEW09kw+iBqmkVoqQCkQ
	 cZ2Tj08kV1Hyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03EDF404EF;
	Mon, 30 Nov 2026 09:59:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 131EE49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 04F6D40627
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G5WLFPP4Z1CV for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F369F405F4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MgUBnx8a
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F369F405F4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xb; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=Miav7ObGWsS6P6ip1ycavR/djE1ILA05s3m0GM+IJo0=;
 h=From:To:Subject:Date:MIME-Version;
 b=MgUBnx8aEuccw7YOy8MXE5EglkKyhb/Jl2LORotn4lZZ70ck0jABI2IfuLsxHaFTE
 dF00I4g5x3IO31IVauk5WduH7/WBiB8vazzzEhadxyKnqP5AC2nul7FxzdnQIpm9Wq
 SN8nbX+w2iQmVw9yQo9DDXSgTk2lIdSm09OPFSssJCbxAHXVQxSzXxlihpixkBX1SE
 jwi5SgX9x2BSN/uM5gx8D+z4G4Do1JxgTENvHSOcqvwAZ8t/YUfbkpVcizHnKXX6CA
 UoBC6ps5fu7c5LqbP551+fsOvTV56iRGf/ACb6k/YEG8WJW8YCuHkpFf2+W21uhGyd
 LC9t3ffYdKZVA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:41 +0100
Message-ID: <20261130095900.2656857-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 27/46] board/olimex/stmp1_olinuxino: set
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
 .checkpackageignore                       | 1 -
 board/olimex/stmp1_olinuxino/genimage.cfg | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 6369e61e72..be07b1188d 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -32,7 +32,6 @@ board/octavo/osd32mp1-brk/patches/uboot/0001-Add-OSD32MP1-BRK-device-tree-suppor
 board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
-board/olimex/stmp1_olinuxino/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/olpc/post-build.sh Shellcheck
 board/orangepi/common/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/orangepi/common/post-build.sh Shellcheck
diff --git a/board/olimex/stmp1_olinuxino/genimage.cfg b/board/olimex/stmp1_olinuxino/genimage.cfg
index 02800db8d4..be525530ec 100644
--- a/board/olimex/stmp1_olinuxino/genimage.cfg
+++ b/board/olimex/stmp1_olinuxino/genimage.cfg
@@ -5,21 +5,25 @@ image sdcard.img {
 
 	partition fsbl1 {
 		image = "u-boot-spl.stm32"
+		partition-type-uuid = L
 		size = 256K
 	}
 
 	partition fsbl2 {
 		image = "u-boot-spl.stm32"
+		partition-type-uuid = L
 		size = 256K
 	}
 
 	partition ssbl {
 		image = "u-boot.img"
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
