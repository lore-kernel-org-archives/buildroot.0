Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98EE606A329
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OBUUvH5y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UeMnE99B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7E906FA2B;
	Wed,  9 Dec 2026 18:48:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OYEtWgTkk_f5; Wed,  9 Dec 2026 18:48:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7329761610
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842059;
	b=rKMMz03JBwNv3r2uTyiuLDhnRirTL2fcFBQQ+WtDZXf1F2gxme8NxD96F1lCbstelEQZ
	 I4l9yVFspeNWyHlKWljcCPIUL0FeRLWA6eEzr3eL9Tv7mI/164Ljamulje+QUWenRkMIi
	 hEIJGUSCknTwi6yv4wqmhASI2rkMngvNg1ljotZen46E9JkjY8ZgD4vUUgj/Zz2VBVUw8
	 MYwKnUREvDYcPu9NOWI6fQzd7K1UwmLgu3fNhJjXWKf9pqPBIKW7AbfPhDjRHvvizyxme
	 tHxTBFhgPqvp14DV/pH89NSWdmtQSi/AvFuuK9BK6hnHlBJ4WqK46DRMTWX1WSXYafw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OmM34uSdFE5TK4iHRNmnDeKvih5ccqA6k02QS8EJrdg=;
	b=UTs036Xqb0lji67CmxxfvbzZi+SQS9PuJbvQYro3ZHm0fr3NWpsTTswml1lGE6/WNwna
	 f+MILeiePg/K8OHCUeWoeIrYNiRG2BUL7r/IXZes2ar5wDkZ7RUZRaNYYmyebE7xRqaM4
	 /Qjf1T0GYTFIaoLK3pzsHwV02mPSv9H6qWXkgtwAw9kzb7EQNpScGu7beaL8Z8PL8WaiH
	 UZqOMA1Bn+jiModFL333DkW2jk+VK+JETnaLUWPJcPRBJ2pQBAHxuqx5QXyAG5iTFGJvP
	 smPxnPB9+cc5MRDxZ49AqK/pS6HDW7AnFA/CVdooWozDCNlMY9rYts7LGU+cOxc084g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842059;
	bh=OmM34uSdFE5TK4iHRNmnDeKvih5ccqA6k02QS8EJrdg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OBUUvH5yUmwCubK55tXyd2+WKHNtKzvZEIWd1tcDOFBimxoxebU6bPO3jJwwv/M6z
	 JDPm28Ls7Ms4WSWVMQji1GpcNfPJNpa1JKu2BzPWwLiTvn0G/rYs3a9A3afs2IaSgS
	 zD+X95Ovk6ShLvdrMjsezadY7V2AmnnyC1DOHJiUm6T3nN3Q0udvcb2aMml7xRcalX
	 JO8U3mC/6V8/EeUh3+KP8isgWlnKEc3smzuMuNNWFgcgyXdhf1Snl/SJUp8VvTPgUO
	 dCRKdwRmaOZkU65nOzGVmyXdeVcRNaIzGYnnyXyQsAKgXJMm0dDS5TQb6nFxO29A8O
	 2gNPrb1QBwGZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7329761610;
	Wed,  9 Dec 2026 18:47:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A99F81BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9AE9B40167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CQzIdmVi59su for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B13634064A
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UeMnE99B
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B13634064A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:26 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhHxZK5G2DgZbMhJx8Xgy; Wed, 09 Dec 2026 19:47:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842045; bh=rMTFrgTMFc5AYHZJFGXe/fwOeB08xgk0Yaax9ThvkWE=;
 h=From:To:Subject:Date:MIME-Version;
 b=UeMnE99B6EF2B1QkgYpmrcMnoPeHiHHipWa30AXKilBGEFqtGpnJoy6C4qFsmG5ld
 D2J83KIi7+rteO+zpJwGkq3Q5O5219OGK8xfzDMESlsmgF5YUb04qRckMjEJuBriQV
 K321YEYzgMj2O93lfNd7BjVG4hFL5xbsl8SazdwUzO6YDCo5KAYXQ26QvXI9yxDtBP
 jTCHTZkteozTxFZVusNJPPzuS7UDZhNfWcXE4UZHxbV9Bd3X/ObRiUUDQLM6bbJjaV
 U6UmgGx691b5WXxd8h5hgPgC7NGjNhCbsTwbuiUte+He9CtRKOeReioKLMI7C071Y9
 qrXMQJNrPLpLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:47:20 +0100
Message-ID: <20261209184723.15908-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
References: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEji4slXMXl9R8T5T/bRVOgACitD2x/mqyYpW8CvZMd8zo30dnQe2S4B4C057ay0WJDhMEc2TP8GeQtNe/Ps1Y0Uq/5VhV57HQYkLM0rfNzoM3SPsTXG
 LzcZxC5RYKU1VEy/hOe8U2B4FNaNfiTkgIZUduwEKetda++WVAGwx6BPCHfdEbMj276v8ZVmlmBQl/NlkCamTJqREJkAguREMG8BrTlQFtFsun1s/o9bhrEz
 cZV9shNV7lGOGZr208t53Uka8ZYaxKFOhQun/1Kte6goUf/zCbpiDsSHuR6CqsTV
