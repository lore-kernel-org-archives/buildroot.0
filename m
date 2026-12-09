Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA14606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=joIxuK0k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0EE860A6A;
	Wed,  9 Dec 2026 18:15:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZwpeDIRYdJa; Wed,  9 Dec 2026 18:15:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 85EE660AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796840104;
	b=FqBBxv7UmPqpk73pwkpxVM3ew8la5kLQ+a22l5Zwr5nhO5HMaN7U50wWzsyAw993Zekr
	 m0xD5HYuTzTT/oB1jCmg+/VsjUw9VTEB4ReuOgLgSvwLaXM8trdYaMxn8NBjSUN9oVuYH
	 5jSoTq33vbskl1DyTYfhv1SZjuAascSJrGpSxDnx4CPB9nsCKPEbhFlqzSePH4xMXM6Ui
	 8iKwyRkv1KQarOJ7JC0B11fUMe4Kgpot0xB3m3PaPTbQS9luLTYOqxk7C9SToEeHa85PJ
	 5NcyQYWCqQxskK0HCm+Iqh1JCjDz4X0UjTReAIcKA/stWZ5TmjZnxWVxMPpPnPHtJIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wwOXVDj6Pwb+HkYG9bh80TaIwOwE2JQTC4NUvB+CYi4=;
	b=PWe8cRqFp9YPcmWnkdYsApoI59/iBCz2AGVbtTKW06aZUXtaDRjuS4X+MC0lBggxgMzI
	 lL2ZNeuKCvDNt8EEYlBSW9nI56w8Gkva/Nh/OYG5p40c8lgkLmF5nQbchkx4qC37JbGR9
	 W3eu1BQOm5dTu6mQ9MY7nN7ENOtTx/UPYXD1gyRJR7+hISrVkMUWKuaSu+oARpTj77YvU
	 guwaAFl2gR7Bf5WZur3UxKCpKCVLoiNbAIRdil9Y076ltl8K1/Xk4QtSOZPvSvwbo0lJu
	 aHAsAGULzx2MHIY8FSjDVRQPA5ipBJjbQT8w8thZqqkwU2QnOHf5Pxob+wGKRvsbX6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796840104;
	bh=wwOXVDj6Pwb+HkYG9bh80TaIwOwE2JQTC4NUvB+CYi4=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=joIxuK0kaUW2laGBreUJkDbBEFGFdXKqcM3AlIJFm935G0Is9JVFqx906CF0HiOHH
	 HBy06DTrl6AJyWbsk6evXFiY1HvKEM1FdbLRKdfFikCJ44uCujCcYJ14Ctc70+8BIT
	 clsPF/mAruCVH7u5g2VrdSNX5vnnDHnB7zhkgNDBcS9OqTR1apJLNhSkK7+LD25Mtu
	 FPuSPwy71nAtl4GUOq5z9vBMjT3Dox6Vx2eRR3yDFOxQiyWtMwDWHexM4BUM1381U9
	 awuYyCYDCvyRPmDzk3Eke0ol2vPIAFE3tSVWwGR7LKCSdtW8fhO/UsxaYkRiy9gLAU
	 twnpIwqqaxHpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85EE660AB3;
	Wed,  9 Dec 2026 18:15:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D14A1BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:15:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 832FA4056A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ytjubn4fgI7s for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:15:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 57C6E404EE
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 57C6E404EE
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:14:58 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c516a574bffso190320866b.3
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 10:14:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840097; x=1797444897;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M7GibOBZd7K60F5rRvtZ9gcfrxze3v/+37EHJC3knZo=;
 b=tRoYE1CmQT8BruMm8Ed5uehuS1fqdyR93yIjrPdYSd1HEXtxV9LcEhB9EgYQLh0TGO
 ZQVGZGyJbOTeLzxJ+mKLguTE/0luaZQLsyNwH9XuoDBrpvevo+IaFeqICuRsIqQ82uvn
 0X1K+WM/CdCaVJSkKWD9xUGyCjdcLmar+V0h73ThacpoNDPIALVxyen/N+qdr5fy4X5C
 CudNjAnsJQeJfCtloYtYYOe+bk/dTLaWFIxQZCS0fm+n2/SMejrbrGzjAYzVmEXboqvT
 QLjboAmRdVXO02MaDW7cbr6IL+6s8x41k6PRDRjPj20TcyKDby4VacKYa1xMdUR6LC/i
 QEgA==
X-Gm-Message-State: AB4q+uHMk9ra1zZZCDDs3vKbZkIeR9MSMsgdjfgMsVKlRHUj090ESmzX
 T/Njo6bgrKzwqKihqIkY9Quws3b7zxEb+vL0wtZyMzWyFxHgKnkyJfmbvzMNsg==
X-Gm-Gg: AZFdTZdgy2HkW8St7gjRas0uqipMcwc5M4uBpsuHoeygIwZkReRdymMigA8u2P9vQMk
 y1hKWoSgdAa7CQieaE/LwHt6se1ltfKKKMw8ozDMBSZK+gb485tS7sRcuRaM0CmSue7aw6C5KaV
 l0+M4LJmCo32JVUBS41W26+bTH6lXuvnqHDsT6yYm4yaqTJtsg+dSc7W4L+WqgDHfA30BiiuH2J
 osI6A95t6BNa05JieHOqQl+vAv7n2P+MdANKKTajSZIi1HXVebSGvmIZo9XOsHtHeP2CA8FqmHo
 I8dNCeK0Xw2GuWsdTI43Ti0BnZ7FQvLFJtm4DtWjVkovlX+d0JU2Jvu9Z/4GEWu7rjtdDOEv+LN
 DNiTmocLWfZNQmwduUJoPZjp3wwIgFPR+cWrphsy9dgZv8tF7JcaiZZYxzkPaqfFXY+BK9lBxuO
 0QkqZYf2OqZDtuS1BLwsOPjgDPUrSVJ3y7Br63B8aU6y/lsqJI8leBrARhXJz6rskOdKuwBwUIv
 R2sSEn65QUkAMZhlehxvaLBvmGY9WOBAUJxRuGCAeRn37sfiICfJ+eY3wfWQGNUHe6BphnayoPZ
 Rn4Wn7X+uYkq82P2V/nYsXj1lL7+YjwXvMUTqCc5QXDZaHflbd+YuFpxVXY7kS7Vh0ML3l3AYtr
 tvmdv4ZrA
