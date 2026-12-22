Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BE9606A334
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 13:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GdvgXG2Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myPKw9eI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45444608D7;
	Tue, 22 Dec 2026 13:47:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaMGKnL-pmHB; Tue, 22 Dec 2026 13:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D4AA60A37
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947228;
	b=LhOXQynExOOYKp+g0jaC9w0sxv9vdihIw07BL0smhxJNiWVJCcNDT20qxVJ1M9wXXT0T
	 EVSu5OdhnqlJKS+l5gcwto2TAary7jrofity9SGex+fDwh2JkQ4XySHvrdpGaPDrmYe/A
	 hcpPOQcLCbuT9d4mUuRrGmlSrlxMoLWvvjm81BA9XLybpT47uWX45DZlk3jqZYeg7qSqY
	 bLPxUksOsecYRIHnv7yrUG9WcjGgXC82JpzY7+TjyzvsJ9XlB3p8QTdURpYpce19Jfw9H
	 OUGIfM0FjgOWJDQWGLecJ7mPsyV4uuU56lCOlG6sZ9V+Z7RjuPJCX8ZDt88xzyX2huQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zMAITcZDGCsLr+YjpYAdsuKJ/7MJymknIA4SGwxkUNI=;
	b=MsxJUyI/tDkCRQgDxG++DK4jYxBYk3FxGamnG5gW+CuXxBO5lhLmTEKUcykxk36eXOlu
	 jEM8aThRremkwJ5rMRyHo+Qmp2N6h3RwoyuJye1VBPi9r/dokjeUmjwPIuqMJcU7v8axD
	 PS403IRuTf1n3UwP4q+nD5LOm3KtoNxMS+Wc41FI4xJJWCxhyg6Z3TqH7bOzxgyHexwOC
	 R6O0rVxvvO2xZWIH06RQ8ceyVseJCzGkoNS6cLJIdUyg3KavHuF4yETnamUVBMLboitgs
	 YzRg1wPud8WvK9LJ2W2i9rJUHQWE6MP2eSoXFPl8bKF4BHzCVYGCTOntNa6Rjlz30MQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797947228;
	bh=zMAITcZDGCsLr+YjpYAdsuKJ/7MJymknIA4SGwxkUNI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GdvgXG2YkmPEC1RJ2SmnDr6T7LqVNBTvwFx4ffL+2mkVWdGBETLEW4n/tyzYmooX1
	 hLhhiYy2ItZBhP5HYRiJn1YEV+ZLSnvRPJEINOcFAG3T559913l+ZKVVDyVhSr6q0x
	 DF1QDilHx6z6HdilUZvCQjhRf3rNd8xUbzm1PZqggNlVvbGsVkN13qF4ZvoHzLPME5
	 5vpzwc/FFNomvIbteHf7S8zD9HsWhyVDIq5Bkpk0PGuB1kQAHNlsYl0liJZ0ZwKc0J
	 myAGj4sL9MKIw1+wo0mwKB0RG6HuKvQstUucIcXyLPukKqf31ADFL8Xw4XmUJRsgnE
	 28sThHtUb2+kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D4AA60A37;
	Tue, 22 Dec 2026 13:47:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DDDC03B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF3D840292
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RA2I6fOEo5jJ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 13:47:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D010540208
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=myPKw9eI
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com
 [IPv6:2607:f8b0:4864:20::132a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D010540208
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 13:47:05 +0000 (UTC)
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38d03109f4cso642776eec.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 05:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947224; x=1798552024; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DCRw0AK0R1/131Tw/8aF/Koc72mfeBojqeW5mro3y20=;
 b=myPKw9eIhemUFQSVvm4PXrT36jYYxUwV1f8SIeqXvivVEyE0An9dND+um0goml4uS9
 CeF41MEjH9QrkhAT0gmlRD9M0zAFjbKITi/82oUWKcT5eS5AhN3rnUZeZ0Cx2G18fAka
 S/h0mxq8NAOn3haFjX0Oiurr/eZ6U1kx6TR87OhA3lkgoaXBYqQqPIQht0wdURlMqxNG
 bGNkFw5CrMpXqrgi+hLzfvLx413xbdsRzHa7XMx6kwKFpTMLAAgDFcSHoDQ9XWKg6Kw6
 8ZjYLskJ3fqsJUYdxzS7cc/k3g+xWjx/4BmLCyVGr5XiRk0euzHCaezPkFwv5kXLZvpu
 g64Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947224; x=1798552024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DCRw0AK0R1/131Tw/8aF/Koc72mfeBojqeW5mro3y20=;
 b=gCqDPmyFdNR+4nYAODRbLa5zz3rTGnH8j+TPl14gVk0P/Y+Z9FBOjIhyiOruNLPdFz
 L9U5M8POIp5RuAXzaUIUGuX7onCXfnJHyqUCKO/bxTPN0TK63IjPygL7JPRVsG5fW/Xe
 wM33jIHa0Xgi5UJCwJg+WeNrZFdIBUrOmjD6sR0dG7lipSfMAQnOxetfRLQQzv3zd2Uz
 ExUGqyNGYQ9QHJ2JgVDXgyWg7kNYHcsd5nu5qJXQ/bPC6Jo6Qq65baj+uSrbzvm9pTiR
 59e8/RsIm6nXx0XZDt4wC2G5XlGJZ7STFEixeVi3dBcUou9gclB+O391NwMU2Th3JJBR
 J8iw==
X-Gm-Message-State: AB4q+uG4UHa4TGQgC4I4QU5AQ3Uc/AUobs9x1yPv00+jRichXzyBcIKk
 vQSPaTbahcvrySx/E9zMM6vmL2bi5Hv7N9c6SSlMbiOi6+z1t2UQY4uM4KdaSOj8Z1Y=
X-Gm-Gg: AZFdTZcVT/DEEa48tqz3t933Z33ba7oIFt/Eopa4E0a2+xTTD8GzRwqmau+EQhJrMyn
 tmlnQSbxogE/nLf18gMRbDs03pCcNH3Y2NtI4KOsTnzQydmyQ4utK3qK2/VTwr48H3HlpmmbH4I
 AtTUA44txufBgGgQpjblOtbQYnvgloDIqQKb9Z1iEYKoNck3mXXb3SALoIA7DMo3yY3DJ1qDi1N
 4Al/Z+6Ym2K2zxZ4zNkrSt+ViDMBO/5vqnxaIlqVX7fJ9eDrf/IngvbEKPxbJJChcrz2LvLyH1b
 N9tJou6hUobKrecfgCxMEI557+dn9YV++GURUegChGYM5WWXJvi6DDyfaId7W8j5dH7n+AfQcZi
 iYfsCeQWtEhvANH9kQHjjuUWBXYZJKUPxboR03opV3U9ss/M9NrttOwTIeouZF+lgmm7tUuoIvn
 hOkU36yNM6zJ2hcZIwcNSI/BefQh4m1mXHbPeXzCf8a4BPZia+zKuYrOeilCpnJXNLrB97wwAHf
 Bn3dUQm03aYxn5Qb68/gV2sANxF+Z7AjTzjaeAvHcTftpG0XAP4/XTQ1iKqD+MkwTLCiVyx0fWf
 GApUR/+Unj9XbIA8CJQ/ADEQhWxApOQ7mul1untY8vdHgsoNM2o3uVsr9d4M9orxzVVPvTQSGyS
 gJKK4azMOyaqVF9JWioIy9s1ZySxb
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id
 5a478bee46e88-38b1429a18emr3137580eec.0.1797947224301; 
 Tue, 22 Dec 2026 05:47:04 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:38:a44b:6f6f:ecd6:df8b:aa08])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300b51sm33761835eec.8.2026.12.22.05.47.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:47:03 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Tue, 22 Dec 2026 19:16:48 +0530