Subject: [Buildroot] [PATCH 5/5] package/dahdi-linux: bump to version 3.4.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Drop patch 0002, included in this release.
- Renumber the remaining patches, which were all merged upstream
  after 3.4.0.
- Refresh the MAX_ATTEMPTS patch to its original upstream version,
  including the opvxa1200 driver added in 3.4.0.
- Refresh the EXTRA_CFLAGS patch to its original upstream version,
  which also covers the opvxa1200 and wcte12xp drivers added in 3.4.0.
  Without it, opvxa1200 is built without -DDAHDI_SPAN_OPS and fails.

The dahdi-linux-3.4.0.sha256 file published upstream does not match
the tarball: it was generated before the tarball was re-uploaded on
2024-07-01. The tarball content is identical to the v3.4.0 git tag
(it only adds a .version file), so use a locally calculated hash.

The firmware versions and the license files are unchanged.

Release notes:
https://github.com/asterisk/dahdi-linux/releases/tag/v3.4.0

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ilation-issue-for-6-8-y-6-9-y-kernel.patch | 230 ------------------
 ...onst-struct-device_device-if-needed.patch} |   0
 ...pers-for-del_timer-and-del_timer_sy.patch} |   0
 ...e-ccflags-y-instead-of-EXTRA_CFLAGS.patch} |  52 +++-
 ...per-for-renamed-from_timer-function.patch} |   0
 ...X-definition-to-avoid-macro-naming-.patch} |  48 +++-
 ...y-create-object-file-by-copying-bin.patch} |   6 +-
 ...xxp-Eliminate-old-style-declaration.patch} |   6 +-
 ...d-braces-around-empty-if-statements.patch} |   2 +-
 package/dahdi-linux/dahdi-linux.hash          |   5 +-
 package/dahdi-linux/dahdi-linux.mk            |   2 +-
 11 files changed, 94 insertions(+), 257 deletions(-)
 delete mode 100644 package/dahdi-linux/0002-Fix-compilation-issue-for-6-8-y-6-9-y-kernel.patch
 rename package/dahdi-linux/{0003-xpp-sysfs-Use-const-struct-device_device-if-needed.patch => 0002-xpp-sysfs-Use-const-struct-device_device-if-needed.patch} (100%)
 rename package/dahdi-linux/{0004-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch => 0003-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch} (100%)
 rename package/dahdi-linux/{0005-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch => 0004-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch} (79%)
 rename package/dahdi-linux/{0006-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch => 0005-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch} (100%)
 rename package/dahdi-linux/{0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch => 0006-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch} (65%)
 rename package/dahdi-linux/{0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch => 0007-vpmadt032-Manually-create-object-file-by-copying-bin.patch} (92%)
 rename package/dahdi-linux/{0009-wct4xxp-Eliminate-old-style-declaration.patch => 0008-wct4xxp-Eliminate-old-style-declaration.patch} (86%)
 rename package/dahdi-linux/{0010-xpp-Add-braces-around-empty-if-statements.patch => 0009-xpp-Add-braces-around-empty-if-statements.patch} (95%)

