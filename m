Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65A2606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nmFa/Sn1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 850CE40583;
	Thu, 31 Dec 2026 17:46:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWQ2CtmUY6Oe; Thu, 31 Dec 2026 17:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7A4E340613
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798739203;
	b=GNtU6DroHn0zte7dgq3Sz4BKWbOg9elhuG1FqL31yFYYMCg1XxHz0EWwl2tKWIKkCibH
	 8q4CQmCoV93dU/y80rV994o/fGOunKQMqyNj6usbsbrhSJXOzLwVED11uHYiAG4k+Fwiz
	 xNF9qbdKGJwV+t20AcsUb40JTzvUXVddZQWGfngWtPCYi0iKb2NJbVkJYy/OcCnisCEVn
	 5oKDBzGHtz+fLikZSTi1RT0AvzFK6qvvXGGD4ia/PPoXGKRpeKxB8qlUjmLwvOz7gZW79
	 cHs5VbCs+LGSqee13xHzgglKUcfeoprIDflOaaD83u/7e/TXK7zCQMXQLz6+C4R64+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798739203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EUSuvGmJzJQMP+ozwCCNkuWzkhQnNEG5tVGhvuSTQCc=;
	b=p32tSX/eKOj5C92gw+AjQy9kHkvULL8lXJ2tG7ws7m5Ug965pIa7/sIj44VEi6L+wDTB
	 7rdzzK7VyrISLXAbhbChSWrKjaAl2lpbJWdpFgcw4TPHvIxdBr9m2WnvlQ+CQznfp3xPL
	 D9e0RcX7xvOoVtpXTLlfObiSAMEf20YkaIwPxBV1UBKiemviGx+FmxeBzw8nRXlcGH3g1
	 TmcBh6UbyZ7vkGTXtv2YGOQfTYXvLTfHZ9pvEbVw2Y+43IzIME0ZnTBm48uXfuSgrhPNl
	 BrAFfbKtuCpWdqeP9eQejEEkh1icfbVXisJONRytAN+x4Ovvn71TY5UmxLDoMsxibnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798739203;
	bh=EUSuvGmJzJQMP+ozwCCNkuWzkhQnNEG5tVGhvuSTQCc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nmFa/Sn17AxyUpt4WsAQ3H0javL2UrxNVcuzb6gDylZupDvNGphVHxuX2EeMy/6Vu
	 HgMcw5LbqMkfgXtj5zIzJZIstDracik+Y7K8HylTPvfP43sra9A9i0aaxuPiEl7hkk
	 Hg8Ax3LEWB4XGXRPRrbbSg5kftTny6f6rvGXhw/ugpAlveUUsUtBxkd1hxI7rTQVyn
	 861gcOfwjoKhmwvgEkw5mffnydIAHxI0q7YX3LfUPwKaLnuGnNwvQ8Z++Hk/r6fmxL
	 wnXZehCqOjVjP4AmZPE3EHmcJ8XmCfn4Rx+3HM/qO2s/ipIdeF0zvg+S5FxfC+tafy
	 vzvjCc6CRf2gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A4E340613;
	Thu, 31 Dec 2026 17:46:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 77A43106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 69B766071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YwO2RlLzrIs5 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 17:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6D24D60710
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D24D60710
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:46:39 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 4FD705FFAF;
 Thu, 31 Dec 2026 18:46:34 +0100 (CET)
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>,
	Julien Olivain <ju.o@free.fr>
Date: Thu, 31 Dec 2026 18:45:56 +0100
Message-ID: <20261231174607.2215614-4-ju.o@free.fr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174607.2215614-1-ju.o@free.fr>
References: <20261231174607.2215614-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/6] boot/arm-trusted-firmware: security bump to
 v2.16.0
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For change log, see:
https://git.trustedfirmware.org/plugins/gitiles/TF-A/trusted-firmware-a.git/+/refs/tags/v2.16.0/docs/change-log.md

In TF-A upstream repository, the "contrib/dtc/" directory content
was replaced by a git submodule in commit
818f7228e1190f65e05c7cfe1fa1c7777d3a1d91
first included in version v2.16.0 for the master branch.
For that reason, BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
now need to select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES.

This update from v2.12 to v2.16.0 includes workarounds and
mitigations for hardware CVEs:
- CVE-2024-5660
- CVE-2024-7881
- CVE-2025-0647
- CVE-2025-10263
- CVE-2026-0995

Note 1: the mentioned security issues are present in hardware
components, and not in this TF-A software component. This new
TF-A version contains the software mitigations recommended in
the security bulletin from the vendor. The complete fix would be to
upgrade the CPU hardware to an unaffected version (when available).

Note 2: the impacted CPUs are mostly high-end products targeting
high performance systems (e.g. Cortex-X925, Neoverse V3, ...).
Those systems are less likely to use an OS image generated with
Buildroot. This bump is marked as "security" because it contains
security mitigations, but it is relevant to security only if a
target system includes one of the affected CPUs.

Note 3: TF-A maintainers used to tag v2.x and v2.x.0 pointing to the
same commit, but stopped to do the tag without the ending zero since
v2.15.0. So this commit now uses the full version name.

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
 boot/arm-trusted-firmware/Config.in                         | 5 +++--
 boot/arm-trusted-firmware/v2.12/arm-trusted-firmware.hash   | 3 ---
 boot/arm-trusted-firmware/v2.16.0/arm-trusted-firmware.hash | 3 +++
 3 files changed, 6 insertions(+), 5 deletions(-)
 delete mode 100644 boot/arm-trusted-firmware/v2.12/arm-trusted-firmware.hash
 create mode 100644 boot/arm-trusted-firmware/v2.16.0/arm-trusted-firmware.hash

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index a7a044a109..50bf764443 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -14,7 +14,8 @@ choice
 	  Select the specific ATF version you want to use
 
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
-	bool "v2.12"
+	bool "v2.16.0"
+	select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION
 	bool "latest lts-v2.12.x"
@@ -75,7 +76,7 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
 
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_VERSION
 	string
-	default "v2.12"		if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
+	default "v2.16.0"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
 	default "lts-v2.12.19"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_12_VERSION
 	default "lts-v2.10.41"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_10_VERSION
 	default "lts-v2.8.53"	if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_8_VERSION
diff --git a/boot/arm-trusted-firmware/v2.12/arm-trusted-firmware.hash b/boot/arm-trusted-firmware/v2.12/arm-trusted-firmware.hash
deleted file mode 100644
index 55ea515481..0000000000
--- a/boot/arm-trusted-firmware/v2.12/arm-trusted-firmware.hash
+++ /dev/null
@@ -1,3 +0,0 @@
-# Locally calculated
-sha256  06b35a3596b8417bf66f7bfdd7acd181bcb53fc36dc13216227b5cae154e0219  arm-trusted-firmware-v2.12-git4.tar.gz
-sha256  b2c79635797bafcde84c6edadadde290b9d5e05deb3ea16a847210fd2ca83669  docs/license.rst
diff --git a/boot/arm-trusted-firmware/v2.16.0/arm-trusted-firmware.hash b/boot/arm-trusted-firmware/v2.16.0/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..a5ffc3a67a
--- /dev/null
+++ b/boot/arm-trusted-firmware/v2.16.0/arm-trusted-firmware.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  1266bf7ee72f39384b35b78b39846ab1765fdf9183fb712b55857aab614c8529  arm-trusted-firmware-v2.16.0-submodules-git4.tar.gz
+sha256  09f44a14b1ce520362293c5b4439230041b72564ee5dda6a07cf401811069b26  docs/license.rst
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
