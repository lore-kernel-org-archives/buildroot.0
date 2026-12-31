Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11AF606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kUdOgQwH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C00EF806E8;
	Thu, 31 Dec 2026 17:46:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DnciuFaB8NzO; Thu, 31 Dec 2026 17:46:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EC8D880683
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798739212;
	b=Amr/p2KdDYy0fmcnJ8fG8xsN0XqfV2xTXX21VV8r8qgx2xtImEqzIqFt7Z0uhWTljjyz
	 00tKVwucEmIileIyaa7V0UH7D5AN3GxGXMMo2Mj01266PpD6KU7axMmlUP2M+vKoNo1nZ
	 gzG4v2fmoFQnj+NHlDmYmpREArPWRIlKZqvQbTqJAjxQGCCtkq7EhDy11vUmfZLfFUO7D
	 0Pf6AvHjfZyWBlWJ5TOVfUjyA6GlzXB1xgYYANaKYq2xjlLfdaI3c3KDnNsCVinvn6s7C
	 +rQVI4vYkYCYuubmxm8f6zSbgUozyPepGNaLdXdF50fgEtAf7iaMVm7P14rSV1lKJ6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798739212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3f5sdvjIG0km9nEVtq3WJ77dd1bIgPEKAFbjraUdt00=;
	b=np6qmpV4SlD/wmlVXeoxGliNFDCmEJD8o9kvzB1iHhcXyflCEvQQAssQfzcpFcA5GR/l
	 UBDGSnPqzcMQB2z0dePYFWsByc6vC3zehQXxHpFqPQY1BZfbARPZEInCeti8R2bvpdlw/
	 Pvkk/yS3Io4O8Sd7zoWr9uPnT61yrk2VckQ4zHq2MmeQGe34Y4cJ8IGWLKL/qI2iw9SIb
	 9Nl1J7eLD7B7h9E8CnFqTZEj2+o2+ccgZxknOi5d4n/dnqEpF+6Rv4/DLRVt8jhPY0sUt
	 hKt7K5Je4I0GA7c5X96q7UiUg+yW9x8xkd702wkVvgOjuuGF9q5egmpychXhL5+unDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798739212;
	bh=3f5sdvjIG0km9nEVtq3WJ77dd1bIgPEKAFbjraUdt00=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kUdOgQwHZxVDKwQQgklW7G3tabirgPMRdinonqCUz6TsSdLEVzK/iTB00NJZKqIfw
	 BQFI+Cy4RzSRF9/Dv18vAm/IdDVsBuoGIdvvhRK391lM0P+3Q78CwbhBVBUPd4RNgV
	 J/g1/dCisnvwn0TtxfCz9Ntx4Kb5dWF9QtZDZlmaRdzTwm2YOc9Gm2OTgb2XuSerRm
	 KXorIVzIxShSscg3M+U40ISTvf1cFLCCChavUNID3m5OwUMp2XD1x140iJ46zih53q
	 oyugg40kpb0AKv2jVvxdm77/km6SafDpKOTnfysvPk0Fl5dKdf0pUpBdf13PHmtbZ8
	 d6S2q4IW/p94w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC8D880683;
	Thu, 31 Dec 2026 17:46:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F090E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3497C4019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAUWvkGME_xV for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 17:46:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 83A424018B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 83A424018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:47 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id D2E836013C;
 Thu, 31 Dec 2026 18:46:41 +0100 (CET)
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>,
	Julien Olivain <ju.o@free.fr>
Date: Thu, 31 Dec 2026 18:45:58 +0100
Message-ID: <20261231174607.2215614-6-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174607.2215614-1-ju.o@free.fr>
References: <20261231174607.2215614-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/6] boot/arm-trusted-firmware: add lts-v2.16.x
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

There is a new lts-v2.16.x branch. Add it to the selection.

This commit introduces the lts-v2.16.0 TF-A version as the latest
lts-2.16 series.

In TF-A upstream repository, the "contrib/dtc/" directory content
was replaced by a git submodule in commit
818f7228e1190f65e05c7cfe1fa1c7777d3a1d91
first included in version lts-v2.16.0 for the lts-v2.16 branch.
For that reason, BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_16_VERSION
need to select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES.

Note: at the time of this commit, the latest TF-A version corresponds
to the latest lts-v2.16.x (which is v2.16.0). The purpose of this
commit is to introduce the
BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_16_VERSION
Kconfig symbol to let defconfigs starting to track this series.

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
 boot/arm-trusted-firmware/Config.in                        | 7 +++++++
 .../lts-v2.16.0/arm-trusted-firmware.hash                  | 3 +++
 2 files changed, 10 insertions(+)
 create mode 100644 boot/arm-trusted-firmware/lts-v2.16.0/arm-trusted-firmware.hash

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index 18f677a5a7..a7edca4a85 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -17,6 +17,12 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
 	bool "v2.16.0"
 	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_16_VERSION
+	bool "latest lts-v2.16.x"
+	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
+	help
+	  Select the latest LTS v2.16.x version available
+
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_14_VERSION
 	bool "latest lts-v2.14.x"
 	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
@@ -83,6 +89,7 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_VERSION
 	string
 	default "v2.16.0"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
+	default "lts-v2.16.0"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_16_VERSION
 	default "lts-v2.14.15"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_14_VERSION
 	default "lts-v2.12.19"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION
 	default "lts-v2.10.41"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_10_VERSION
diff --git a/boot/arm-trusted-firmware/lts-v2.16.0/arm-trusted-firmware.hash b/boot/arm-trusted-firmware/lts-v2.16.0/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..e56a84c985
--- /dev/null
+++ b/boot/arm-trusted-firmware/lts-v2.16.0/arm-trusted-firmware.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  a2a534b83944c1c5746f4a0b8d380a1210a7d603cf83ea0e59ca8dc31cd36a02  arm-trusted-firmware-lts-v2.16.0-submodules-git4.tar.gz
+sha256  09f44a14b1ce520362293c5b4439230041b72564ee5dda6a07cf401811069b26  docs/license.rst
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
