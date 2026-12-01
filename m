Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B839606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qh9j/EkU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcdmWqaV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7184D60826;
	Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WT2Cyb11cqtZ; Tue,  1 Dec 2026 02:01:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D2AE6081D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090508;
	b=N9AbzFfz4o5h+q+zbGXuBWjoS5/6JT/B0rH9aR4VN3nCWELca8prsISYJlQwcUbc/wC9
	 qCa1FVgQcPOzt0Fvc99COJ+fv5ovrRydUwa6qSvqrCLyswg3hYgJmKv6P5yYnnBT/R7y2
	 eBrMU4VEm1Va1ToWFrosZd5TG28NpGu89/55Raqpc0fStl6GjwHw+Snoy0UAnj3jBrD2a
	 Q2a8hoMzb2WoO6BqA6ydIQ74AGGt6WExhKASu9KStz3lIY3xx/f5Y/scNNBGueyA/zrrI
	 d8QpUoEqg5Peujy0wQH+7Y2S/zpX50w2GmwoeSAOoJUe5s8twxmuaLr6NmiME+6KVFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090508;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sUK0g5lRxdnvw+VGjmbDEt25MNvGytmru667ChOFWWQ=;
	b=LLIQW9sxvQAc470RQivy4LB9sHEzcRxZvn8v0769MqI5em984o8ChWF2l35laYmYXR6B
	 7OaxC0jwMFEx7YhBKZq16UBMQ95gSVbKf66aYHyZida7FORNn+mlvtSub/Viy9yReHcbd
	 ZS9bJiwyzV+gCQV7mW/3yIGmfROlqhZzwp+EqidRXyADtFiPpM1tz0azJbMad2aTQIQw5
	 GdRP14VPtpUWTDzLVx2aMMQdc6dYPKJHbdrvsvLqa+pYzJzi5sZXRH2hgR2Af90iYfGNM
	 f12sFifR3+HaRm0MxogWPZlybknpSlYi66nXYjGx+R1qiZCtPLgQew05yx/heswK2jA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcdmWqaV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090508;
	bh=sUK0g5lRxdnvw+VGjmbDEt25MNvGytmru667ChOFWWQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Qh9j/EkUvWlJDSxK3DJuun4rTWJG+4Aufe6waGLb1504hIxOM7sp36t9FNq2AiYrG
	 y6zFtlsLRktz9EEue9S/LS4flzsU8nt1O19T2lj86rMyvm489G7A66rgey7lCxi18/
	 dcGJrZVBkdkJywGw2/GdeMTZ7jHyba47hp73sk25EACG1NFqkZ5L6NH2sRvmqMFfkw
	 wwT6pMZuS+xzOnCNhKssFVAoGJKcgUJVkFfy/efqQq4xKLaAkEj2FPz1emqgGC1bqV
	 FHVJpESWr7SXiVaoHHQAZg/ZY8k8OMqRoQ3SK5FyZ9GaQmhXkY0Q81HWZpYUvtEnY2
	 1bjDfviDoQ+2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D2AE6081D;
	Tue,  1 Dec 2026 02:01:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA07C325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ABBDD6082E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4BpPQa5Bfhee for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5122F60853
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UcdmWqaV
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5122F60853
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:43 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-486f013db83so3570734fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090503; x=1796695303; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zMezZ/RM1eHrC50iwLxiOVzXoS+e3z3g7O7CRUZ1QWM=;
 b=UcdmWqaV9lfgZ5xMjuoS5mkhSReWnSsJQkipfHu/qk4WANY4mbf27OoxPoQa1toqQT
 24Wdh9hkMQkNPXPWFpZMIOEn/OEg9l4u337Vroazf3+292LEejvhgP//z2Pc7Y/ZbEkR
 el+I7p1yhgT1S/JKUlJVWicjIE0M+a3kssuaePLnRFDAdcFZuG5nvBviS13AlHH3UekH
 4Aqxu0geA5crKyXB1GDIn4YEZV2dw4vihyFOKYxaNISA0PUahk692jz25nyKoRcbIsdw
 a9oKCQO0eNrlRqNytIwp3P1T1eizfizhQalYnKh8+sawgDXUpftmxI3UlQ7bthzqOtdn
 ooxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090503; x=1796695303;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zMezZ/RM1eHrC50iwLxiOVzXoS+e3z3g7O7CRUZ1QWM=;
 b=R/P25Rx9asJs/Z9P1H004hCeOPcjd2nektI1Ykb8m94JYckjUCE3fEH9BY1qeJ9DM7
 BjATDiA4Xdb+TuhxNNOpTRG0HqMN6FNzU+Shs+1vwdpXs10LXkQT0LHR4tuo/V89Gonr
 1++BeATLZRCDkv5yH/91UoveGa3HcGvYHYxOL8r7JQORWE0+Rd6rpVfcHrM4ihZA1Qw2
 cfkLazi9XLRnz5Qgt0Xs5LLHFAU171KAFV7o7EXuN9H5Tw68sy7Dgg/MIaSisv9aiAwJ
 782dAt+NQfhg3I7mmeK9fCKPsJgTNBN+tOkRcicKHMU6StW3DHVmDhODztyQhq7OADW0
 eEpA==
