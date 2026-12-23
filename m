Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AB3606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TphJpL4W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QBfAF6WI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F91A40AE5;
	Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLVs_BAB2Th9; Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6104540B41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062698;
	b=rc7MyKMADEwZqwh7Ui1FqAQkk5mSN8MgZVoys3IYi/FOcnY953r60RgF0qqDxiAQHP3M
	 nNt7YTfaA2s1WkkHOme7qN3F6HxtOldNKl9bJnvKBYL8u17nVDeCr/3gtRDPN6zVYkpqO
	 UQt0Uzm5moaGOHSKPc2mOtL/MauL8OJcVmO7jOPJv5Ufp3V8P8vjJzMvh6IOy7utulCPE
	 XBBWxqDFYFr7w+BW4wle6ruw5NqbFkADZzhrwpC1pdAg3tqNEjJA7iUBC+taF97JalWg8
	 vlAjQUufowSEk0UGp/Cwa7fzzDu/yMT1lewaRbM5Mw8dxR1OHm2meA+8rLo3JN4Equg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WQ9ud1i7GJEcubQxSV3mvVWnNT84w3WDj5HYmPwCz2k=;
	b=M4RMoH+bUG09VKAtbCZSu5fwMiqVv14x0/U8KlaZ5dYvwdOlfFHf7/kchLj3TS6UPUcm
	 IgRUQ9CdJ1e4MfCpIjyv+J9dxpUDanne0rwCIxhzzNtNatcxpUU3o5h20FcCwCS0DrEwr
	 zAwNt65gC4OZl/DpC4JbXvk0UtISZegN0GVI6w3TCKDYp07z2+JbVWLH+o7JA+Y7QAaVJ
	 hZE5YjBhwbU8ztfxjGcHl7hlQ2vHRQQV3zu/TO0NA9m3/duditDgeEJiutYTM7Pu022im
	 Hy5Wkl/vN9Q6XiQlUBWTqGdsKJMZ7nKkNLdIeRKcjWMGAJGtTGHScujNK5+qRPcDT5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062698;
	bh=WQ9ud1i7GJEcubQxSV3mvVWnNT84w3WDj5HYmPwCz2k=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TphJpL4W/fgTMxIorSG7rAwapddDNO+fP89EeUuMsMD7UvvLIQWaFoAcXda58y5SQ
	 QtkLqNNOr84od9gpLQyuBHk3UJXD049OHAj0Db1p5f0vqS01OUVMVjmKa8savSenXM
	 LxLI8jTOFpd9ylKT8uNq87ms6Vgs/ZWJ0yL2zq/Xe3Wiz5riI1SON3nijN2bXP/4vO
	 2sSIXkaSw3Zj2qmHIIO7XzRKHeiPkxfRElTt1asFFUTbLa5iokEu/MEXBoSa1A8OJ6
	 l/lmHY6CKZTPB/5C1XqgMQYyZNqy9qujA5SmC0MOTw1BlpbibH8nXvyRAbxbfGyGbz
	 SfLbudYFFKJ5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6104540B41;
	Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3384B2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 19D5060B0C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tj_XOpJFyRCy for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E607D608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QBfAF6WI
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E607D608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFDxpesRkTaPgUFDxQkbt; Wed, 23 Dec 2026 22:51:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062695; bh=6aKvrq7+EqX6cZH2414sjTI5c/oTHYHVNg+zP9hAfYU=;
 h=From:To:Subject:Date:MIME-Version;
 b=QBfAF6WI7WCrfMs7qZqwDnyu/uxVi8c6hk9SbtfmWmxnTsLeQqIQL3Vvoa6/lttiO
 vgPlyAhFQT8rUrw7a5tzGjvXsMOeRJ2bwcCkSahSfg4uQZ/bburx4oRq/WjG9Lyjvw
 adlpz6Yoziwxo+/3TO24iuogbWv1d4j6BaSPBCCzoP63pmx6r3lZI1gxWJdODgjiTb
 Pt9DGcfjguF/oKIFwAWhKNVDoDlkcfv6EVUqH1l7sMQ7BSjqWzlXeqHyv5eNYGQGJ+
 jXBX5qsIWTpQqNYUlLuoQyZpR6wUqolvtWZsrrV56nFpj8ZbNRES/5KAZIl8pf3myp
 XkFjchj6So0YA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?UTF-8?q?J=2E=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Date: Wed, 23 Dec 2026 22:51:25 +0100
Message-ID: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN4hNklJ4tVbCOruvTiBUxUL23pOZZpM/mpc7U36QCQFx/2+pGHsslwESATQz3WDKW6aydD8e3NEJW0ef7ACjpbalJ9VxwedEq7bP0WyrXUXDuvYoaQ9
 ekFTLyEqybLL/m2+zbISO1MqK3haygYNsPOLa3XZ6/bRBr/o9ke+zHNKIJ08ae2apfN2vBOIZchENZZrzCJeYlykzyw3I79gbM3Zugm+zGHXdpVEJnLbr8dd
 JsIqY42eyK9/U7AZxbA/f3NT5G3awHvhg3woz1/ZjAImQPQR7xvgOujTti9vjXjUVmjVs+l4gquRQMqezamO8g==
Subject: [Buildroot] [PATCH 01/10] package/s6-linux-utils: fix multicall
 build with uClibc-ng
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The multicall generator drops local includes from s6-mount.c,
including the fallback definitions of MS_LAZYTIME and MS_NOSYMFOLLOW.
Include mount-constants.h in the generated file as well.

Fixes:
https://autobuild.buildroot.org/results/a61864f8417058ed76c2066dfa63e756a900da9a

Fixes: 5b54c1166b78 ("package/s6-linux-utils: add option to build multicall binary")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...01-multicall-include-mount-constants.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/s6-linux-utils/0001-multicall-include-mount-constants.patch

diff --git a/package/s6-linux-utils/0001-multicall-include-mount-constants.patch b/package/s6-linux-utils/0001-multicall-include-mount-constants.patch
new file mode 100644
index 0000000000..b4696dabb7
--- /dev/null
+++ b/package/s6-linux-utils/0001-multicall-include-mount-constants.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:10:15 +0100
+Subject: [PATCH] multicall: include mount-constants.h
+
+The generator strips the local includes from s6-mount.c. Include
+mount-constants.h in the generated source as well, so MS_LAZYTIME
+and MS_NOSYMFOLLOW are available with uClibc-ng.
+
+Upstream: N/A, upstream rejects LLM-generated contributions (https://github.com/skarnet/s6-linux-utils/blob/main/CONTRIBUTING)
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ tools/gen-multicall.sh | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tools/gen-multicall.sh b/tools/gen-multicall.sh
+index 7f820c3..7631ab4 100644
+--- a/tools/gen-multicall.sh
++++ b/tools/gen-multicall.sh
+@@ -18,6 +18,7 @@ cat <<EOF
+ #include <skalibs/skalibs.h>
+ 
+ #include <$P/config.h>
++#include "mount-constants.h"
+ #include "s6ps.h"
+ 
+ typedef int main_func (int, char const *const *, char const *const *) ;
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
