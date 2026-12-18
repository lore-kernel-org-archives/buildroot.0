Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18F6606A332
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nYUq2whQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B80D61005;
	Fri, 18 Dec 2026 11:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EBhy8ELZzJOc; Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B24A60FBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593096;
	b=az4WvQLtjJv5G5zBo6naJNtZ40HntgoypUxGL+iRjHFA+/xrmgc/1suvdC6fk3czgDc/
	 hby+U9/NMyeybo6vQ0sfnwBqVcTZYCGtWuH1MdYWt3SdzUV427hRAgg3hnM1ec/k/XjBp
	 hJa86f/n5ywf0YjyTW3IWADDfeb+7JQE+dpD4H9zM3A6Gzz5eIrvPJdm1RXaoG1oOfNpR
	 nL1oF2Ta+6KPlSwz/FSsFkARI2qVMPZnQfraGpXWxlQWElyqwYtowRct9BoalRND8qNM4
	 3p6CIio3xy61b4wGjuhbwIl2p6opm63XtNrPqvCGr69ijqZtQuWL88/698kf1ggupTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=U91S70c/vLJhExK2nWenGMNys0qqbbSbAcFJ14Pmzoc=;
	b=ruCOvIykU4JUSMxmThaS/jiEPBPKWPYjHdj2TA54crz6g1IA97q/K0FOvUghtcZfKDTE
	 pIZeTkZLrQhE+/2alUapAPirwZW13vH7zss2PyF7PaTQtFED7TMCwoCBaCIIcAfqoTPTG
	 y83rtoqGejPI5j59TrC+Xe/RLAjOlX1uk1B1J3fll5y/64xLeg7Y2p+1IVqlDu1BN4L77
	 hcJJXbnjt/muNHj81hZ6LqcmFbB9gE8+5YUH6m31m09GAJezkDHkeSjfKqKRI/9fRnMza
	 sTTyggyrgSzpN5AdEqJsgp8IyzvMqrywjuL6EsTITwrLxoV+KbMKU44eqohaSBKdCQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593096;
	bh=U91S70c/vLJhExK2nWenGMNys0qqbbSbAcFJ14Pmzoc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nYUq2whQnZV5dPAv9Jk906qOu44THrk2v5Y5Eefzb9JDNBA8qK56q/pYMjYJsC36I
	 m2yeQg7rOB7kHqKEtIz3Hxjrt8gTKeWiWDAvzbUe75s1O6pYy/Qdp/udLf+3ouRgow
	 0/2U9jhwEXX7fCU5ssKK6h02qYZh/aQJgtC+JPmdxhgTcGs6xFfXFltXK3p2CaYvJ/
	 sHxh+o5lpbBgo+fmUWlhYe6h9R8A9FUOGatPuntUE1CDTc+ytzfQWORs9ncwP67Uiq
	 KI6y45FwcNW/ziIeLn1Ephm6NkwfLXcCCx0dss44w/rrctAx0OzNgmkcIVfZRDvWhZ
	 9+Mk9YoQ4j9zQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B24A60FBD;
	Fri, 18 Dec 2026 11:24:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49D7C475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3049740128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6yYVhlnkYZL for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1D88F40286
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1D88F40286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:50 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so10831805e9.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593089; x=1798197889;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZdrngSQw0SCeoNrTvCsVFqNgoSpGNpDcA0u8szMOwIo=;
 b=Bquz4vTUSZyRp6/mPfhGgcX/L+JRqmzxRGTIThidYaFZL+QTINpazGXBuNkCq5A/gN
 J1J0Lg+GrW/Vrtnf275QLftZBk/mddYpgu3lTAKwkVjJYTqt/VEedsP/UA8JVHXeypAS
 fZpqq+P2YD3JsKjI8dqyJElTW+2nwgMB5OdpZxd7KDWWBYsmywK614tt/TfqtuNM2G9u
 svTDqTIaiO/5u3THzexWr95mUVNibNUIkktXL5T6nDDFvUB/VMAQ2e2vyR9fxx2n2RSA
 +M4ylOjz3d4/yNrKTHWDeqmkTsCD0aH7FzZDWZOEDSIOqEfpq04x2hTHw0MFthZo7VAj
 Sv1g==
