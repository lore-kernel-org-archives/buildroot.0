Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6FA606A323
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jg9vOzzi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIzBjC8h
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1EB941056;
	Thu, 17 Dec 2026 13:21:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8R3pkUPcbsm9; Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD2B14106A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513685;
	b=UIp7XOFcNZQkdhAMnQdyAIn/DIdcb/B03YCdTwxN9F4R8G5cD2qgkd5Vlh/3DgjOnosi
	 bmOXCdJP3qQo3HEbzZCBFfejKvzXzNm6DnMmCp0Kyyp/J+TkChgPcAvcrfNpdei8w9wW6
	 Z7Yrhgg7xvlhH0HGuk/wbtiYW+P7lSpXw8mkMuYQjnaCUNZHyU+xEp7Cw0JpSNkbXeqVl
	 kz6TfP6mQZ4MA6eCS1gRat+dE36km/29tZoWGbGZNg5OslCma0oOUZEpZsy3dWMKBFpSz
	 qHLfUehEMSkQYmu23KkZnf3bDurwo7idIQgy9XgNVNNLz9PLd4ISDjxaIEaxXY7whTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+486374WmmD8FpDgYcvDRVuSIagAy4c02W/bi47jbwg=;
	b=dYBv27Z43govoy9zfvb7n3szaN9PkC5pAtrtNJnP1qrSnPl5TtuVo0L67AkIP2vpDSL4
	 vqMX+5L+zYAo6k/xCSuuN9rLTqvO/Ahm6VXIw+MH4+ylqCIJqOqzw9lSh3+/Y5aAcMTvi
	 SaLCudORnqK8DUHcppTG2286pqiit3mSf8MKWjEDDucHvEEYKbgIxxgoFlutec6a+ubQz
	 62f7Q94AfRLaY/Gj6riGfZyHqZJjqriMb+J/wTfntW5Y446TRKO3dJkGuP8niVcY2jyrE
	 c+jICJcnK2gYI3HAkwH20Z56PE69vOr+tJnq3bNrQO2/9dO2GtzYC7jqk/Czz9K11Dg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797513685;
	bh=+486374WmmD8FpDgYcvDRVuSIagAy4c02W/bi47jbwg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jg9vOzzi1b+S7aO7IESXJYf7rXB5JZUZ4HvAxJc/0tMimHymrMF8e3wbjTFYSavWT
	 rVhz4kAt3YfhI+9F7BQeKVXsfGvCQXEsqNtEUBhKXuIPKN5t+Qjb29I/Fy831ihqCR
	 GMbTEaXk3+qP8DlB7+pyGMeZr1Jj60N745ZBB5eH18TtYTkB720Z8p6Jypvgmuy9nK
	 KVCX/J5Mo2UABGPUcPSa/CLxIBH9Npqj5wKhQE4oMEfn0NA5vnL/WUhgdZF/6j5Mhm
	 T13irBRfgDPSvBd0iTAwvsZhZO28puU2dF0GDOnspGFqo8iWLTuMN8aaCoLvZB4XQW
	 QnRU4VVfps0KA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD2B14106A;
	Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BBB975E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5BFF460F3E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VwG8jx93-vqh for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 13:21:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6FB0760AE3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RIzBjC8h
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6FB0760AE3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:22 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so761725f8f.0
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 05:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797513681; x=1798118481; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LoqnsIeV3OIJYQKs8YMukzN9OL8h4lwAqVG9aD8oAOk=;
 b=RIzBjC8hriihyUDfDU3j6Karm00Cxnx/ZZgyAh8uRiiLxKpw+/LZm890HctmSV9sY7
 yl5aRyW3eM82rursnvZh0U6QnjmSykh/FhUcs6j9m9SayHiJlnmkDHZnsJ3j3bkgM4pR
 PPJ+VInvNnp/n3sIydfNWbrXMTWrsnZGKkPSNkgoNtt+JcxLsxrkV9owlisqChSXuKOZ
 JN0f8cOCyBEVEb6NesxOVVWooHnq8ptEPF5SWA7qKcHhPe+9ykiDMwFKaSk4c1Pj3OKP
 nsoYB1ZP+2qHTnW+mnC7sT8VMHwj20qpfmDsDA6bARlyWc7rvwaI3rWTSNK3kvfi83og
 Rp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513681; x=1798118481;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LoqnsIeV3OIJYQKs8YMukzN9OL8h4lwAqVG9aD8oAOk=;
 b=v+eL8a4WtCr2CsmRl5CrfraTavZRNsWbjQt7oemZLCpt+SQU+zYozs2UlclKNbPCez
 kTdD0lT3C79DydoovYaGtiYSpUO+49UgggGbycXA4Ssd7SY55B9OMIqBIsI+k22BkpEY
 p4AVz33dm7sgkVfuRL63C4K9BwkmMP1WHFuLojfO24QlCF5FEQVrlxvzmU59J5hy5fcG
 ZmsxXZ6Fdq1/+vn5Q5fw6XJG4Sg5OBryANthR/Na1ccPlt9LFxk+PtLxPuFGqusZZaJR
 lYQrVWdcB+jLhJIvpE5u+xU3Wuo4YVB1aZ/i0uREiZoBwTzQ6eHk1w95b2kAL114mlzq
 w8gg==
