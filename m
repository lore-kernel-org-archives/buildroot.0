Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0BB606A32C
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GgQPp+KK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgcvqOXH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C355606DE;
	Mon, 14 Dec 2026 12:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id svsgUDBAhIQJ; Mon, 14 Dec 2026 12:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39119606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797251211;
	b=E0scPeeTABFtKhNX1+2l0ntQfhsWCkRUvLrXKXcKShrV1B1yq0NoenU7KKJHwA7xHH+Y
	 lpSbHHPDPwCB/fYtxVrluyRZMrXwAaHFqPJe+EAxHDq+ZntNiXGaD6jvenswhpDC7GEGb
	 NcVRh1meqI7A/t/YRzHV4nV3LWBYhJpAqdV+qyD715EhhJSgiH1xweuu2OCHUzgBnv9B6
	 tjbWsYGtSG59h7aLgUhRra/0uZ0HDuYhE9aV6nseFHdZ0GWFoPL4vBTBaa99/KbRTG3PR
	 2G2mX6gLwDcQw3ZmrnVJ7GFwnJrHswnrqCUWsE/ZmqCyaK07H+DwapM6UL94sO1O2Wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797251211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ljIU+5//IvkuhHXr8yJamGiti0RCIiuiTsMvYqZOQOY=;
	b=fGg0rNa/KVXoaN7gpUPluh8dqx3RX7jcxo4rbZ5+oMA8hzzkV1DoNveiV53apTgetGwZ
	 pG0fHeNDB89k8gts3xnFpdiz7loVBIYscMbWMOVvnb1x9pVO0n/hkeUUJRbmocOxvkYts
	 slsjDaHjy0p+PSj/JSj+18YBYOuXoafYHHUI8PQg6gdqDaPdpBeWH303JRmD5DVQ0XBea
	 1djdUQ4AF2Bt7eHEaoLuQiMAkxp02F/PpmBLF8Dd2EZSFBcl5iPRp5mt5wZqUCJ9Jw9JS
	 b36KcTEIqR472fhTWQKHL7Zc8EgzCcy1GRgPFz24GXa/hz7LbC6JUPfYnfNvCpjicsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797251211;
	bh=ljIU+5//IvkuhHXr8yJamGiti0RCIiuiTsMvYqZOQOY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GgQPp+KKFYPPtQeY8agfwZ6dOwqYpS1FJMt4kiUGwqS2fhHFaA50CwgbXUVopgiyY
	 xYKfdM/KIgvR7cx2g3qZpWxB9qBAM6luUo/URAwDG7oitHuhjYkljqVYZCrdNogrUF
	 9n9ZQl7oGV/60ZOaRnGNcgrPaubOp/bwjGjYu0y7RcXV+0kdY2Umyke8DExgef0I83
	 BEzucEKeeHCl2AR0uFVpx93Sfzu6ALYvVk/bcywVF1tl7lDcYncf37VLpkuTZOQ9iN
	 SR1+Ds0MqMnWOa//n+yB4hNpOQ+g+MiauM6WxBVL6ZIA8ojeBexbFFfXdxI1NAH7lG
	 fH9WDdq6kzg/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39119606E0;
	Mon, 14 Dec 2026 12:26:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BD422DF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F95A4070E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sB9sn41XwzCs for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 12:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0384D40656
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LgcvqOXH
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0384D40656
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:48 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f49f3fe7fbso9360075ad.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251208; x=1797856008; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMgUTr+0BhgfUx8cNHFiMVulHm5HUvWn6nUMB9fapjY=;
 b=LgcvqOXHfxpm9h8OX6ZaqzmTD49wy3H2l8STwFrvR/RX9msM03QXZMQj1EDgvCXapa
 f97UUabzWJVnQqwW/dnMf7DdysiHDduynqlgwtocEhq/FazxXCVAmW1gYPNKuHtkjh2x
 5aJKChVPGeGQK09CQ6mhUiXVM72uZIydKtt+46NmaX6t/IZ5gVnBs4Keo2gmBzzNvose
 jfuTKyawQLDX5ORg9fVqym3VvTAyiQm1G2Np57Otta29ZDJf0RKkEo33OxiUTMNYMTve
 tPgOUtt9yF2khaVowK3OBURegWTiVAOS2o/ubeD3Y/1aJNQDd6b8Zm7zY5jK1pqXFuCN
 BNLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251208; x=1797856008;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hMgUTr+0BhgfUx8cNHFiMVulHm5HUvWn6nUMB9fapjY=;
 b=mBiH8b2ScCdTZX1tmoUhPrhjvqBlAyqL0UiX+r0xv6UeAH6WT65IXTkv4wK+Tpm7j7
 G4R3IaFQW1PxpFab7t2tMXZiQgHNR6iWJfYhrh0OlRF3LQFWah+jOaov1ALnC8Ma0dcr
 nEi2ljOlQwathBRHTJrIDK2KSCwSGQcXqx6VhZ0zQycEMDaPcO7JD7s6cfPzkeLDRkOy
 7RdV4u4RJY2F4o3IMxZxFi8AURHfQ8fGRcXj6anJ0Jd8kF0B879WUAGZSSQu/qtdhSrs
 hJuVDQhlG0wZSWkYWYCCcZvImEC+gTaUlxF4kH05XZqA3s6eDDRYpPUJzRK9MFBIxW8B
 mkWQ==
X-Gm-Message-State: AB4q+uGeEOl962nLh4xHYEKWOOeWYzqrdu88vmkEZf/u88x/tFM9V5Ty
 0DFUXCSMYQfkK2AQHRgxIOzrFpaU3JEdUyQAhPJ2PvlDIGGbOyYN8FtSgzxOJQ==