X-Gm-Message-State: AB4q+uGgiRRCT8MpjtQo+svhd4/XgPEvYBWY6IwTF8fEOfwXt83a0YIR
 Asglt6dQKqYyLxfNgBUJ1UYi6h7Ud3GF6ktAFfI4aaesMQ7bWO4/8zSbE64facWBtuTqVyqB3Ka
 rB+5nJIQ=
X-Gm-Gg: AZFdTZdMCZI6yHsvCZ0mzlARZyK8Q/DT7dANVqlUG8e/+7wt7qjmPK2ZWryVAUOvaT9
 L57T35joiTu0o5fED1knrP1SxPlUF0JNuHGCmcFUXUASs7pH9eVGKZIabJlHsil2zFvwq+/7e5A
 MZSyijHyr38Z8aQZzEUTm0fwvQCOl03UsSfcgh+LEGd1QNduWKTJPlU7+JK1LpEswKMZbMjZuLU
 ASqf/t7amaTEFZp1Mho6N0KoJ56DJKE/A5LrkLyQN9yHeERi6EGwE9yj5qirgN4IYe0DRDe/uPH
 lhCVaB3gpf8nsAlSVpFs3KyKOyX65+j8Ir6fsRDuTcw+22TZKpm1fJMQuTyvk6PWELuZabCWe3J
 s9TWlauNqVcop1eAuqeaDYtjYp8OSOcZd8ofh4/1n+XRH8PLwBD19Mhmh+R5ycDljTjgAJDv5J1
 MlhprxMuBrt1/IH3vtTqT1yi81BBtmRkkbW30rgclFT3aRqU4WANgLiXrS4jbRmqDRCkOGSm+Ns
 kPc8T+p/OVtdwvGOLJraWwU3ki7fREGYD7JqrJCalxDN+Ip/De7lXaYjSloU2t/f6XibOxhyPrk
 Lwmsqn92M4aWnsI1Le5aBUo5uFV0fdF/fuuFP9Cb+gtNapdzLHzq8ipF36hS0TTlVLjFDpc33le
 niEoNvKshQIKh6luCOCVhQPbXDEd47ThVRk5s/go=
X-Received: by 2002:a05:600c:8b17:b0:4bc:3a6a:9578 with SMTP id
 5b1f17b1804b1-4bda5f774c6mr28206435e9.33.1797593088977; 
 Fri, 18 Dec 2026 03:24:48 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:48 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Bernd Kuhls <bernd@kuhls.net>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 18 Dec 2026 12:24:14 +0100
Message-ID: <20261218112427.2019985-3-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 2/6] package/libffi: bump version to
 3.5.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernd Kuhls <bernd@kuhls.net>

https://github.com/libffi/libffi/releases/tag/v3.5.0
https://github.com/libffi/libffi/releases/tag/v3.5.1
https://github.com/libffi/libffi/releases/tag/v3.5.2

Switched to sha256 tarball hash provided by upstream.

Updated license hash due to copyright year bump:
https://github.com/libffi/libffi/commit/8b0eab28cb45c6862b30f5cadfc1a7fe996b072c

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Signed-off-by: Julien Olivain <ju.o@free.fr>
(cherry picked from commit 298ef0bf92645cad35d2aa731da2c8b7ab8e5abb)
---
 package/libffi/libffi.hash | 6 +++---
 package/libffi/libffi.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index 75be5bbcef..11e30e0e44 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
-# Locally calculated
-sha256  bc9842a18898bfacb0ed1252c4febcc7e78fa139fd27fdc7a3e30d9d9356119b  libffi-3.4.8.tar.gz
+# From https://github.com/libffi/libffi/releases/tag/v3.5.2
+sha256  f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc  libffi-3.5.2.tar.gz
 # License files, locally calculated
-sha256  67894089811f93fca47a76f85e017da6f8582d4ba0905963c6e0f1ad6df7a195  LICENSE
+sha256  d5699fa516968e3a1550e6c902b7441c78856f2603d61bedd0b0662a26655366  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index 7ea61dac1e..2f3208333c 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.4.8
+LIBFFI_VERSION = 3.5.2
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
