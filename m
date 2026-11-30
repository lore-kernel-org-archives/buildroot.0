Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6F0606A329
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RSMK2Fo5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZwKDm0cm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A918B607D1;
	Mon, 30 Nov 2026 09:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 80VJTlZKWAlK; Mon, 30 Nov 2026 09:59:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93FBD607C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032785;
	b=gx8LjS7N83FNFA9YQEf+GwgKPBfFGE0KG8LpCFrsZxZ6eCgEKGPoFvVtRGa1ckH4kSJb
	 jD8VzzeOB/ug4NiiBwm1uAeXwSqNswS7Od6iwJXpv39FL8CCQQMUaOQsyya8IL82mY37u
	 YZ+S++ub2Evd4/DDZ5GEHQ9W+JamFF+fSkBpKEygoa4x974gxgKVxL5wk8U6+Yq6amxxr
	 K7B+Lg9g2G5/S4A/E7MDsXVM2mgYGHvs5YrK84th7/V+cWqLwMDbs0+FXaZm9Ab8kI0wi
	 ycPUmQkuCe+X6LlvCIo8qzwgCD7tZXIW/fdEWHJsttREpfVppRyNn3BRs6d4ik2YJZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6gW8YWYOmcyGFqno7fAdDusWWHRXApIfWNqFL47Se+0=;
	b=tC7G+qdyLyW0zNERVmQB+avRPwg269iYEZXHPIeQcZsCyBXtTyKxccmwc8OQSDMJpQvU
	 Tcloqv+pCUygb78IhEqGofgcotaDQ5XhzH/tc8/hJBC+gIRqt2EOULhDyNWTCSw4rXGJK
	 hej2NWblqW6CiYgsOXn19GWI1S9UE3RZl9ip9VoSBeC9O5x/q4obocj0ttxuZ9BcVN+0B
	 JQDMrBLE0gZeOr3EizuR2TmK3tQKnQN/8iwtmWzt+F5ytZA3/Ac0Xs70zBBEuItu5e4ak
	 yFtoVcd9+VTBxONN7huY06a3GxTGifq77/GVcoKwm5Dg6W+xqyy9H2LgRypzc8H+RIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZwKDm0cm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032785;
	bh=6gW8YWYOmcyGFqno7fAdDusWWHRXApIfWNqFL47Se+0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RSMK2Fo5XAWBZdQvsvAPOQb5/7wGPI2YonF6wH/tvMkO7mZfNUOMhaOOOtOcSUhh9
	 3xZc0RigHTtaEsk9w5YMQuZGXV7z0gY8M6gvXpTdvliKVaP+2O63JA8y1tyAWzEZ44
	 vPltBbjDW2o6s9G5HXgdjUWDoGNJCfih9kM7F6vibnBnkAgWgwCaeX0zt0qeRiTdua
	 6s2e1/89ZuCOBH9/2THHaEAJgicXYaxFt6Aq3BC2usv8BjcS53m4YetJOb/lIIfN6X
	 /WtQlGPp8s+XVn2AsPjRVlXeCY8CRuQ6ZjWzPyBIebN1gs37Ow+vZ0hFny3AqQMeE0
	 eRWW8JcWiVQyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93FBD607C1;
	Mon, 30 Nov 2026 09:59:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D36E49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5E5C06070C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GHrBitUII-pT for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E6DC60721
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZwKDm0cm
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E6DC60721
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyACx1ewe7fl5XyADxu54D; Mon, 30 Nov 2026 10:59:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032753; bh=lys/TMKhXuRvQVWLUIEGDqME0KHN1XLHicMc+5I3Vx8=;
 h=From:To:Subject:Date:MIME-Version;
 b=ZwKDm0cmNX0a/yVi0lPoZfii4nhvZJhgtFNdEhgyvo7IePO1zbwQ4zRpVKDTYFm9D
 WTD/xyxBLjscy2V2j4HEqrMB36tUiAtc1Awfi68QxBc68xO7GcoC6s1PhjUVR4zXvG
 nt5b0ZhRWVd9nJp/3ynOvyYj+drgrVp0bCz+zn9W6S8sbMvwNqP3paCPCtjMrFkFUQ
 OFcVG/74oVHlFZFG36Tn9/JkCGmXctHd90pczk8IzjiLNVPKF9vx9up7/T/K/8hj8g
 bJyl/uw0XtAppdBxEgH216oiVGtqw7XQuIvH8U01aYzbrJNHXbr2nod3f9F+ZpSyxa
 w7dSa2KjODLBg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:53 +0100
Message-ID: <20261130095900.2656857-20-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBvyX71oYDaVzhFhmV+B3fsec56uIiBlPcgEi+cTE0yxq6hm93VrGBYESdxjgU1S+c5VaN3s46R2N9iIVCzUxDrWyN4PHOP0IgMqZeFnqkhdwlG4UwNm
 bWJR8dodoRkXOGZCw10Kd/Zyl0j8QxGZdA8hz9tgcYA/oRmneRBkmCXaLQfChqgaZq0i+nXOJD+zIYSUVPk8U60iwENT6k3+WexadvVMqC0SCeoqmCzPQMKb
 Q60A0qxaDkL+sIr7k6MgWPNxxXpaJ22MKcl4Wg8X4lZlU4t3rVkWxNd1kkG38KKP
Subject: [Buildroot] [PATCH 39/46] board/radxa/rock5b: fix genimage.cfg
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
 board/radxa/rock5b/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index ec2dcf7cb2..206e30c55d 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -39,7 +39,6 @@ board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-sp
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
-board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/raspberrypi/post-build.sh Shellcheck
 board/raspberrypi/post-image.sh Shellcheck
 board/seeed/stm32mp157c-odyssey/genimage.cfg lib_genimage.GptPartitionTypeUuid
diff --git a/board/radxa/rock5b/genimage.cfg b/board/radxa/rock5b/genimage.cfg
index 070cc03dc2..90a28449ab 100644
--- a/board/radxa/rock5b/genimage.cfg
+++ b/board/radxa/rock5b/genimage.cfg
@@ -12,7 +12,7 @@ image sdcard.img {
 	}
 
 	partition uboot-env {
-		partition-type-uuid = 3de21764-95bd-54bd-a5c3-4abe786f38a8
+		partition-type-uuid = u-boot-env
 		offset = 16M
 		size = 64K
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