Message-ID: <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/libnetfilter_conntrack: bump to
 version 1.1.1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For change log, see:
https://www.netfilter.org/projects/libnetfilter_conntrack/files/changes-libnetfilter_conntrack-1.1.0.txt
https://www.netfilter.org/projects/libnetfilter_conntrack/files/changes-libnetfilter_conntrack-1.1.1.txt

Switched the tarball from .tar.bz2 to .tar.xz.

Removed 0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch since
it was already merged upstream:
https://git.netfilter.org/libnetfilter_conntrack/commit/?id=21ee35dde73aec5eba35290587d479218c6dd824

Tested using:
 utils/test-pkg -p libnetfilter_conntrack
 (Result: 6 builds, 0 skipped, 0 build failed)

 utils/test-pkg -c /tmp/libnfct-rdeps.config -T bootlin-armv7-glibc
 (Result: 1 builds, 0 skipped, 0 build failed)
 utils/test-pkg -c /tmp/libnfct-rdeps.config -T bootlin-x86-64-musl
 (Result: 1 builds, 0 skipped, 0 build failed)

 where /tmp/libnfct-rdeps.config contains:
  BR2_PACKAGE_LIBNETFILTER_CONNTRACK=y
  BR2_PACKAGE_CONNTRACK_TOOLS=y
  BR2_PACKAGE_DNSMASQ=y
  BR2_PACKAGE_DNSMASQ_CONNTRACK=y
  BR2_PACKAGE_IPTABLES=y
  BR2_PACKAGE_NETSNIFF_NG=y
  BR2_PACKAGE_SHADOWSOCKS_LIBEV=y
  BR2_PACKAGE_SHADOWSOCKS_LIBEV_CONNMARKTOS=y
  BR2_PACKAGE_SQUID=y

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Added this as patch 1/2 since ulogd 2.0.9 needs
    libnetfilter_conntrack >= 1.1.0.
---
 ...-fix-build-with-kernel-5-15-and-musl.patch | 60 -------------------
 .../libnetfilter_conntrack.hash               |  4 +-
 .../libnetfilter_conntrack.mk                 |  4 +-
 3 files changed, 4 insertions(+), 64 deletions(-)
 delete mode 100644 package/libnetfilter_conntrack/0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch

