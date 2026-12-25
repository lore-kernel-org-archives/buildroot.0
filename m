Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA734606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XK8zK+Vm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9g6LuFo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD72C406F5;
	Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5EZAo2rcXPFq; Fri, 25 Dec 2026 00:57:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B8C1040708
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798160223;
	b=qMoOAKt7icurFH/Vdt05TJbFuk6tGQ2aEorYPPyTnyb2j7/lSIeqN+BeO7ExJMIOLjdF
	 tyYuyDBFDAn4PncJ0aHrqEM5tk6ScB53xd3BkcInLQIGDJFKx9K9XvaTAbhgci9x80I0K
	 9cz6+uvxfWtFBSAnrIARy9k+ZL2xVhRe1WWKXxZOG95ja0fKoTNf4gAK/9O+ydLBvO/xJ
	 K8DJHmiiLN/5PpYs+ajeNwPpDkgeB5W2HtzUmSc8iCvXXNL4rK1cp+ukYB3TaObLqpRjj
	 NDUJtQGHg39gC6q8yRvvIYSS+so7r6/radsIAyhXDSGKPYOiDYOfwQXCHuhErPttBWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798160223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zmA92OHf29r2QG7OcCJjqC8+QGwHt+SAykrulTyVo5s=;
	b=aFAZYWd63maGGDtxuluGiniIYVoSWAuv4JiubkkRF3pIv+Og/NozXO4PD4tV3bBtLujA
	 K6pvbX2dTaOCC1uZCYO9MmR/og13Lj5AVhOrx8WuzeeQKw0tgNdvFL3+m+ta18LVPPOJW
	 aNiPI10jhmD4yB0QiQYSIkjLAFh3Xz0jF9IkqOFkSknuUOfLKRGZdHWQoIR/xrh4pqy/L
	 RVTzQwm4oFdcDRbEIwXEWCuCirdjZYhebElLzAFDTPd2Ah3j8NptrrH1YGqJIalcA2IKg
	 g0TiPs2hqtFhCEbfxW9qQwpk7D/fD1eDrhHgvTwigVGTldXgy/YTG5DB2aPyFkeLfNg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9g6LuFo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798160223;
	bh=zmA92OHf29r2QG7OcCJjqC8+QGwHt+SAykrulTyVo5s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XK8zK+Vm75Ih5QUuzkFRdVIrs35MgXlJY6GctL936wR43woEej69BWT/PdIt3r0Ds
	 il3tVfVThgqFUf5fc//9QYeSq7XNXUwV6ZM/BcDrFEzJFXF1sUGUF2/RZlcOaL/hKI
	 OTxGHim5f0RhKAqIEMLLt/epU8AiBdQLkJ0RNkM2eac6MNQqVYTMLBQWNfw5OyHZL1
	 OCOTAGGNBVoH+Yw0CmMqvW1restyoBfkoDGG+uob20B+naji8P/7h2kRp/x17jHsRK
	 4OlGCmTJKMJMzghHOjdZyj6tAqyFb4zfNlB5WJrw2wDhbf4iRYEO79/de5E8AWxwNl
	 GH4DErY3WBNhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B8C1040708;
	Fri, 25 Dec 2026 00:57:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4B8A2A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C627940708
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7D9lY6k0qOjn for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A561B406F5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m9g6LuFo
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A561B406F5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:01 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso31377495e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798160219; x=1798765019; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vfsg3HxruMFWOy9df5Jh9veBIcGmXxhtEC+EW8LcM5M=;
 b=m9g6LuFo8Eclcb5I5BRgMdenMHO4/nx3r0XsFGWzrvGtqPrjTaHvcXIHEEbfsuj7Rp
 1FsDbI6tTovFoxEHgiTbTnDihDb/ADByGrhDwO1ZEFZVZsA2NkuhlPF4tKWh/9ymJ44i
 /aYilX77rD/eBP4kuIorXUMtt9YJOtXnMvtbo9InEeHb7AJf0uEOKQNwWUUbxVKGCWPn
 yWSe8O8cegoJW+i1dT++JOkAX+jNDl1yT6BDAg8+HFP9KF5bq+AfwOCrr50I7zS5+q9H
 qA/gDfzNec+VRFbQSPssbh052GpYzqrkrFyybwyGKmpC5WuhuLtriZ5wKhDQ5VZf277D
 jJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798160219; x=1798765019;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vfsg3HxruMFWOy9df5Jh9veBIcGmXxhtEC+EW8LcM5M=;
 b=YmyiddF1o36oE+jICnKrjJW/JABCL/Oy50RxjiMdor0YkxtLERRXcM5rZrI43aS6aU
 SuQLo7P4KXOfNL3g+bmSfwyvLCZnSnptWoHhd6aKCRrrd7kQIAMWhS4Va8t/hHo1O1Oh
 kNJdY6pWBT08SMD755iN8s645kzQD5Dsy9I7/Vc+wj2jxNoIJJFPjG4wAMmE9TOPhPgI
 esK92SeAcFKAUcKhm+0SjxNRwkJw86qetQVM6U7RQKw4+9ProI21GSSC6EzvspDaT1Me
 ONav5W4YEPma7nxhC6zG+NLbDlO+F6pNuoanmJhFAIoinf+SVkwqXdhyMVCdg1WR1Fzk
 K2WQ==