X-Gm-Message-State: APuU4Z+7Q6+ezE5PtGl0gZW38GfsB52mnXgxP9Z2TpqZX6qqRuUw53cd
 z6EqzROFOM7e9ee0giDfzAvO06p0bR6dlwAgnS+aEYL5W107g5qoHqXS8AhsDary
X-Gm-Gg: AZFdTZdV5+cefzYDM8NmD4paTaGaNtSzMAw5nEGgmd2s1ydYkl44lBRk0M22Bc78WPO
 5ocDJMmahQ5TDEhiHugjkA8if7Qco37OLXH/jEySkuN1WlP56KyW5sXEaW9XKFsIbkAbHiGK6Ob
 xXlp2YSHsFyisNSBPDrY8WyIVBfO+mqEzYyrmNrf2M3aMb6ukmw8SDXHdq4vATWMAyirYhjADlJ
 Yvaa05dZBm1/iuyaKvDtWnYVkD9oc3NsmgcZZldilWq2ZkJhM5yyyTRhMGrFHiUtU9ByGqWzJDF
 R6I1slCD7V8sHIsQ7nmIMd36dMhZAkJL4UzLaf6LPPBApwzaer9x53yL4hSqmdrGgkB43AOA73b
 zfJdQeJhy1e5N7W/hZP/ZbGWlpRP5130SXqg6nZj1C+jHvOClu8Vt13GADT9l0aSk2D6OICT9vY
 vegdZwGQp+uCS6rxE8HWN0Vo+kRiolevbWSEBWeumAJwxo6RyGJ4jgqIm0kbsgW6m7qp9BiKxDD
 jY3Bvpp4fQ8CGx+cL7caZ0SIPVkRq4KwJO7sUsMnVGA24B26a3V1YUU6Wds8u1qhm2gjq905ti/
 iQTJJ1NjVfqCF58Q+TeKz6Gd6Z9AwzZCw6OeyZ4zHoiYUeGPBjRMmd1Ws+uyEjdRSESzMLOGqbs
 d7bnR/ow0LD30YYpwizePYQ8omSOvE9cWNQvD4w3MwKJxba62qIVHyzcm8qSfGtI7h/9GFPYhgC
 kD4OX/iqSfZADuQHg8YWwARsEg1UpLBnYTf4PT9kMCVaZ3UGatA7oF4m7j0EG20hnsBBGRlj19e
 azR
X-Received: by 2002:a05:6870:e30c:b0:49e:402e:68c5 with SMTP id
 586e51a60fabf-4bc85902e9amr32021342fac.59.1796090502807; 
 Mon, 30 Nov 2026 18:01:42 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:41 -0700
Message-ID: <20261201020116.1873731-16-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-dunamai: bump to version 1.26.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-dunamai/python-dunamai.hash | 4 ++--
 package/python-dunamai/python-dunamai.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-dunamai/python-dunamai.hash b/package/python-dunamai/python-dunamai.hash
index 97e3f89e69..7ca65fdbdb 100644
--- a/package/python-dunamai/python-dunamai.hash
+++ b/package/python-dunamai/python-dunamai.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/dunamai/json
-md5  0ea05213f91571a94f1e081d95615be9  dunamai-1.26.3.tar.gz
-sha256  fe2f732186710ee5048044fdbef6c76c6afbb9ee7de4f6d00cf34256e9ec2e7f  dunamai-1.26.3.tar.gz
+md5  e8e3dbf0ad95dd461175d0ce3a530140  dunamai-1.26.5.tar.gz
+sha256  b1435d8d2b0aceef240cde8e8f6ba910e85b1aa0e22fa9e21454d2d22fb0a89c  dunamai-1.26.5.tar.gz
 # Locally computed sha256 checksums
 sha256  cd75c5564078e3aadf662a9df3d23430f4705dfeedebbd0ebbeef53998ad94a8  LICENSE
diff --git a/package/python-dunamai/python-dunamai.mk b/package/python-dunamai/python-dunamai.mk
index 291c1a9861..7edaef4c40 100644
--- a/package/python-dunamai/python-dunamai.mk
+++ b/package/python-dunamai/python-dunamai.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DUNAMAI_VERSION = 1.26.3
+PYTHON_DUNAMAI_VERSION = 1.26.5
 PYTHON_DUNAMAI_SOURCE = dunamai-$(PYTHON_DUNAMAI_VERSION).tar.gz
-PYTHON_DUNAMAI_SITE = https://files.pythonhosted.org/packages/c5/62/edf5352d8ce1371129ccfe971e6de3a1ce4dc7f9bdc80390fb79856b78d4
+PYTHON_DUNAMAI_SITE = https://files.pythonhosted.org/packages/18/82/51a4e2ed9a7fef19888e5e0ba9a493c8f1878ab89b10b05cc9564b4f5df8
 PYTHON_DUNAMAI_SETUP_TYPE = poetry
 PYTHON_DUNAMAI_LICENSE = MIT
 PYTHON_DUNAMAI_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
