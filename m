Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF095606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=INs6Azf1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aCTZ6U0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F05980C3F;
	Mon, 30 Nov 2026 09:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mf4qj1AS0IbH; Mon, 30 Nov 2026 09:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D88580BCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032634;
	b=sOIi+IaVUI59004JflY2uEywMD51AKQt1J5iwhA/ApujhftOm1+V153IV8AmqKGoTy5k
	 Qa7rZp1i8qltS08WDTyFJ38kNAddDY5m7G9UOqVhXohoojjL15gJ7IyKMXnHUoCdQGR/i
	 ugS0n9k/uTp6rEipKIf+vwR7lV2V4ecYozeERRfSdybDke3Eacl3wBRn6gNLKDjXDx+XW
	 Zr9BxSHln3J6/Atrb09sFQWWD6AQPMc1/cynCrQiZCH71ozH9G7LN5oSo2lwV4uq2RwMt
	 nWrH9fBRsQuG32fOLDBe2GLweMQ8bw+WJDpE+rbd9zBhqccXXE/L+p0BRSPVhXyo9Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=P/5QDx5ChqJAD7UB3gDaeZHIgH3zPKXHbaGYVV09DG8=;
	b=nu1W4CTCv1Ah3UZ1ywIaAB8enn7012HHJSOrsraHAKb8kJdfRw8SSE4468axONBA/ORX
	 qUupf8ZEtf1Da0hFu+udWhTlPRUgG8nfIr0JIhkKuabalUeN5sbn4Wt3v8Y6471UO5Xht
	 Ajj5W4YZkGt+f8CpbFSd4ZDO6DqQmqAh3mSctM38dVpMBi2ynpK+FsD/HUfkjCHSjg1Bj
	 NP7/KdmRAQbSx2bYc+h+8hffLmkqlxBxNJqH4JW8Dg9QWob1OzUdAgaxa0uH2ZlSeO3oM
	 Lt/HUP5hPRIEXR5Zgl/HDLFFuUD9aBwVCvSO1/L6H/5bB6nTo9VktuU5acU0oKv88rA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032634;
	bh=P/5QDx5ChqJAD7UB3gDaeZHIgH3zPKXHbaGYVV09DG8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=INs6Azf1X+2OoC6XHeMkK0Jbe8LtRilcIPrn2w4L2Q2xcXuHR116NHl+c1rLSuifv
	 GL43VEchXLTq5mWw3YzGI+PLZJU2S9X2fhcLV0w+++z6Z5zI9MdI9c7aiuwWk55j2k
	 HAXCBs0i/yt7GoKcwPm/jVcQqaZVjgfRE5pFZ3cqNbHXx80H2g6sL6loLqHfmHQlYu
	 eM2WSVpxbyOTK8fXeFc3enombNP3bJjBK29+HpCibyIEvUse0H7pn8kduLr7tsAnjt
	 l8YCmyA51KO5YAcba+VTIMTKdIBsMG/crDbh5OsdfOwx5TmRVRicZriTAEqNY4WllQ
	 Ulu5WQs/gpYZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D88580BCD;
	Mon, 30 Nov 2026 09:57:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E0A7A373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C6162405DA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mUht3imRx3hb for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD26F405D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.46
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.46;
 helo=smtpcmd0646.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aCTZ6U0Q
Received: from smtpcmd0646.aruba.it (smtpcmd0646.aruba.it [62.149.156.46])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD26F405D8
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy86xHaIcghIEXy8BxTjOB; Mon, 30 Nov 2026 10:57:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032628; bh=7bKeGDwqVt5LLfvs9KagZMgSSxFkTM9rnyB1Bte9fWg=;
 h=From:To:Subject:Date:MIME-Version;
 b=aCTZ6U0Q6+n2428mnjAClGDkYnI28GmOEkd3YL/oVw1kElAt4gFh6oZFoEHCuTZbQ
 qCX2GpME8C8YMHzUngx9zdPRgwYk8CiYua5FS1pFcLLsNIAVoRuaZiXriZKPImQd4R
 bVC5a/6LIm9YkwXFP+GDsmQUQfCUsqTLURABRCaPqlbxyqv/1kGwwNjZnzfGD9bnNt
 jtr90tEm4+c60FGG8FFa7ynEpPHijTMzLQWkZ9MlmQe4LDnFCsq5h8jwNTB5GDPfqr
 WfRhxJX2gXh0HeRcv6t5lJV/F/wOiBT4gT9v/R0c+4NeaBeVFRqvPyf/VaAJpTjGsH
 5QIdMwSsX/6sg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 10:56:18 +0100