diff --git a/package/libnetfilter_conntrack/0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch b/package/libnetfilter_conntrack/0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch
deleted file mode 100644
index 9e96594120..0000000000
--- a/package/libnetfilter_conntrack/0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-From 21ee35dde73aec5eba35290587d479218c6dd824 Mon Sep 17 00:00:00 2001
-From: Robert Marko <robimarko@gmail.com>
-Date: Thu, 24 Feb 2022 15:01:11 +0100
-Subject: conntrack: fix build with kernel 5.15 and musl
-
-Currently, with kernel 5.15 headers and musl building is failing with
-redefinition errors due to a conflict between the kernel and musl headers.
-
-Musl is able to suppres the conflicting kernel header definitions if they
-are included after the standard libc ones, however since ICMP definitions
-were moved into a separate internal header to avoid duplication this has
-stopped working and is breaking the builds.
-
-It seems that the issue is that <netinet/in.h> which contains the UAPI
-suppression defines is included in the internal.h header and not in the
-proto.h which actually includes the kernel ICMP headers and thus UAPI
-supression defines are not present.
-
-Solve this by moving the <netinet/in.h> include before the ICMP kernel
-includes in the proto.h
-
-Fixes: bc1cb4b11403 ("conntrack: Move icmp request>reply type mapping to common file")
-Signed-off-by: Robert Marko <robimarko@gmail.com>
-Signed-off-by: Florian Westphal <fw@strlen.de>
-
-[Retrieved from:
-https://git.netfilter.org/libnetfilter_conntrack/commit/?id=21ee35dde73aec5eba35290587d479218c6dd824]
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
----
- include/internal/internal.h | 1 -
- include/internal/proto.h    | 1 +
- 2 files changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/internal/internal.h b/include/internal/internal.h
-index 2ef8a90..7cd7c44 100644
---- a/include/internal/internal.h
-+++ b/include/internal/internal.h
-@@ -14,7 +14,6 @@
- #include <arpa/inet.h>
- #include <time.h>
- #include <errno.h>
--#include <netinet/in.h>
- 
- #include <libnfnetlink/libnfnetlink.h>
- #include <libnetfilter_conntrack/libnetfilter_conntrack.h>
-diff --git a/include/internal/proto.h b/include/internal/proto.h
-index 40e7bfe..60a5f4e 100644
---- a/include/internal/proto.h
-+++ b/include/internal/proto.h
-@@ -2,6 +2,7 @@
- #define _NFCT_PROTO_H_
- 
- #include <stdint.h>
-+#include <netinet/in.h>
- #include <linux/icmp.h>
- #include <linux/icmpv6.h>
- 
--- 
-cgit v1.2.3
-
diff --git a/package/libnetfilter_conntrack/libnetfilter_conntrack.hash b/package/libnetfilter_conntrack/libnetfilter_conntrack.hash
index 205eecf1f3..d2f7f37abd 100644
--- a/package/libnetfilter_conntrack/libnetfilter_conntrack.hash
+++ b/package/libnetfilter_conntrack/libnetfilter_conntrack.hash
@@ -1,5 +1,5 @@
-# From https://www.netfilter.org/pub/libnetfilter_conntrack/libnetfilter_conntrack-1.0.9.tar.bz2.sha256sum
-sha256  67bd9df49fe34e8b82144f6dfb93b320f384a8ea59727e92ff8d18b5f4b579a8  libnetfilter_conntrack-1.0.9.tar.bz2
+# From https://www.netfilter.org/pub/libnetfilter_conntrack/libnetfilter_conntrack-1.1.1.tar.xz.sha256sum
+sha256  769d3eaf57fa4fbdb05dd12873b6cb9a5be7844d8937e222b647381d44284820  libnetfilter_conntrack-1.1.1.tar.xz
 
 # Hash for license file:
 sha256  91df39d1816bfb17a4dda2d3d2c83b1f6f2d38d53e53e41e8f97ad5ac46a0cad  COPYING
diff --git a/package/libnetfilter_conntrack/libnetfilter_conntrack.mk b/package/libnetfilter_conntrack/libnetfilter_conntrack.mk
index e10bdd02e9..5ada61dd8a 100644
--- a/package/libnetfilter_conntrack/libnetfilter_conntrack.mk
+++ b/package/libnetfilter_conntrack/libnetfilter_conntrack.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-LIBNETFILTER_CONNTRACK_VERSION = 1.0.9
-LIBNETFILTER_CONNTRACK_SOURCE = libnetfilter_conntrack-$(LIBNETFILTER_CONNTRACK_VERSION).tar.bz2
+LIBNETFILTER_CONNTRACK_VERSION = 1.1.1
+LIBNETFILTER_CONNTRACK_SOURCE = libnetfilter_conntrack-$(LIBNETFILTER_CONNTRACK_VERSION).tar.xz
 LIBNETFILTER_CONNTRACK_SITE = http://www.netfilter.org/projects/libnetfilter_conntrack/files
 LIBNETFILTER_CONNTRACK_INSTALL_STAGING = YES
 LIBNETFILTER_CONNTRACK_DEPENDENCIES = host-pkgconf libnfnetlink libmnl
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