X-Gm-Message-State: AB4q+uEO/FDqt+/V4Xoiq6DYXApxvGXg3Fs5ehrD7fYy2mJvedmxaIV+
 HEavAjuU4jlsqUivJBRQq/LzyVWMdtPEzxzvm53vYiu5RcCle7tbHuj072IHXsWm
X-Gm-Gg: AZFdTZe1f50nsbELvCpDxBFLlI7W6mfQsXHbpllLINv29tmVdg87qT9QG9o3Z4fSIJm
 xk2FMTOtJWlfY8Edz8LmuRjzs6elQPDBKW2B6it5d+lhXPwFqDOPSkqEA/+TtiL57X+otmXd3zH
 43dKufJ6fXHKRec+5e60sEpLqfuSKWHvIpKA58EbqEyuFRtk3PvlFCFwSYl/jlYGgAmhFoWLBxi
 l9bqN9ty9r1wF+vjaH7sdhERpZAhpburR1r0sLM2i7CMUlPKHUQ8KJxET0qjAD3hO8tX8GuZvna
 vrPRi18ST4/bOjuWoQo05/BGbGzT/mt0oMcEMrfuVg2am5lasppRjGXSAJoexblA6JB+KBh+Vee
 47QJwXM0lG3C5m6p7mb3ro0x0M8hKB5afh1/m/hsKrewy6WWK06jTlXP3i8LTpgMuIGE+0mv5jT
 ezfd1lQwNZOK7M1WfYpI4kkmEHfnvPcWoFkW70pw0Q8agbM9ryiDkDijoDPrkcovoBLr6KbC83J
 iTfxqj1O0LFgMkclZgrX8dJrIwEQlORlvpqOq+VjQxxZhiP5RQTRcHpT7LktrX+cmcWzcFKw9zF
 LAUtGFbxFMmmKXph1EKo59RaM4JD92ZT+SQosTwBdvOB0irtLDSdumT7jKmwfsylHxB33/qF
X-Received: by 2002:a05:6000:41c4:b0:4eb:c056:e4ce with SMTP id
 ffacd0b85a97d-4ebc056e504mr6034499f8f.15.1797513680834; 
 Thu, 17 Dec 2026 05:21:20 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283edsm11846446f8f.42.2026.12.17.05.21.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:21:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Thu, 17 Dec 2026 14:21:17 +0100
Message-ID: <20261217132118.3887587-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217132118.3887587-1-angelo.compagnucci@gmail.com>
References: <20261217132118.3887587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/3] docs/manual: document the /etc overlayfs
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Explain how the /etc overlayfs works, the options to configure it, the
requirements on the persistent device, and that only /etc is handled.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

 docs/manual/configure.adoc | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/docs/manual/configure.adoc b/docs/manual/configure.adoc
index e0358aa0f9..6aacc8fefb 100644
--- a/docs/manual/configure.adoc
+++ b/docs/manual/configure.adoc
@@ -429,3 +429,35 @@ can be chosen from +System configuration+, +Init system+:
 The solution recommended by Buildroot developers is to use the
 *BusyBox init* as it is sufficient for most embedded
 systems. *systemd* can be used for more complex situations.
+
+==== Writable /etc on a read-only root filesystem
+
+When the root filesystem stays read-only (+BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW+
+disabled), +/etc+ can still be made writable with an overlayfs whose
+upper layer is on a persistent device, by enabling
++BR2_ROOTFS_OVERLAYFS_ETC+. This works with the BusyBox, systemV and
+systemd init systems.
+
+The init system reads +/etc+ as soon as it starts, so the overlay
+can't be mounted from +/etc/fstab+ or from a systemd unit. Instead,
+Buildroot moves the init program to +/usr/libexec/overlayfs-etc/init+
+and installs a small script as +/sbin/init+, which:
+
+ * mounts the persistent device (+BR2_ROOTFS_OVERLAYFS_ETC_DEVICE+,
+   +BR2_ROOTFS_OVERLAYFS_ETC_FSTYPE+, +BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_OPTIONS+)
+   on +BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_POINT+ (+/data+ by default);
+ * mounts an overlayfs on +/etc+, with the original +/etc+ as the lower
+   layer and +<mount point>/overlay-etc/upper+ as the upper layer;
+ * optionally (+BR2_ROOTFS_OVERLAYFS_ETC_EXPOSE_LOWER+), bind-mounts the
+   original +/etc+ read-only on +<mount point>/overlay-etc/lower+;
+ * starts the original init program.
+
+The persistent device must already exist and be formatted, which is
+left to the integration, and it must not be listed in +/etc/fstab+.
+If it cannot be mounted, the system still boots, with a read-only
++/etc+.
+
+Only +/etc+ is handled. With systemd, +/var+ is managed by the
++/var management+ option. With BusyBox or systemV init, +/var+ only
+provides volatile directories (symbolic links to +/tmp+ and +/run+),
+and +/var/lib+ stays read-only.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
