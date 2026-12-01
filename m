Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01249606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 17:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jWue2JK/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxGAEvA1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEBE880EBA;
	Tue,  1 Dec 2026 17:33:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-mbWEehfmlK; Tue,  1 Dec 2026 17:33:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7C7480E55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796146421;
	b=NncbBbP+EAcJOHnB9YiuhNc+ZkLet+N56yd3NzeRF3b88SS6NfLV+YEU0I/+PDaN7/36
	 layNO1tKj9tLEnlFpENuA6IEXTrdZ6vuct41lSHhmZnVb8IgtSzdJyr2Uk0qyZn+xw3th
	 4MvK1R6LY34FvgoZGQQgA6cFPsOwX3G6ugoPXPYFwU/s6lQdVrysbRElFTZr5I+vJnDd/
	 1gIAU7lTCLQbGw5b51uX3aZ/YfcYYmalRnERrbHGoQZmBDUt9q6QWjfSA0hl4jy7tZkVj
	 b+UfWkJWogz57iog1W7CnsZHGY2v6YKLQmRqH/QwYne/1MHQfS18Q4PK6GRSn9lMYzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ScV9vUUKnZiiYPOHPWwwfNu//ioSlLjyk94+diD66K8=;
	b=ERkvamN+IgUgqo8hPphuGnerENwj/PR8XA7zI4wFC5KM5GtbKpGiRLVEn1gi6SH9UAKJ
	 kUo/mxha2gdJm87AMtzTscgrIqBGGm9boZfbmTSh+2UrC5oc8880qH//cTGJF2i+9Y9nG
	 V5NkZVCk+63o31az6ggDEbiVp/ZASwGErPGQQZA8q/Vy1bpCYu37TQUbPj+YW+bBghMVI
	 ZETH60R/EBnmEpFQqir7fvgWIMsB4tLy42XHelYyCf2tcPQU1yggJheNgZLTIAcRpKXDf
	 B1VYB39qyPUy0VDcETSKK617lGCEIJAfprAGDp0Cg1q24uHk5DPchmN6vWgV3qcSqZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=leroys.fr;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxGAEvA1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796146421;
	bh=ScV9vUUKnZiiYPOHPWwwfNu//ioSlLjyk94+diD66K8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jWue2JK/wDxjYEeiB5wK10wpL9L9ojBaIxpiXZWEwDbQeHkNVTVULgXTzhKMiPbRW
	 xrhk7zo04OPASeAuLrGnRBpNd/varCkyZWKcvYk06qUW13hxPNIqCUlAFTK4JCszh6
	 Rxv3MXZu9ZyLtacpAsFxTyJm7rBoCeNz9eYDzAFZ9/grNmpmpD5MO7UvltJZCWxyvZ
	 tWGruf7wU0taGdkycrskcdn28PEdtCeKTK1OGtwBqKtGEcC8tY3rUbd/SzObTDPFhZ
	 lSNNsGg7sOpX5sSNcq+ARaOKZllbmrd+8Hzam4Z5M1CqPaHFtVUeHeJiicVEi/xKaZ
	 Lu8bnlaQaf9fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7C7480E55;
	Tue,  1 Dec 2026 17:33:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5CC2A0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8BE5880AAA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CX3W6gQXOn-K for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 17:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75695808BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VxGAEvA1
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 75695808BB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:38 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso9365032f8f.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 09:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796146416; x=1796751216; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=usjjEUoEvAN021lqAWX82BXhC8IczDvi0/y5qjhT3mU=;
 b=VxGAEvA13nLDP6p+mkP8x7dKPkRup23vmSPrEaBlWvCB91JSDHkFW63np51HX6z6O5
 6bGOB2vU5Hr3dR6/z7eiEosMZkTVfzrdby1KVXd+1tc9DFdHPPeiSxkEaSPWkeniRM4C
 DiGx6CMoeM6s2vWGOGTaK4i90JIcX4Zij9NvSpgfHzyZrKTQpEMmNSZu0caMARgFTRVF
 2NyOyqVv80e0Pzu1gIG2esA5ZttJBHVVyi189upl6GJap2vOr73e4HeyJ2AyrBy3jOIE
 Bqum6MOFvf7bgwNgm1GAWhWXx1pBv48a9nKQuShX/JdkN1LEwVddNmB0gMFwo4hdIp6m
 Ksug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796146416; x=1796751216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=usjjEUoEvAN021lqAWX82BXhC8IczDvi0/y5qjhT3mU=;
 b=BARiHdAuWcD7xgloUM3UcudEZmouCL9pNROUfpt8HAIW8IObn5igtoBNzMGecVMaoX
 QIlzBCrsBeGi1j+xDCjkxRmQL/5IHZpIiYXngswWAX/w6v48g9CaJq3wMJK1YnwBI18X
 6rHnCiryHa6pH27zMtOLj731tW2ynDqAET2C+VZks8FnitWS6AIAz5esZBcoKpt56cm5
 C7JsIlgKaym8SyPoV4KImVlaau4tZXcoInfUVIwDzmy0ku46cujLCy5ls/KGQRUfUEeT
 MSByyKSVAzP6jwcyJTCPFeKEd5aDFbumR9Jj+pL8DaIX1pY1X+fm55sp+pvSXyr3+Xl1
 AKfg==