Message-ID: <20261130095702.2521737-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCMqHJNIrA1GidpK3/IOJ07d+aIUKguJHx02TZI16NBfhONYdr4MvNa496s9XyhZyuXtR2jABu72tuQGjfJIuN5f/DP2LrhxqKH9iSj71Lz9XcEzl4N0
 j5s20wrEx0VzaBwqapeuohepkdwDQd5n00OVQpRN3MctMb7M5Mo/RpwMiX6kmsGe6kRwQRby9CRnp5t31z1BZPCWoqobkms0DxTnK9g6L5/SJohToVLJIU3R
 Qdaz1g9MqqW/gilXcORBVvseevpDyPatOGKGehRpjy3sJPsDirA307hNAbVzRHiTNRA72Uj2M6GojejGQIm/1WWhkuyDrCOm/pZhQHieZBeSopTJnoex7HZF
 4ee8SlYPpEY1e6pvxvaUfDEIpl/2Zn5zwnwFN7Q1d4WJFLTPhn3tJkUA3GLE///w6upoMJj/iLnk+6Vm7kVBt4y/zWtp8syh+GfLFedCPzSZItHszbXTaVx7
 xNhwRzaGjPv2zw4aHSX3DffJwirWXjRQn6TXtgf50nMJT1PEFgXKzVDfIZfYmg85oboBpO9dOYODu5UwGFxy9sMYm5jS978tM0J9Jtw0XvuMv50KQFP1lkYI
 BbSjuEUyjwrzrALtZ9mw5NKRtP34VTHNkt5dI9PHfqo7eL6UebEaXgSwiR9RA9rFPc25whnG0Jpjp6X/oUNGfZ0vYUlrh94bvfWUOfpCDpK79z5Ic/I2otnV
 5wuFLgIazHLochijf1xMJ/bQ/qtsD4yCIF/ONyv5DLE3mrXTbF9m/Dby39dpdqiIO40b7fS1uqqJRyprp1SJyntesKZBXqGj3dOr0Avjqv45Os371wqXSk25
 bpHyfmJYq843HA4TKR47kY+uTPqndA9vMkmguWgjCE97HhMLP2hQNUGR29RepOtbKH6aMXdaXEk+Q+IsCSrFAzXZ3A5icyCht1HNkXOPc53fPiD7Nhz4lSRe
 hOLgF7DaQA9jLcwxoMg/daiAGC7OMzkwYC0yPQBWT+Y+LZXa05i2OhXWs8nv9BGg5wM+V28ixdVjmakUEXZd/SjpxBl5CEIN5LJLxNfn97itW/lnPIiKclEH
 KkX++RQeq5172JdVLVwk4NfBRNqgiDQIf8IQ2neDG896t7kv7ZoKfi5SMGA+zOThI9fBVpgcbf6axJ+jK3VEdcNmTOXdjLWpQAF9gN+QwY0dXRdPRJFf8BjC
 1BntHc/z73JJvZUXyKaOD9JRcJtsx9OLvkXDnDja6VVC/3qqJDngm820XXWMSC7bqVbU9UItYjEbaVPiMnbUkqK6LXl9I/LE6yAQxcxvrBWHgqbHgq2xkf0t
 xO2AdvmSeT8OJYQZyGlb2SBydLviJROeWMy9G87bctrRxkvmuDpbfWysBLCQ7D34PCphEChWlS+RCW5n1QfI7Dd5X/ZGqA==
Subject: [Buildroot] [PATCH 02/46] board/aarch64-efi: fix genimage-efi.cfg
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
Cc: =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Bryan Brattlof <bb@ti.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Heiko Thiery <heiko.thiery@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>,
 David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>, Eugen Hristev <ehristev@kernel.org>,
 Julien Olivain <ju.o@free.fr>, Damien Le Moal <dlemoal@kernel.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Romain Naour <romain.naour@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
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
 board/aarch64-efi/genimage-efi.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 1e1147a6cf..452668797b 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -1,4 +1,3 @@
-board/aarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
 board/amarula/vyasa/genimage.cfg lib_genimage.CommentUnits
 board/amarula/vyasa/post-build.sh Shellcheck
 board/andes/ae350/genimage_sdcard.cfg lib_genimage.EmptyLineAfterNode
diff --git a/board/aarch64-efi/genimage-efi.cfg b/board/aarch64-efi/genimage-efi.cfg
index 207fc3e3bc..d5daa5fbac 100644
--- a/board/aarch64-efi/genimage-efi.cfg
+++ b/board/aarch64-efi/genimage-efi.cfg
@@ -3,6 +3,7 @@ image efi-part.vfat {
 		file EFI {
 			image = "efi-part/EFI"
 		}
+
 		file Image {
 			image = "Image"
 		}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