X-Gm-Gg: AZFdTZdMSvDIERi99jShO6X2tzmDbXrVfRydiCsm6o5yxXqQ6bwqfAZLswHk8b06jFw
 hLA6BIUhOjTTFm1NSJMLyk5P/kSQToLE9CKAiMl2UzqHC5juXzVrHNuw9KY4G+0ue1jUZL1QVqb
 DdyszhxBrxaUJOuMEPak8jmyTKUwNuV3w1nTiBlAn6D3te92aWRV28VT7iZg6DvGMkDqqkrP+O5
 /KwGR/FHCULVau4m3o6CNDS57DBX+KRLxwcz5YtCYZi4gSNJ5MGEO96kImLi5QVYNf50NEt8Qe8
 L3aWBXdW6cmfUrmwDs4E9NOQEbgqCzMVqXwbemh/Xz2I4luLkxtJQXXQu5BBxqHMQ7bsJOc5FEL
 RTlsuBwxKQL/ZLntlALgTdyHLfoeuhH+5tiIbf217zdsJ5ztme9plurEMXvw6YPRquVUaJRs8qf
 uhFYjWnvLaAA7v2ROayfgqHfaCURlMCcXNs6uhhLjkgX+u736p182tzLOT6eYWG0JpKffD+2ZhT
 DhDMVewOwW6UEqlduSPFmrnzbcj2Gxtayb7Y/5AHNGrgD8IadWZJOvdO7q/45RzSNjDaH55Ucaj
 wXUMTPri5SwC3miv38flwNdpuzWYpLWNimSJJ+BfXLulSUZG6We2DVHKkLjhpw==
X-Received: by 2002:a17:902:c411:b0:2f0:3c38:9133 with SMTP id
 d9443c01a7336-2f49f5ac0bbmr55628605ad.43.1797251207811; 
 Mon, 14 Dec 2026 04:26:47 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm43474225ad.44.2026.12.14.04.26.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:26:47 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 14 Dec 2026 17:56:28 +0530
Message-ID: <20261214122633.2293302-3-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
References: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/4] package/tcl: add license files for bundled
 packages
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tcl bundles itcl, thread, tdbc, and optionally tdbcmysql, tdbcpostgres,
and tdbcsqlite3 depending on enabled database packages, each with its
own license.terms under pkgs/.

Added these license.terms files to TCL_LICENSE_FILES and tcl.hash, and
defined HOST_TCL_LICENSE_FILES without pkgs/tdbc* since
HOST_TCL_REMOVE_PACKAGES deletes pkgs/tdbc* before building host-tcl,
which would otherwise break legal-info.

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
 package/tcl/tcl.hash |  6 ++++++
 package/tcl/tcl.mk   | 13 ++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/package/tcl/tcl.hash b/package/tcl/tcl.hash
index b5f401e83d..f6d4b1356a 100644
--- a/package/tcl/tcl.hash
+++ b/package/tcl/tcl.hash
@@ -1,3 +1,9 @@
 # Locally calculated
 sha256  2537ba0c86112c8c953f7c09d33f134dd45c0fb3a71f2d7f7691fd301d2c33a6  tcl9.0.3-src.tar.gz
 sha256  c0a69a2bfd757361ec7e6143973b103c90409316b49e9c88db26ad6388e79f16  license.terms
+sha256  b61edfaeead97546bc62b1f205b046f2e440b83bfc517bc0932b93bc3d505865  pkgs/itcl4.3.5/license.terms
+sha256  fafd6456aa4b7c80c190df86de5bdfab82c8c227a0c348662432c75ceeb2238d  pkgs/tdbc1.1.13/license.terms
+sha256  fafd6456aa4b7c80c190df86de5bdfab82c8c227a0c348662432c75ceeb2238d  pkgs/tdbcmysql1.1.13/license.terms
+sha256  d3aa1cf53b96e69469d46c62bceeebadaa3ecb9699b73962bb207246f4288a08  pkgs/tdbcpostgres1.1.13/license.terms
+sha256  37186e29fd02702179f7c5e9fc630840429319281fcf5a282caaf7fcb0a1c7f4  pkgs/tdbcsqlite3-1.1.13/license.terms
+sha256  0a03981c40f7813ce6ddbdfce9882020bcfd696ea044b21ef07619ed9b86abae  pkgs/thread3.0.4/license.terms
diff --git a/package/tcl/tcl.mk b/package/tcl/tcl.mk
index 43f9f7f8d4..140bbb9fe3 100644
--- a/package/tcl/tcl.mk
+++ b/package/tcl/tcl.mk
@@ -9,7 +9,18 @@ TCL_VERSION = $(TCL_VERSION_MAJOR).3
 TCL_SOURCE = tcl$(TCL_VERSION)-src.tar.gz
 TCL_SITE = https://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)
 TCL_LICENSE = TCL
-TCL_LICENSE_FILES = license.terms
+TCL_LICENSE_FILES = \
+	license.terms \
+	pkgs/itcl4.3.5/license.terms \
+	pkgs/tdbc1.1.13/license.terms \
+	pkgs/thread3.0.4/license.terms \
+	$(if $(BR2_PACKAGE_MARIADB),pkgs/tdbcmysql1.1.13/license.terms) \
+	$(if $(BR2_PACKAGE_POSTGRESQL),pkgs/tdbcpostgres1.1.13/license.terms) \
+	$(if $(BR2_PACKAGE_SQLITE),pkgs/tdbcsqlite3-1.1.13/license.terms)
+HOST_TCL_LICENSE_FILES = \
+	license.terms \
+	pkgs/itcl4.3.5/license.terms \
+	pkgs/thread3.0.4/license.terms
 TCL_CPE_ID_VENDOR = tcl
 TCL_SUBDIR = unix
 TCL_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