X-Gm-Message-State: APuU4Z8SzBI92QnlRQBSB9n4Z+VrO3odWJmPu0FjD0kYy/1L/JtNxDke
 lCaqtj2/o9LFfIvT5/XPi8LGfqjmEpL0ShlwmN0g6sR71/H31D/eCswHgDq0IA==
X-Gm-Gg: AZFdTZd8IB+cMkuRFthGZDTq+W2bOdWBOx2BEBuEQD9j80gJcBTDT8R376toM9OaeG2
 RIEFW04oErCV5x4wA2+LHxgLbeeywTbC2YlfP0420vOi/Xb1mhiA3oQM6swRyl/ogg+Hhdr7hih
 mR18lAf5u5rSH5l6erODO1faHGRvZn24SKSlvGF+8aenJCx3HvtEHX69n1o1xilV+2d+lQxRm72
 767cEZNN1aAW69sHWBBjA60kJUeWkL7278BllwxiwXldyxYsT+bRP0/NqXF8RcfGJ3pNe2hZs7q
 y0Gm2x2OWJcgjutMuU/y5SihM6t0jYk47jM6ke33pXobrt8YMNtj9isWEijKOmjjTC12YH5CPK4
 ZBfv2ryPoJFQDsjn5UWlhY4t/NjS5CxrT5W/vnKtmVIO5xhd5cvLWEx52j3OTYT7qxnwmD73L/7
 epDhTy5hmX8yJaaEX1OmG+Wp7gL7TJuyp/2CfHhseTywLf+aAbdn3ICO21jSVtQTgJnXBPW5JYx
 pvdnesUVZgnXpMghyqBzXQHYdJYpDFcnXnZxnzGvVQFlRM3V0tReYTuskMHg0KLQof8A/gM6t2w
 Q9SWMKoyit3TO21NDkDO2nhpTA7eo0AEqEv+khD9ESzkVS4SZcSKJLvgD7r+
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id
 5b1f17b1804b1-4bb88804d58mr861398065e9.9.1796146416106; 
 Tue, 01 Dec 2026 09:33:36 -0800 (PST)
Received: from freepad.home ([2a01:e0a:1248:bd70:2b70:3754:2db9:d851])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm74789801f8f.11.2026.12.01.09.33.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:33:35 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Maxime Leroy <maxime@leroys.fr>
Date: Tue,  1 Dec 2026 18:33:30 +0100
Message-ID: <20261201173330.2841118-2-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201173330.2841118-1-maxime@leroys.fr>
References: <20261201173330.2841118-1-maxime@leroys.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/grout: add optional systemd
 dependency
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When systemd.pc is found, grout installs grout.service and, if the FRR
plugin is built, a drop-in for frr.service (frr.service.d/grout.conf)
in systemdsystemunitdir. Whether these files are installed depends on
whether systemd happens to be built before grout.

Add systemd to the dependencies when it is enabled, so that the unit
files are always installed.

Fixes: c3f7f070e6a8 ("package/grout: bump to 0.14.2 version")
Signed-off-by: Maxime Leroy <maxime@leroys.fr>
---
Tested with test-pkg:
  BR2_PER_PACKAGE_DIRECTORIES=y
  BR2_PACKAGE_DPDK=y
  BR2_PACKAGE_GROUT=y
  BR2_INIT_SYSTEMD=y
  BR2_PACKAGE_SYSTEMD=y

without this patch: https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3137902464
with this patch:    https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3137902892

On both bootlin-x86-64-glibc and arm-aarch64, packages-file-list.txt
shows that the following files are only installed with this patch:
  /etc/default/grout
  /etc/grout.init
  /usr/lib/systemd/system/grout.service

 package/grout/grout.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/grout/grout.mk b/package/grout/grout.mk
index 75e4cb10b9..6079adbb15 100644
--- a/package/grout/grout.mk
+++ b/package/grout/grout.mk
@@ -40,4 +40,8 @@ else
 GROUT_CONF_OPTS += -Dgrtcpdump=disabled
 endif
 
+ifeq ($(BR2_PACKAGE_SYSTEMD),y)
+GROUT_DEPENDENCIES += systemd
+endif
+
 $(eval $(meson-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