X-Gm-Message-State: AB4q+uGaFOdmXWqYVHeR/Cr8tZZBOSAtwdf4vqgUPdIDebg1+5dQVOLI
 eYtKZas8MhE7hEIOlYccAZf8m33LP0meqJoVbXs35krgTB2jtayf4qyAyfJMCo/7GOE=
X-Gm-Gg: AZFdTZfrYh3IgKmqDE2BTGF545qYE4NkKBOFkiNzx1kpodeosYoYRIRD1EsDuHOChe9
 C5k30ZaU5TqqXxySQc2YtLuiCPBVTTo96nBhfEDyuDAMqETtB0/4YKdDmTE/JC0XqOiSWf5cAIB
 QRtGXeHDwDstz14xVDFRvAdvMS/nReRhIisfWyszFZkoXJx1+EZz/ycULw+9RKRBYT1KW8w/txv
 XMwJ/fL+M16Fqty8EfCLXfLSzdEsCEAP2Gen38RYuwYGYkxubHOzEsH85kueJdicL80J+oS4a9l
 t+k38RID+2pJtSBywQG9F8Ka2SpNGNe8VdUreRutdJ1qrNBUz9yTXnpX/yC2vcuOeYM/IVA8jqi
 BUHDXCRt7AzeaV97sf2BFxjVRgfs0kCLQf0bi4Do2UIpqUnYtKPNaHJRojbq9Eysz0gjAMlkUH6
 8jlMTInCPIpv9USH/M+2YzZGbxnAonItV73yawkza+wJBl3jZ8jWEGawIxnjzxwPmM52FDXr9oF
 4xwaIq8xBb2i5WB/QU8VT7vAzaSB9RBpydb3+y04WJvxXtMU0D0zJAekdpdod3fxqAheq3/rEFU
 G44FmldssS2DKID01KvON2hh81wH7w7eUiJbb04MIW3oom18X8sphoMX4bfq//B1I8H9fPDASsY
 Lwe/+UN0wjCakXzFxPQW9cOFSkhQPY+sOLwauNX/ea6AW89sCqsnCzmd+hMOdBdPs7YqvYuJnLr
 GIlpFtyron2KQBZQ5USMtZU5HwZCw/y+WinuhwFoq/FSKf8dECjrMKPT73mQQP/OCWetXyCavVB
 MI=
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bdcf8cf2e5mr179841865e9.23.1798160219540; 
 Thu, 24 Dec 2026 16:56:59 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm388209435e9.11.2026.12.24.16.56.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:56:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 01:56:57 +0100
Message-ID: <20261225005657.58476-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/ustream-ssl: security bump version to
 git 52fb242b17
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issue:

https://github.com/openwrt/openwrt/security/advisories/GHSA-w2jm-pvcf-5gwp

If a client rejected a server because of a wrong name in its certificate,
the data queued before the handshake was still sent to that server.

In Buildroot only uhttpd uses ustream-ssl. It is a server, so this does
not affect it.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with utils/test-pkg on two toolchains. uhttpd works over HTTPS
with both OpenSSL and mbedTLS. A small client that rejects a wrong name
in the certificate still sent its request with the old version, with the
new one it sends nothing.

The other commit in this bump fixes the build with OpenSSL 4.1.

 package/ustream-ssl/ustream-ssl.hash | 2 +-
 package/ustream-ssl/ustream-ssl.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/ustream-ssl/ustream-ssl.hash b/package/ustream-ssl/ustream-ssl.hash
index 9d4f9b032f..7bc933a5ab 100644
--- a/package/ustream-ssl/ustream-ssl.hash
+++ b/package/ustream-ssl/ustream-ssl.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  73d43c8d3ae8ac385487a5509205777750e59c4c42686abbf9a844d86a1ad78d  ustream-ssl-b73250808101955484ac77f542909503a31043cc-git4.tar.gz
+sha256  6ab6ab01cbb304a96779f0b250309698094f6e9ca191fb86fa2685f1a07ff47b  ustream-ssl-52fb242b17e0aa797833bf59a63f496c1ad266bb-git4.tar.gz
 sha256  b25d18fd57ca2218b8d486546f737f5ec8df8b4c60475904fc79ac443b48791b  ustream-ssl.h
diff --git a/package/ustream-ssl/ustream-ssl.mk b/package/ustream-ssl/ustream-ssl.mk
index 6c2408bfc5..4bacc24b8f 100644
--- a/package/ustream-ssl/ustream-ssl.mk
+++ b/package/ustream-ssl/ustream-ssl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-USTREAM_SSL_VERSION = b73250808101955484ac77f542909503a31043cc
+USTREAM_SSL_VERSION = 52fb242b17e0aa797833bf59a63f496c1ad266bb
 USTREAM_SSL_SITE = https://git.openwrt.org/project/ustream-ssl.git
 USTREAM_SSL_SITE_METHOD = git
 USTREAM_SSL_LICENSE = ISC
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