X-Received: by 2002:a17:906:4456:b0:c51:9abe:f3b4 with SMTP id
 a640c23a62f3a-c55961d5990mr232143366b.6.1796840096919; 
 Wed, 09 Dec 2026 10:14:56 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bf7e82sm100476566b.38.2026.12.09.10.14.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:14:56 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 19:14:55 +0100
Message-Id: <20261209181455.2381318-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/shairport-sync: security bump to
 version 5.8.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerabilities:

- GHSA-hv83-xrfx-gjw6: Unbounded memory allocation in pair_tlv_parse()
  via crafted TLV fragments in /pair-setup
  https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-hv83-xrfx-gjw6

- GHSA-p45q-qjj9-964r: Heap corruption in the DACP client via integer
  overflow in tinyhttp chunk-size parsing
  https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-p45q-qjj9-964r

- GHSA-fmv5-wwh8-9jhj: UAF of the connection record when an AirPlay 2
  stream SETUP is sent twice
  https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-fmv5-wwh8-9jhj

- GHSA-r64j-v3q2-7wrg: Unauthenticated remote DoS via free of an
  uninitialized pointer in the AirPlay 2 GET /info handler
  https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-r64j-v3q2-7wrg

The new blockaudio backend and MRP relay are disabled by default.

The mDNS code was reorganised, and the new mdns/mdns_services.c uses
alloca() without including <stdlib.h>, so the build with tinysvcmdns
(no Avahi) fails on glibc and musl:

  mdns/mdns_services.c:164:28: error: implicit declaration of function 'alloca' [-Wimplicit-function-declaration]

Add a patch, submitted upstream, that includes <stdlib.h> again.

Release notes:
https://github.com/mikebrady/shairport-sync/releases/tag/5.8.1

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...services-include-stdlib.h-for-alloca.patch | 37 +++++++++++++++++++
 package/shairport-sync/shairport-sync.hash    |  2 +-
 package/shairport-sync/shairport-sync.mk      |  2 +-
 3 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch

diff --git a/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch b/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch
new file mode 100644
index 0000000000..c58e9d6cdb
--- /dev/null
+++ b/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 9 Dec 2026 18:15:31 +0100
+Subject: [PATCH] mdns_services: include <stdlib.h> for alloca()
+
+mdns_update_service_records() uses alloca(), which mdns.c got from
+<stdlib.h> before the mDNS reorganisation in e67aa5fa6cfc. Without
+it, GCC 14 and later stop with an error when building with
+tinysvcmdns on glibc and musl:
+
+  mdns/mdns_services.c:164:28: error: implicit declaration of function 'alloca' [-Wimplicit-function-declaration]
+
+Include <stdlib.h> again. It declares alloca() on glibc, musl and
+uClibc-ng with the default feature macros, and on the BSDs.
+
+Upstream: https://github.com/mikebrady/shairport-sync/pull/2357
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+Assisted-by: Claude:claude-opus-5-5
+---
+ mdns/mdns_services.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/mdns/mdns_services.c b/mdns/mdns_services.c
+index b69f0c90..568a9e8e 100644
+--- a/mdns/mdns_services.c
++++ b/mdns/mdns_services.c
+@@ -35,6 +35,7 @@
+ #include <inttypes.h>
+ #include <stdarg.h>
+ #include <stdio.h>
++#include <stdlib.h>
+ #include <string.h>
+ 
+ #define TRY(x)                                                                                     \
+-- 
+2.34.1
+
diff --git a/package/shairport-sync/shairport-sync.hash b/package/shairport-sync/shairport-sync.hash
index 9dc0a208a3..7d0e084b85 100644
--- a/package/shairport-sync/shairport-sync.hash
+++ b/package/shairport-sync/shairport-sync.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  670f9cefdb9c2d70f7df71890e63ab0a31d08a815dd0734245d935bfd01e766e  shairport-sync-5.6.3.tar.gz
+sha256  244190db9b458e019da1f2211c9cfd073ce1507b628d71207f6619915faed6ac  shairport-sync-5.8.1.tar.gz
 sha256  5ffb12379c3293e48010d0ed04185940e107b54e48b520d58d847da53a153c33  LICENSES
diff --git a/package/shairport-sync/shairport-sync.mk b/package/shairport-sync/shairport-sync.mk
index d2f6f3a8fb..9a9a628289 100644
--- a/package/shairport-sync/shairport-sync.mk
+++ b/package/shairport-sync/shairport-sync.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SHAIRPORT_SYNC_VERSION = 5.6.3
+SHAIRPORT_SYNC_VERSION = 5.8.1
 SHAIRPORT_SYNC_SITE = $(call github,mikebrady,shairport-sync,$(SHAIRPORT_SYNC_VERSION))
 
 SHAIRPORT_SYNC_LICENSE = MIT, BSD-3-Clause
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
