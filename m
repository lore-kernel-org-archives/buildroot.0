Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0C8606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s9oidInO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ghYZdpF2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15CDA60711;
	Sat, 19 Dec 2026 15:33:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T7m4N4jgUQPw; Sat, 19 Dec 2026 15:33:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E0846067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694406;
	b=aA3rKwf6YonqRfs/VJoxpw7ALKfcKwLKIdDtW6If4+bDMXg/1ZWeI6koZCncqfAspO/m
	 e3GNt5nTTuhjDXlNqnvGoUQf2wtB1TUTd274dSq7Jq/BCiUBeqdmFLZOfcHAOxGiD20lu
	 LBM7csiJFzvtQUTFXE9Z3g1JfwW3Vm2/mweMehb/F+slbGsatrClLrAa+NkdTBRrVDoLO
	 SzfKQaX5rtkl1AUlUHy0eR7Zun8bNgLVjlfiVJ8TgRY8Xx4smFWZUOe6ECt3YMq1AQoe8
	 A+kREHxjLrDDlarLnD/QS4KkMSOS/ezedeB6efoEc/mdbCypMRJNr9vEPVeSfT2JlIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ykViqsykChCDZYCbwWVBlucjUL/BQM9tMwuigTTXgZw=;
	b=U3LpuW4KHRChC4HJ08zMRSXOYoQbTRn+UTxmtEZjphK0qNXYzMJB4OAj4j0cyNcyl5WP
	 M9bnHjzrBNLAa1bDUolxkRx0mIIF88uh1SKImR4QmnnypKLvIBM12+H6dGcn8wyx1ERTg
	 gzNuR/392Ek+7QYfx1l+R4PQJhtxfdjlLdv0OHnewvxoMbFBsFRWoSp0uAhr0t+9xGuG3
	 o/7t5Efkr3o6S8ds3KZMeOeTjjzI/OI6KU7SWBBFvjUKHoeyPKdJ758QpUiYk/dMYCVnp
	 /aI8s4zwekKYAPmf1kWc0BPOT59y5vvRVLFe6RnbCFMgWDc/DAlcTEzD+GFFVoI/NZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694406;
	bh=ykViqsykChCDZYCbwWVBlucjUL/BQM9tMwuigTTXgZw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s9oidInOAyB9828gzesjqLPFq9SNS0OC+LU8gUsdSR3VSYMzflSyDTJWRl6JityWh
	 9rthgOditDsVa/61t/M2+zVj5pm+PJc4k8lwZGODQ8ltf3pqD2HICbMQlrN4TPC6Z/
	 r0GaZVxMUIUSWPjx3elyVioh8UyDNqLic02+n/nKvKo2ZqQuONLQhzQUdmUJ2r0ZqE
	 z2n7jp9iUT5GQ5M9zY84w8Rg8oG26p/ofxCdOgy7y2AQT6fRPTzUvrIJ2nz6P8ZUnA
	 pd37DGYsbIeNEHjYxWMTtSzN4aJ7EVWr1a6vwptC0mO7GGrosCLkGPU1KoLgm0mvGV
	 ARMgOmaJX3vtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E0846067A;
	Sat, 19 Dec 2026 15:33:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B55C1A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6B61C400B5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFLwPPcjaZvV for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 580D140063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ghYZdpF2
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 580D140063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQdxOEh3; Sat, 19 Dec 2026 16:32:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694379; bh=kKG8qJbhIpsQoaXyn/ScqSp+huMjgzpe4V41IPc27iE=;
 h=From:To:Subject:Date:MIME-Version;
 b=ghYZdpF2WC89yM23y8GIx5+oGfTBcF+2tDT9wpVecPYw0zd4TYSJ2mJFnxlEL+2kd
 ON4gNKJFGPrNQnatGKwrCxXWcrnbGWY3rbpCb04K48M6n1keCSsSGqYldY3JCH1hvL
 cnQuYAFa1z0EpS/TTLkfZUT4d+yHAbfy3itaErV7uQqSpyczgUX3w8LiV5QHqa2Y5j
 d3vIPH8AGLGs5V2bnAsrz6xwOEjfD1CYg4cMg0NQQHxFBC7w2zgJOrw4lESq54op1T
 otObB+iIas5a4PFZf5InbKdQk2Duu3AofscyO7bCD6sH/qWNbSyHgRJ64eTpQ1TzVX
 r3FKjGWV3o38g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 16:32:43 +0100
Message-ID: <dd2a36314030be5ce5a117d44a1e51c7aae66f3b.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHMa08ZA1yhFNT5Xlizr1mpDKd5MVAaLH2qzaofm//xKE0pac2bwefbCuDWcqIizAN1p0WV8sf08kuKL2cZCcuzhOjCpLWfj1cI6VMdx8QZZrNTD5SJt
 J7Ati+1qpX88yXg+S8t1naZzuhTSgfJjNjqAwt8aFnq8MAov6Vz+YqwShk8YJhO9gKaUGDhcv08OxPPXH4y42PFtlq+iufqoNR0SIfGCt+IrhYaviwG+U1Yu
 UmhKsKma4KA7oNfSwJroKt/3vwu2//OiWGJubMkLELEfuHw96zSpM82B1tHMVhym
Subject: [Buildroot] [PATCH v3 12/15] package/sema-linux: enable the MFD
 core in the kernel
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver needs CONFIG_MFD_CORE, otherwise the build fails:

ERROR: modpost: "mfd_add_devices" [driver/adl-bmc.ko] undefined!
ERROR: modpost: "mfd_remove_devices" [driver/adl-bmc.ko] undefined!

This option has no prompt, so it can only be enabled through another one
that selects it. Use CONFIG_MFD_SI476X_CORE, because it's available on
all architectures and only depends on CONFIG_I2C, which is already
enabled.

Fixes:
https://autobuild.buildroot.org/results/39a/39ab5eb337540a0616a8ff9b254d520c6bb26355/
https://autobuild.buildroot.org/results/31b/31b500c9bae5c38ea73f2030417d4ce3fe02019d/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- no changes

 package/sema-linux/sema-linux.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/sema-linux/sema-linux.mk b/package/sema-linux/sema-linux.mk
index f9082c491c..e63e40a3e2 100644
--- a/package/sema-linux/sema-linux.mk
+++ b/package/sema-linux/sema-linux.mk
@@ -25,6 +25,8 @@ define SEMA_LINUX_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) DESTDIR=$(TARGET_DIR) -C $(@D) app_install
 endef
 
+# CONFIG_MFD_CORE is needed but has no prompt, so enable an option that
+# selects it and only depends on CONFIG_I2C.
 define SEMA_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_BACKLIGHT_CLASS_DEVICE)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_GPIO_SYSFS)
@@ -32,6 +34,7 @@ define SEMA_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_HWMON)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_I2C)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_I2C_BOARDINFO)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_MFD_SI476X_CORE)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NVMEM)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_WATCHDOG)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_WATCHDOG_CORE)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