diff --git a/package/dahdi-linux/0002-Fix-compilation-issue-for-6-8-y-6-9-y-kernel.patch b/package/dahdi-linux/0002-Fix-compilation-issue-for-6-8-y-6-9-y-kernel.patch
deleted file mode 100644
index 776d74218e..0000000000
--- a/package/dahdi-linux/0002-Fix-compilation-issue-for-6-8-y-6-9-y-kernel.patch
+++ /dev/null
@@ -1,230 +0,0 @@
-From 497f11466688d9e76a7b68ffdd2c3859279f5fce Mon Sep 17 00:00:00 2001
-From: Pushkar Singh <psingh@sangoma.com>
-Date: Thu, 4 Apr 2024 01:15:01 +0530
-Subject: [PATCH] Fix compilation issue for 6.8.y/6.9.y kernel
-
-Upstream: https://github.com/asterisk/dahdi-linux/commit/497f11466688d9e76a7b68ffdd2c3859279f5fce
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
----
- drivers/dahdi/dahdi-base.c          | 40 ++++++++++++++---------------
- drivers/dahdi/dahdi_dynamic.c       |  4 +--
- drivers/dahdi/dahdi_dynamic_eth.c   |  4 +--
- drivers/dahdi/dahdi_dynamic_ethmf.c |  2 +-
- drivers/dahdi/dahdi_transcode.c     |  2 +-
- drivers/dahdi/xpp/card_global.c     |  2 +-
- 6 files changed, 27 insertions(+), 27 deletions(-)
-
-diff --git a/drivers/dahdi/dahdi-base.c b/drivers/dahdi/dahdi-base.c
-index b96f72b1..87177a69 100644
---- a/drivers/dahdi/dahdi-base.c
-+++ b/drivers/dahdi/dahdi-base.c
-@@ -4359,7 +4359,7 @@ static int dahdi_ioctl_getparams(struct file *file, unsigned long data)
- 	param.pulsebreaktime = chan->pulsebreaktime;
- 	param.pulseaftertime = chan->pulseaftertime;
- 	param.spanno = (chan->span) ? chan->span->spanno : 0;
--	strlcpy(param.name, chan->name, sizeof(param.name));
-+	strscpy(param.name, chan->name, sizeof(param.name));
- 	param.chanpos = chan->chanpos;
- 	param.sigcap = chan->sigcap;
- 	/* Return current law */
-@@ -4447,8 +4447,8 @@ static int dahdi_ioctl_spanstat(struct file *file, unsigned long data)
- 
- 	spaninfo.spanno = s->spanno; /* put the span # in here */
- 	spaninfo.totalspans = span_count();
--	strlcpy(spaninfo.desc, s->desc, sizeof(spaninfo.desc));
--	strlcpy(spaninfo.name, s->name, sizeof(spaninfo.name));
-+	strscpy(spaninfo.desc, s->desc, sizeof(spaninfo.desc));
-+	strscpy(spaninfo.name, s->name, sizeof(spaninfo.name));
- 	spaninfo.alarms = s->alarms;		/* get alarm status */
- 	spaninfo.rxlevel = s->rxlevel;	/* get rx level */
- 	spaninfo.txlevel = s->txlevel;	/* get tx level */
-@@ -4475,18 +4475,18 @@ static int dahdi_ioctl_spanstat(struct file *file, unsigned long data)
- 	spaninfo.lineconfig = s->lineconfig;
- 	spaninfo.irq = 0;
- 	spaninfo.linecompat = s->linecompat;
--	strlcpy(spaninfo.lboname, dahdi_lboname(s->lbo),
-+	strscpy(spaninfo.lboname, dahdi_lboname(s->lbo),
- 			  sizeof(spaninfo.lboname));
- 	if (s->parent->manufacturer) {
--		strlcpy(spaninfo.manufacturer, s->parent->manufacturer,
-+		strscpy(spaninfo.manufacturer, s->parent->manufacturer,
- 			sizeof(spaninfo.manufacturer));
- 	}
- 	if (s->parent->devicetype) {
--		strlcpy(spaninfo.devicetype, s->parent->devicetype,
-+		strscpy(spaninfo.devicetype, s->parent->devicetype,
- 			sizeof(spaninfo.devicetype));
- 	}
- 	if (s->parent->location) {
--		strlcpy(spaninfo.location, s->parent->location,
-+		strscpy(spaninfo.location, s->parent->location,
- 			sizeof(spaninfo.location));
- 	}
- 	if (s->spantype) {
-@@ -4505,11 +4505,11 @@ static int dahdi_ioctl_spanstat(struct file *file, unsigned long data)
- 		const char *st = dahdi_spantype2str(s->spantype);
- 		switch (s->spantype) {
- 		case SPANTYPE_DIGITAL_BRI_NT:
--			strlcpy(spaninfo.spantype, "NT",
-+			strscpy(spaninfo.spantype, "NT",
- 					sizeof(spaninfo.spantype));
- 			break;
- 		case SPANTYPE_DIGITAL_BRI_TE:
--			strlcpy(spaninfo.spantype, "TE",
-+			strscpy(spaninfo.spantype, "TE",
- 					sizeof(spaninfo.spantype));
- 			break;
- 		default:
-@@ -4519,7 +4519,7 @@ static int dahdi_ioctl_spanstat(struct file *file, unsigned long data)
- 			 * so no backward compatibility for this
- 			 * broken interface.
- 			 */
--			strlcpy(spaninfo.spantype, st,
-+			strscpy(spaninfo.spantype, st,
- 					sizeof(spaninfo.spantype));
- 			break;
- 		}
-@@ -4568,10 +4568,10 @@ static int dahdi_ioctl_spanstat_v1(struct file *file, unsigned long data)
- 	spaninfo_v1.spanno = s->spanno; /* put the span # in here */
- 	spaninfo_v1.totalspans = 0;
- 	spaninfo_v1.totalspans = span_count();
--	strlcpy(spaninfo_v1.desc,
-+	strscpy(spaninfo_v1.desc,
- 			  s->desc,
- 			  sizeof(spaninfo_v1.desc));
--	strlcpy(spaninfo_v1.name,
-+	strscpy(spaninfo_v1.name,
- 			  s->name,
- 			  sizeof(spaninfo_v1.name));
- 	spaninfo_v1.alarms = s->alarms;
-@@ -4593,25 +4593,25 @@ static int dahdi_ioctl_spanstat_v1(struct file *file, unsigned long data)
- 	spaninfo_v1.lineconfig = s->lineconfig;
- 	spaninfo_v1.irq = 0;
- 	spaninfo_v1.linecompat = s->linecompat;
--	strlcpy(spaninfo_v1.lboname,
-+	strscpy(spaninfo_v1.lboname,
- 			  dahdi_lboname(s->lbo),
- 			  sizeof(spaninfo_v1.lboname));
- 
- 	if (s->parent->manufacturer) {
--		strlcpy(spaninfo_v1.manufacturer, s->parent->manufacturer,
-+		strscpy(spaninfo_v1.manufacturer, s->parent->manufacturer,
- 			sizeof(spaninfo_v1.manufacturer));
- 	}
- 
- 	if (s->parent->devicetype) {
--		strlcpy(spaninfo_v1.devicetype, s->parent->devicetype,
-+		strscpy(spaninfo_v1.devicetype, s->parent->devicetype,
- 			sizeof(spaninfo_v1.devicetype));
- 	}
- 
--	strlcpy(spaninfo_v1.location, s->parent->location,
-+	strscpy(spaninfo_v1.location, s->parent->location,
- 		sizeof(spaninfo_v1.location));
- 
- 	if (s->spantype) {
--		strlcpy(spaninfo_v1.spantype,
-+		strscpy(spaninfo_v1.spantype,
- 				  dahdi_spantype2str(s->spantype),
- 				  sizeof(spaninfo_v1.spantype));
- 	}
-@@ -5285,7 +5285,7 @@ static int dahdi_ioctl_attach_echocan(unsigned long data)
- 			 * always use it instead of any configured software
- 			 * echocan. This matches the behavior in dahdi 2.4.1.2
- 			 * and earlier releases. */
--			strlcpy(ae.echocan, hwec_def_name, sizeof(ae.echocan));
-+			strscpy(ae.echocan, hwec_def_name, sizeof(ae.echocan));
- 
- 		} else if (strcasecmp(ae.echocan, hwec_def_name) != 0) {
- 			chan_dbg(GENERAL, chan,
-@@ -5384,7 +5384,7 @@ static int dahdi_ioctl_get_version(unsigned long data)
- 	bool have_hwec = dahdi_any_hwec_available();
- 
- 	memset(&vi, 0, sizeof(vi));
--	strlcpy(vi.version, dahdi_version, sizeof(vi.version));
-+	strscpy(vi.version, dahdi_version, sizeof(vi.version));
- 	spin_lock(&ecfactory_list_lock);
- 	list_for_each_entry(cur, &ecfactory_list, list) {
- 		const char * const ec_name = cur->ec->get_name(NULL);
-@@ -5640,7 +5640,7 @@ static int ioctl_dahdi_dial(struct dahdi_chan *chan, unsigned long data)
- 			rv = -EBUSY;
- 			break;
- 		}
--		strlcpy(chan->txdialbuf + strlen(chan->txdialbuf), tdo->dialstr,
-+		strscpy(chan->txdialbuf + strlen(chan->txdialbuf), tdo->dialstr,
- 			DAHDI_MAX_DTMF_BUF - strlen(chan->txdialbuf));
- 		if (!chan->dialing) {
- 			chan->dialing = 1;
-diff --git a/drivers/dahdi/dahdi_dynamic.c b/drivers/dahdi/dahdi_dynamic.c
-index b1df408d..be58aff8 100644
---- a/drivers/dahdi/dahdi_dynamic.c
-+++ b/drivers/dahdi/dahdi_dynamic.c
-@@ -622,8 +622,8 @@ static int _create_dynamic(struct dahdi_dynamic_span *dds)
- 	}
- 	
- 	/* Setup parameters properly assuming we're going to be okay. */
--	strlcpy(d->dname, dds->driver, sizeof(d->dname));
--	strlcpy(d->addr, dds->addr, sizeof(d->addr));
-+	strscpy(d->dname, dds->driver, sizeof(d->dname));
-+	strscpy(d->addr, dds->addr, sizeof(d->addr));
- 	d->timing = dds->timing;
- 	snprintf(d->span.name, sizeof(d->span.name), "DYN/%s/%s",
- 		 dds->driver, dds->addr);
-diff --git a/drivers/dahdi/dahdi_dynamic_eth.c b/drivers/dahdi/dahdi_dynamic_eth.c
-index 0209489b..c7a293dd 100644
---- a/drivers/dahdi/dahdi_dynamic_eth.c
-+++ b/drivers/dahdi/dahdi_dynamic_eth.c
-@@ -292,12 +292,12 @@ static int ztdeth_create(struct dahdi_dynamic *dyn, const char *addr)
- 		memset(z, 0, sizeof(struct ztdeth));
- 
- 		/* Address should be <dev>/<macaddr>[/subaddr] */
--		strlcpy(tmp, addr, sizeof(tmp));
-+		strscpy(tmp, addr, sizeof(tmp));
- 		tmp2 = strchr(tmp, '/');
- 		if (tmp2) {
- 			*tmp2 = '\0';
- 			tmp2++;
--			strlcpy(z->ethdev, tmp, sizeof(z->ethdev));
-+			strscpy(z->ethdev, tmp, sizeof(z->ethdev));
- 		} else {
- 			printk(KERN_NOTICE "Invalid TDMoE address (no device) '%s'\n", addr);
- 			kfree(z);
-diff --git a/drivers/dahdi/dahdi_dynamic_ethmf.c b/drivers/dahdi/dahdi_dynamic_ethmf.c
-index 73290d8d..f7c067fb 100644
---- a/drivers/dahdi/dahdi_dynamic_ethmf.c
-+++ b/drivers/dahdi/dahdi_dynamic_ethmf.c
-@@ -573,7 +573,7 @@ static int ztdethmf_create(struct dahdi_dynamic *dyn, const char *addr)
- 	z->rcvbuf = kmalloc(bufsize, GFP_KERNEL);
- 
- 	/* Address should be <dev>/<macaddr>/subaddr */
--	strlcpy(src, addr, sizeof(src));
-+	strscpy(src, addr, sizeof(src));
- 	/* replace all / with space; otherwise kernel sscanf does not work */
- 	src_ptr = src;
- 	while (*src_ptr) {
-diff --git a/drivers/dahdi/dahdi_transcode.c b/drivers/dahdi/dahdi_transcode.c
-index 6021aac2..7645e2f1 100644
---- a/drivers/dahdi/dahdi_transcode.c
-+++ b/drivers/dahdi/dahdi_transcode.c
-@@ -329,7 +329,7 @@ static long dahdi_tc_getinfo(unsigned long data)
- 		return -ENOSYS;
- 	}
- 
--	strlcpy(info.name, tc->name, sizeof(info.name));
-+	strscpy(info.name, tc->name, sizeof(info.name));
- 	info.numchannels = tc->numchannels;
- 	info.srcfmts = tc->srcfmts;
- 	info.dstfmts = tc->dstfmts;
-diff --git a/drivers/dahdi/xpp/card_global.c b/drivers/dahdi/xpp/card_global.c
-index 9e679bbc..064edbb3 100644
---- a/drivers/dahdi/xpp/card_global.c
-+++ b/drivers/dahdi/xpp/card_global.c
-@@ -342,7 +342,7 @@ int parse_chip_command(xpd_t *xpd, char *cmdline)
- 		XBUS_DBG(GENERAL, xbus, "Dropped packet. Disconnected.\n");
- 		return -EBUSY;
- 	}
--	strlcpy(buf, cmdline, MAX_PROC_WRITE);	/* Save a copy */
-+	strscpy(buf, cmdline, MAX_PROC_WRITE);	/* Save a copy */
- 	if (buf[0] == '#' || buf[0] == ';')
- 		XPD_DBG(REGS, xpd, "Note: '%s'\n", buf);
- 	if ((p = strchr(buf, '#')) != NULL)	/* Truncate comments */
diff --git a/package/dahdi-linux/0003-xpp-sysfs-Use-const-struct-device_device-if-needed.patch b/package/dahdi-linux/0002-xpp-sysfs-Use-const-struct-device_device-if-needed.patch
similarity index 100%
rename from package/dahdi-linux/0003-xpp-sysfs-Use-const-struct-device_device-if-needed.patch
rename to package/dahdi-linux/0002-xpp-sysfs-Use-const-struct-device_device-if-needed.patch
diff --git a/package/dahdi-linux/0004-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch b/package/dahdi-linux/0003-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch
similarity index 100%
rename from package/dahdi-linux/0004-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch
rename to package/dahdi-linux/0003-kernel.h-Add-wrappers-for-del_timer-and-del_timer_sy.patch
diff --git a/package/dahdi-linux/0005-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch b/package/dahdi-linux/0004-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch
similarity index 79%
rename from package/dahdi-linux/0005-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch
rename to package/dahdi-linux/0004-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch
index 857f317173..8f9118ddb3 100644
--- a/package/dahdi-linux/0005-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch
+++ b/package/dahdi-linux/0004-Kbuild-Use-ccflags-y-instead-of-EXTRA_CFLAGS.patch
@@ -1,4 +1,4 @@
-From fc3748466d96fa465fe665403b73d6f4f75c124b Mon Sep 17 00:00:00 2001
+From d6dba032cd59cc5f5460c3e7ca16a48f4db8eeef Mon Sep 17 00:00:00 2001
 From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
 Date: Fri, 21 Feb 2025 21:42:19 -0500
 Subject: [PATCH] Kbuild: Use ccflags-y instead of EXTRA_CFLAGS.
@@ -20,23 +20,28 @@ Resolves: #76
 
 Upstream: https://github.com/asterisk/dahdi-linux/commit/9d5b120cb5573d39bcd9e3d8a7b212e25ab5c2c4
 Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+[Giulio: refresh to the original upstream commit, which also covers
+ the opvxa1200 and wcte12xp drivers]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
 ---
  drivers/dahdi/Kbuild            | 4 ++--
  drivers/dahdi/oct612x/Kbuild    | 5 +----
  drivers/dahdi/oct612x/Makefile  | 5 +----
+ drivers/dahdi/opvxa1200/Kbuild  | 6 +++---
  drivers/dahdi/voicebus/Kbuild   | 4 ++--
  drivers/dahdi/wcb4xxp/Kbuild    | 2 +-
  drivers/dahdi/wct4xxp/Kbuild    | 6 +++---
  drivers/dahdi/wctc4xxp/Kbuild   | 4 ++--
  drivers/dahdi/wctdm24xxp/Kbuild | 2 +-
+ drivers/dahdi/wcte12xp/Kbuild   | 2 +-
  drivers/dahdi/xpp/Kbuild        | 4 ++--
- 9 files changed, 15 insertions(+), 21 deletions(-)
+ 11 files changed, 19 insertions(+), 25 deletions(-)
 
 diff --git a/drivers/dahdi/Kbuild b/drivers/dahdi/Kbuild
-index cd0365b..9c9355a 100644
+index d9d26da..07161b7 100644
 --- a/drivers/dahdi/Kbuild
 +++ b/drivers/dahdi/Kbuild
-@@ -75,13 +75,13 @@ CFLAGS_MODULE += -I$(DAHDI_INCLUDE) -I$(src) -Wno-format-truncation
+@@ -83,13 +83,13 @@ CFLAGS_MODULE += -I$(DAHDI_INCLUDE) -I$(src) -Wno-format-truncation
  BAD_KERNELS_VERS := 22 34 34.0.1 34.0.2
  BAD_KERNELS := $(foreach ver,$(BAD_KERNELS_VERS),2.6.9-$(ver).EL 2.6.9-$(ver).ELsmp)
  ifneq (,$(filter $(KVERS),$(BAD_KERNELS)))
@@ -81,6 +86,31 @@ index 5d29143..d01997b 100644
 -EXTRA_CFLAGS = -I$(src)/.. -Wno-undef -I$(src)/include -I$(src)/octdeviceapi -I$(src)/octdeviceapi/oct6100api
 +ccflags-y := -I$(src)/.. -Wno-undef -I$(src)/include -I$(src)/octdeviceapi -I$(src)/octdeviceapi/oct6100api
  lib-y := $(octapi_files)
+diff --git a/drivers/dahdi/opvxa1200/Kbuild b/drivers/dahdi/opvxa1200/Kbuild
+index 8f90819..7afe5ca 100644
+--- a/drivers/dahdi/opvxa1200/Kbuild
++++ b/drivers/dahdi/opvxa1200/Kbuild
+@@ -1,6 +1,6 @@
+ obj-$(DAHDI_BUILD_ALL)$(CONFIG_DAHDI_OPVXA1200) += opvxa1200.o
+ 
+-EXTRA_CFLAGS += -I$(src)/.. -Wno-undef
++ccflags-y += -I$(src)/.. -Wno-undef
+ 
+ opvxa1200-objs := base.o
+ 
+@@ -10,10 +10,10 @@ ifneq ($(DAHDI_KERNEL_H_PATH),)
+         DAHDI_SPAN_MODULE:=$(shell if grep -C 5 "struct dahdi_span {" $(DAHDI_KERNEL_H_PATH) | grep -q "struct module \*owner"; then echo "yes"; else echo "no"; fi)
+         DAHDI_SPAN_OPS:=$(shell if grep -q "struct dahdi_span_ops {" $(DAHDI_KERNEL_H_PATH); then echo "yes"; else echo "no"; fi)
+         ifeq ($(DAHDI_SPAN_MODULE),yes)
+-                EXTRA_CFLAGS+=-DDAHDI_SPAN_MODULE
++                ccflags-y+=-DDAHDI_SPAN_MODULE
+         else
+                 ifeq ($(DAHDI_SPAN_OPS),yes)
+-                        EXTRA_CFLAGS+=-DDAHDI_SPAN_OPS
++                        ccflags-y+=-DDAHDI_SPAN_OPS
+                 endif
+         endif
+ endif
 diff --git a/drivers/dahdi/voicebus/Kbuild b/drivers/dahdi/voicebus/Kbuild
 index 3bf9640..45026d9 100644
 --- a/drivers/dahdi/voicebus/Kbuild
@@ -162,6 +192,17 @@ index 22cc71a..c9d96b7 100644
 +ccflags-y += -I$(src)/.. -Wno-undef
  
  wctdm24xxp-objs := base.o xhfc.o
+diff --git a/drivers/dahdi/wcte12xp/Kbuild b/drivers/dahdi/wcte12xp/Kbuild
+index 77efd7d..ace7c4d 100644
+--- a/drivers/dahdi/wcte12xp/Kbuild
++++ b/drivers/dahdi/wcte12xp/Kbuild
+@@ -1,5 +1,5 @@
+ obj-$(DAHDI_BUILD_ALL)$(CONFIG_DAHDI_WCTE12XP) += wcte12xp.o
+ 
+-EXTRA_CFLAGS += -I$(src)/.. -Wno-undef
++ccflags-y += -I$(src)/.. -Wno-undef
+ 
+ wcte12xp-objs := base.o
 diff --git a/drivers/dahdi/xpp/Kbuild b/drivers/dahdi/xpp/Kbuild
 index e46a9d7..02d3149 100644
 --- a/drivers/dahdi/xpp/Kbuild
@@ -181,6 +222,3 @@ index e46a9d7..02d3149 100644
  obj-m		+= parport_debug.o
  endif
  
--- 
-2.55.0
-
diff --git a/package/dahdi-linux/0006-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch b/package/dahdi-linux/0005-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch
similarity index 100%
rename from package/dahdi-linux/0006-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch
rename to package/dahdi-linux/0005-kernel.h-Add-wrapper-for-renamed-from_timer-function.patch
diff --git a/package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch b/package/dahdi-linux/0006-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
similarity index 65%
rename from package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
rename to package/dahdi-linux/0006-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
index 87143a8850..da435eade3 100644
--- a/package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
+++ b/package/dahdi-linux/0006-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
@@ -1,4 +1,4 @@
-From 9118246da8a8c28259a501b3d2ac2bf6a96c5569 Mon Sep 17 00:00:00 2001
+From 6f4becb84bf9a1701fb0ee7221c91ee809788f6f Mon Sep 17 00:00:00 2001
 From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
 Date: Sun, 22 Sep 2024 16:34:05 -0400
 Subject: [PATCH] drivers: Rename MAX definition to avoid macro naming
@@ -11,19 +11,47 @@ MAX_ATTEMPTS to a more descriptive and non-conflicting name.
 Resolves: #61
 
 Upstream: https://github.com/asterisk/dahdi-linux/commit/b821026c73588e927ae882f904642c2103781395
-[Giulio: drop the opvxa1200 hunk, this driver is not in 3.3.0]
 Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
 ---
+ drivers/dahdi/opvxa1200/base.c  | 6 +++---
  drivers/dahdi/wcaxx-base.c      | 6 +++---
  drivers/dahdi/wctdm.c           | 6 +++---
  drivers/dahdi/wctdm24xxp/base.c | 6 +++---
- 3 files changed, 9 insertions(+), 9 deletions(-)
+ 4 files changed, 12 insertions(+), 12 deletions(-)
 
+diff --git a/drivers/dahdi/opvxa1200/base.c b/drivers/dahdi/opvxa1200/base.c
+index 5791ba2..ae1c9a4 100644
+--- a/drivers/dahdi/opvxa1200/base.c
++++ b/drivers/dahdi/opvxa1200/base.c
+@@ -868,12 +868,12 @@ static int __wait_access(struct wctdm *wc, int card)
+     long origjiffies;
+     int count = 0;
+ 
+-    #define MAX 6000 /* attempts */
++    #define MAX_ATTEMPTS 6000 /* attempts */
+ 
+ 
+     origjiffies = jiffies;
+     /* Wait for indirect access */
+-    while (count++ < MAX)
++    while (count++ < MAX_ATTEMPTS)
+ 	 {
+ 		data = __wctdm_getreg(wc, card, I_STATUS);
+ 
+@@ -882,7 +882,7 @@ static int __wait_access(struct wctdm *wc, int card)
+ 
+ 	 }
+ 
+-    if(count > (MAX-1)) printk(KERN_NOTICE " ##### Loop error (%02x) #####\n", data);
++    if(count > (MAX_ATTEMPTS-1)) printk(KERN_NOTICE " ##### Loop error (%02x) #####\n", data);
+ 
+ 	return 0;
+ }
 diff --git a/drivers/dahdi/wcaxx-base.c b/drivers/dahdi/wcaxx-base.c
-index eacfdda..0a562e4 100644
+index 5d76809..e7d5014 100644
 --- a/drivers/dahdi/wcaxx-base.c
 +++ b/drivers/dahdi/wcaxx-base.c
-@@ -1061,16 +1061,16 @@ static int wait_access(struct wcaxx *wc, struct wcaxx_module *const mod)
+@@ -1066,16 +1066,16 @@ static int wait_access(struct wcaxx *wc, struct wcaxx_module *const mod)
  	unsigned char data = 0;
  	int count = 0;
  
@@ -44,10 +72,10 @@ index eacfdda..0a562e4 100644
  			   " ##### Loop error (%02x) #####\n", data);
  	}
 diff --git a/drivers/dahdi/wctdm.c b/drivers/dahdi/wctdm.c
-index 26e3e7a..6b8d000 100644
+index 6bc0e78..e635a8d 100644
 --- a/drivers/dahdi/wctdm.c
 +++ b/drivers/dahdi/wctdm.c
-@@ -623,11 +623,11 @@ static int __wait_access(struct wctdm *wc, int card)
+@@ -628,11 +628,11 @@ static int __wait_access(struct wctdm *wc, int card)
      unsigned char data = 0;
      int count = 0;
  
@@ -61,7 +89,7 @@ index 26e3e7a..6b8d000 100644
  	 {
  		data = __wctdm_getreg(wc, card, I_STATUS);
  
-@@ -636,7 +636,7 @@ static int __wait_access(struct wctdm *wc, int card)
+@@ -641,7 +641,7 @@ static int __wait_access(struct wctdm *wc, int card)
  
  	 }
  
@@ -71,10 +99,10 @@ index 26e3e7a..6b8d000 100644
  	return 0;
  }
 diff --git a/drivers/dahdi/wctdm24xxp/base.c b/drivers/dahdi/wctdm24xxp/base.c
-index 1c3e2e0..4b89cb6 100644
+index 5e845e2..3b76b33 100644
 --- a/drivers/dahdi/wctdm24xxp/base.c
 +++ b/drivers/dahdi/wctdm24xxp/base.c
-@@ -1511,16 +1511,16 @@ static int wait_access(struct wctdm *wc, struct wctdm_module *const mod)
+@@ -1516,16 +1516,16 @@ static int wait_access(struct wctdm *wc, struct wctdm_module *const mod)
  	unsigned char data = 0;
  	int count = 0;
  
diff --git a/package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch b/package/dahdi-linux/0007-vpmadt032-Manually-create-object-file-by-copying-bin.patch
similarity index 92%
rename from package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch
rename to package/dahdi-linux/0007-vpmadt032-Manually-create-object-file-by-copying-bin.patch
index 59fd7dcab6..69618637e0 100644
--- a/package/dahdi-linux/0008-vpmadt032-Manually-create-object-file-by-copying-bin.patch
+++ b/package/dahdi-linux/0007-vpmadt032-Manually-create-object-file-by-copying-bin.patch
@@ -1,4 +1,4 @@
-From 963833fb0d6c1a58d1957564fc3d7662f1cde674 Mon Sep 17 00:00:00 2001
+From 511cfa189bca70ce517c17e112132007e592ba18 Mon Sep 17 00:00:00 2001
 From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
 Date: Sat, 22 Feb 2025 19:53:33 -0500
 Subject: [PATCH] vpmadt032: Manually create object file by copying binary
@@ -19,10 +19,10 @@ Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
  1 file changed, 6 insertions(+)
 
 diff --git a/drivers/dahdi/Kbuild b/drivers/dahdi/Kbuild
-index 9c9355a..7b13d2d 100644
+index 07161b7..ee2af5d 100644
 --- a/drivers/dahdi/Kbuild
 +++ b/drivers/dahdi/Kbuild
-@@ -126,6 +126,12 @@ endif
+@@ -134,6 +134,12 @@ endif
  
  dahdi_vpmadt032_loader-objs := vpmadt032_loader/dahdi_vpmadt032_loader.o 
  
diff --git a/package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch b/package/dahdi-linux/0008-wct4xxp-Eliminate-old-style-declaration.patch
similarity index 86%
rename from package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch
rename to package/dahdi-linux/0008-wct4xxp-Eliminate-old-style-declaration.patch
index 7c8e3b75c7..5a81030070 100644
--- a/package/dahdi-linux/0009-wct4xxp-Eliminate-old-style-declaration.patch
+++ b/package/dahdi-linux/0008-wct4xxp-Eliminate-old-style-declaration.patch
@@ -1,4 +1,4 @@
-From a694c6f30c2d4db9d2dd2a238999db209dd44dd0 Mon Sep 17 00:00:00 2001
+From 555f6ae00da064e90150db407fb9761f40552591 Mon Sep 17 00:00:00 2001
 From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
 Date: Sun, 22 Sep 2024 14:14:14 -0400
 Subject: [PATCH] wct4xxp: Eliminate old-style declaration.
@@ -15,10 +15,10 @@ Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/drivers/dahdi/wct4xxp/base.c b/drivers/dahdi/wct4xxp/base.c
-index 2a2d4de..9230574 100644
+index 851108f..4b95729 100644
 --- a/drivers/dahdi/wct4xxp/base.c
 +++ b/drivers/dahdi/wct4xxp/base.c
-@@ -1167,7 +1167,7 @@ static int t4_ioctl(struct dahdi_chan *chan, unsigned int cmd, unsigned long dat
+@@ -1172,7 +1172,7 @@ static int t4_ioctl(struct dahdi_chan *chan, unsigned int cmd, unsigned long dat
  	return 0;
  }
  
diff --git a/package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch b/package/dahdi-linux/0009-xpp-Add-braces-around-empty-if-statements.patch
similarity index 95%
rename from package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch
rename to package/dahdi-linux/0009-xpp-Add-braces-around-empty-if-statements.patch
index 900189781f..b20e39610b 100644
--- a/package/dahdi-linux/0010-xpp-Add-braces-around-empty-if-statements.patch
+++ b/package/dahdi-linux/0009-xpp-Add-braces-around-empty-if-statements.patch
@@ -1,4 +1,4 @@
-From 44120fa11e44daf779a04c04fa860465b205a748 Mon Sep 17 00:00:00 2001
+From 21c7205674a500e7a1cdad5a296ba0eecde6a892 Mon Sep 17 00:00:00 2001
 From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
 Date: Mon, 23 Sep 2024 19:14:44 -0400
 Subject: [PATCH] xpp: Add braces around empty if statements.
diff --git a/package/dahdi-linux/dahdi-linux.hash b/package/dahdi-linux/dahdi-linux.hash
index e250850630..e17e0a21c6 100644
--- a/package/dahdi-linux/dahdi-linux.hash
+++ b/package/dahdi-linux/dahdi-linux.hash
@@ -1,5 +1,6 @@
-# From http://downloads.asterisk.org/pub/telephony/dahdi-linux/releases/dahdi-linux-3.3.0.sha256
-sha256  f9528a82b5e88c1d92d737efd65bd571bef2cd1b1b44d43b857a76e38e01a7c0  dahdi-linux-3.3.0.tar.gz
+# Locally calculated: the upstream dahdi-linux-3.4.0.sha256 file predates
+# the re-upload of the tarball, whose content matches the v3.4.0 git tag
+sha256  fccd6f147b58cbc8f9afb2235bd2eb2140b99d06eec572cf9860ef8d4bf370d1  dahdi-linux-3.4.0.tar.gz
 
 # Firmware files have no upstream hash, so sha56 locally computed
 sha256  3ff26cf80555fd7470b43a87c51d03c1db2a75abcd4561d79f69b6c48298e4a1  dahdi-fwload-vpmadt032-1.25.0.tar.gz
diff --git a/package/dahdi-linux/dahdi-linux.mk b/package/dahdi-linux/dahdi-linux.mk
index 9ededd437f..fddb839ab0 100644
--- a/package/dahdi-linux/dahdi-linux.mk
+++ b/package/dahdi-linux/dahdi-linux.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DAHDI_LINUX_VERSION = 3.3.0
+DAHDI_LINUX_VERSION = 3.4.0
 DAHDI_LINUX_SITE = \
 	http://downloads.asterisk.org/pub/telephony/dahdi-linux/releases
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
