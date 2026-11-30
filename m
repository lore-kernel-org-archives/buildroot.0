Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEE6606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AgaPSB5b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H4zx0j5F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 995F1606C1;
	Mon, 30 Nov 2026 09:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nOZ_7AC6c7By; Mon, 30 Nov 2026 09:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 532D46071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032746;
	b=Dikt8ija4+C6zgsQy4cCQpM1pmQJ8otPoGekLz/DobPGgyIdX7gChk2S9YE5EyZc7SKO
	 oOMJ8aBWyApgIvaNQ/mtV3C8ZlzsOhlJrUlNWOVdqlVt7hUrKhIAfnRJPRKFehbxPVTnS
	 cLhsl+nycrL2npaS2PYxEwKJp0vO89I/GlO24xq9OfIQmBd23dhAYsgjBLFH61xmXi4y4
	 3YXIXXhmoa49s/jCgmPxToQrGDcrmaskD9la+fGTuFTjm8XpeHFprgYvE1UfCrjW3r4r0
	 bYi9v+3hDPRg8la9cqbPVmTBiYnj9J0wlFQaRugGCoD8ZE5wtxO60gyVO3vnEmWBeig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032746;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MvRDwwOdxwdVVftkLFsiSXnXU3fZKe8QLjZnZZKV8Sk=;
	b=oIAbIAv9XuaIAfqjgkWD8pmmOS0rPHt0fM+UtwwrxkmCIaotqooM8MQTstCh/VrF3akY
	 mHH+qODnf+uy9VAZ+2VAM6N0v0SETVBZZg2ZdoBQBcJDQEQBhBExGAGdyyNUgbKh6MRoS
	 SGoEyx5whblCtObQhdyL++Kqgqh6CbrHrwSl+1Qh7rh2gNk4kzrmL4fvFWg9wg0V+LiQV
	 SeBi3h7snjhGnv0D3G4239Kfti6BIVxUO0J5/fPzDZVihdFobgo3nccsgh0xZB+hOL3jp
	 c66atIlPW1Pzsc3Fa296fIfpZOxNAkOAPIt1FRw6KhyhOulu7qDW7oxMIoQEVmTPc4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032746;
	bh=MvRDwwOdxwdVVftkLFsiSXnXU3fZKe8QLjZnZZKV8Sk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AgaPSB5b+rQiONoJt0+PyM4b5HtS+Yqgg14y+NuSJrtcnWQXD2b+mUys55HKChMB+
	 VIEOB2xz0YofsdD+FsoPPPRn+Qpz+VHGsm2drarhMzxlvnUyHwvyFspRy7pqRm+Yh0
	 CsajN8P7PGEMD7Ybjh8UUhddWSmZctfxFl6V6Q70iK47Szt4LV7Fli1Q1v4ie8YeHG
	 uRHp2VuUgv/Fy8zgfVa0/DVc8cj2ouvjKtu4EdfFIF5Nwze35mcJtEhpc/+z1Y7+pn
	 XSMpRz9i0FF636cE3/kJUNg6nCchoR2MRIhsmwFxJF/q84gkFFbQZevnhDUB0e8og1
	 72oPDoKNVFEmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 532D46071C;
	Mon, 30 Nov 2026 09:59:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 57977B6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4996040607
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hNYhynnynRIw for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 663B240603
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=H4zx0j5F
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 663B240603
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA0xu4xE; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=WekC8+VlIE5QUoFQaTLllOxZuoICl4peNCGyNYOmFaI=;
 h=From:To:Subject:Date:MIME-Version;
 b=H4zx0j5FRCTySQXoBSA1asRVZTgMF+sv3L0ir4ChNCyMeuPwPGuYxawZwlCtsJbn5
 dJtlnJaOY2+6S+L+tS1HRjir/F00+NgLZnHWEIpbR9w8NO5QViVVpErKHeKqH8yQ3P
 KzfM+kdryfvZRFAvQd2+kH6wCu+TYUJvoc2IYIf/G30WHZkta8OLNWcatHYgd2PXd2
 yRTFXbEn4Nix0RNT8MEkRT1IE2gWlHSNTgLmo9QKgNxr207pdwYl73f4B0leSk02DD
 vppH8qt+8Ma/TpHZtEzKRy8ef9olmIgGZ7RVJYHYmjGRpim/JUQIGS5jrIN6U7O9ir
 zesKhAKbSjWpQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:37 +0100
Message-ID: <20261130095900.2656857-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 23/46] board/microchip/sama7g5ek: fix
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - add the missing empty lines after nodes

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                    | 1 -
 board/microchip/sama7g5ek/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index a1a19a21af..422838c6df 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -25,7 +25,6 @@ board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sy
 board/kontron/bl-imx8mm/post-build.sh Shellcheck
 board/kontron/smarc-sal28/post-build.sh Shellcheck
 board/lego/ev3/post-image.sh Shellcheck
-board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
 board/minnowboard/post-build.sh Shellcheck
 board/nexbox/a95x/post-build.sh Shellcheck
diff --git a/board/microchip/sama7g5ek/genimage.cfg b/board/microchip/sama7g5ek/genimage.cfg
index ade29e4b5d..6162aecb23 100644
--- a/board/microchip/sama7g5ek/genimage.cfg
+++ b/board/microchip/sama7g5ek/genimage.cfg
@@ -9,6 +9,7 @@ image boot.vfat {
 			"u-boot.bin"
 		}
 	}
+
 	size = 16M
 }
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
