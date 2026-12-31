Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB792606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CT5v3kSg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8766360639;
	Thu, 31 Dec 2026 17:46:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZG6lhVUNqdm; Thu, 31 Dec 2026 17:46:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ABAA260710
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798739208;
	b=NWeI9Ypj3iusNubDS9qaVyPV+m2nhKNyJjfTzVgUm/TZGCITU2IRUSYYKBSq8bZP5PRe
	 IyU3w36gXGK+pmVOPMtD6I/U08opD0lJ98krRNtK1SOyMCPMC9EfJdbakJWKVbng202Jx
	 vKeeqS6qhjO6Cmok/ISdH1niOVP96zSH5o1Y7EUfY7PMULBWdw4Wr0I6n1sumYx9CP/aU
	 n00CLn4NS5GIEdjqXDnWILJhIRchE7njusIJuJYJn2/fFEFNuLT3vmRotkUcdtqAS51N/
	 M/Ce2gHbsItZqgvWxkIt5DWoZPrc60SXQ174LLRNutD2MGHaj4AlP7tSIj/W1jKX3Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798739208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xU4f5HZmO9FSDVKwwHuNI5YoJpLNjmzEfE7Bp97nNbk=;
	b=M0Ha4PeTLTWM6toOU4XT35zlo4ErexFR+tsjrw7roDTgGU1MXVVM6t2csLy2pzWUWlnR
	 1dscqyYZAgElUQ9rPl3hIJrQFpzbtQThxIilDrNuUbKE4Z12IjWoMwpx1vr/dD8m5608F
	 TcHtKOS2E4Duvc9V21qDmDGVKzNHzoPtU8IIADjsub3BZjjF0STwAY/8m+skGFTAKMPEe
	 ztoYMOf80OCk8GMlce8Xgwz0roO4KH2UIoPXnO4AughFurEzogfFLAHkrvIzu+XRCa/w8
	 xQZ3Dla0kLUnCwbFlArtUCADJerulfHfwK8TjW9HtGZhbJSF2sJiMbYTxYmuiw6gAZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798739208;
	bh=xU4f5HZmO9FSDVKwwHuNI5YoJpLNjmzEfE7Bp97nNbk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CT5v3kSgjmT+h4XWGtvhZmgQu/+8hCTTV8eovQ8jHUj2d9oA8w63trBT5iXypeegN
	 aac2yG5QaZ0315Zn2To5bruUnmn8BjyCuvKCh6cyZC9ohQi4n6kwkCUq3aVt6jpLP7
	 NrfsAm5Th9qeXJ3jTLIKCRRrE1HZvT6L1oBA8i+LSXsJCRDFkCjZ1ch2XW/o8UbFul
	 wDITmzAyBsFqu3rMTAX7BNpUW5Gf29rUa5L+dpZzss6oHBqdYBZRFKOcoBcbuiZHV3
	 AnGTX71XGuG9g6qyLo+wXUtoUrrtFXMxanT5E+o6aVJW/fgQLcVj/C+pEEvzeZWluw
	 TIZwtdQSIT8wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABAA260710;
	Thu, 31 Dec 2026 17:46:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 70212E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6201D806C0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLrZWNhXcAY8 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 17:46:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A171D80683
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A171D80683
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:43 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 18B3F5FFB1;
 Thu, 31 Dec 2026 18:46:38 +0100 (CET)
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>,
	Julien Olivain <ju.o@free.fr>
Date: Thu, 31 Dec 2026 18:45:57 +0100
Message-ID: <20261231174607.2215614-5-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174607.2215614-1-ju.o@free.fr>
References: <20261231174607.2215614-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/6] boot/arm-trusted-firmware: add lts-v2.14.x
 selection
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a new lts-v2.14.x branch. Add it to the selection.

This commit introduces the lts-v2.14.15 TF-A version as the latest
lts-2.14 series.

In TF-A upstream repository, the "contrib/dtc/" directory content
was replaced by a git submodule in commit
1604aa880d59bd7d8133df6d1d583a426ce9ffbe
first included in version lts-v2.14.14 for the lts-v2.14 branch.
For that reason, BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_14_VERSION
need to select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES.

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
 boot/arm-trusted-firmware/Config.in                        | 7 +++++++
 .../lts-v2.14.15/arm-trusted-firmware.hash                 | 3 +++
 2 files changed, 10 insertions(+)
 create mode 100644 boot/arm-trusted-firmware/lts-v2.14.15/arm-trusted-firmware.hash

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index 50bf764443..18f677a5a7 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -17,6 +17,12 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
 	bool "v2.16.0"
 	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_14_VERSION
+	bool "latest lts-v2.14.x"
+	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
+	help
+	  Select the latest LTS v2.14.x version available
+
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION
 	bool "latest lts-v2.12.x"
 	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
@@ -77,6 +83,7 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_VERSION
 	string
 	default "v2.16.0"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
+	default "lts-v2.14.15"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_14_VERSION
 	default "lts-v2.12.19"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION
 	default "lts-v2.10.41"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_10_VERSION
 	default "lts-v2.8.53"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_8_VERSION
diff --git a/boot/arm-trusted-firmware/lts-v2.14.15/arm-trusted-firmware.hash b/boot/arm-trusted-firmware/lts-v2.14.15/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..a02ca5b55b
--- /dev/null
+++ b/boot/arm-trusted-firmware/lts-v2.14.15/arm-trusted-firmware.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  6fc092cd6fce00d2f9d5a7c0330fbf190e361ff806fe44237af9c99db54f3020  arm-trusted-firmware-lts-v2.14.15-submodules-git4.tar.gz
+sha256  09f44a14b1ce520362293c5b4439230041b72564ee5dda6a07cf401811069b26  docs/license.rst
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
