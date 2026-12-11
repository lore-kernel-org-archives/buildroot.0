Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC94C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 09:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=df++35ZR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=DG2faBi3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8AFF40549;
	Fri, 11 Dec 2026 09:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3RpGvD0VcT5; Fri, 11 Dec 2026 09:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3EB9C40497
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796981308;
	b=mhwrW4gqjTHM2gmIOEMaonZATxrPk217K/Ak+na5RU9iACV16mfQh0kB5596w1PBFEdY
	 fbeBFJF5yMAPHsuK6p8owHZKlwOy64Y7Xi9rB38L7C8YIHUogitedG9SXDp80G/FvCw7F
	 6HvIXg5WCaIsR01lxkrGm8Sr/Yk03zN+YC8PjRoVHP8NOyrY6DyVKcOc4a9HpTD0UtNqx
	 ckF9UhvwgiLdPx6C1JlnzHBQlV/H+pDxNHcC8dBG2hlCuWfLhDakXSOI7JDiFuzMHDgP3
	 luhdljw9tix3bsJTwfmM8m5NYjEuxpREEnc0dbKfMoGJawZI36oIaLMKKZzcA5cPdIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796981308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qVK1ogyj4Tv657EyqlfLYuHMs8ZEKHlqX0TxDRjS0Q0=;
	b=nD0sIajhj69ahtxQ2I2Z309BmTgWFMvfGRxdfefbSxOMK1vRh3NoGAGyM/mZiLgh+bLu
	 QJtzm7QVZN/T2UBi/8QU9Asd08yuj1rtdZ3D4aeFGR6+h9cisG7xun17oXmGQrOX7Btj+
	 PZjRprwFVYXiqBoWDFPDKHGyBa2Th2RN8D+d9mfKySk1iW9SqyZhX6aS1r4WyQU6vSN0+
	 0MuWqlO+Ra8FdN06VZY15qQJflTt2J9XyUc9Qt5NFlePJG4r4bTM43mZLXg2J77d8S65J
	 25t1k9rMshUjbZXuBJB7ggGfyvuUmKD6oVmnLLChy8LJY4eQqlvxrOrgl5LRl6IEX9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796981308;
	bh=qVK1ogyj4Tv657EyqlfLYuHMs8ZEKHlqX0TxDRjS0Q0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=df++35ZR2W+SSq8kX+h/H0j/kMaxFjE+3dE1IGjPCX0lJyBKw/rkuC0j3wjrh3OxM
	 VzSOFZWuxDDZHxYxlY1vgwjN79hqNzuFo044VYLWvypmN1H4YPFBSY62Nttj8xA4/L
	 Gf0qinC9dC0+JfsZ0Hyqq7NL6rQ/NbnvdwGYFnRn/hShjUN3zyqWODLGGXw5WDiIgT
	 Vkf4M9EZiS9Pi/1GukgIMDffashYCcnOhVKe+WIyVKEF2wqFAtaT69LTSTunuigGjO
	 XP6fMWWxKJFcbQeuFKm2OpNH5NJpr2bzoaJhZO76luAvGGR4Ub/hGKFRfN3D3cB8gq
	 bO26wQeLRhXiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EB9C40497;
	Fri, 11 Dec 2026 09:28:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AD6D25E
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:28:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5114B6063A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FetI6JA1wW_o for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 09:28:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06B6060632
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=DG2faBi3
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 06B6060632
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:28:25 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso5953485e9.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 01:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796981303; x=1797586103;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3XSXfL+I06tItTLvqvsM/pOkT1bSXfKMjxon/P9aZ88=;
 b=DG2faBi3x/va+7lVA3kfVgIB9RyF6zQR9pNMi3A467ZTW8BabZhkF6A01nB0+QixSA
 eKf5bpn1un5Wby1sBPA/GeahGY2ZVRtTCNu98Mhk+8uVZ3eMMhBD6XYAAsuR/OMTNz8Q
 QG2yAvsnrH7VilU8LKR+zA+DwVN2HIoXQFr8g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796981303; x=1797586103;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3XSXfL+I06tItTLvqvsM/pOkT1bSXfKMjxon/P9aZ88=;
 b=PFfk7hhIKnIgBvxQ2IuZ9TxjCruWfu8MS4FcoWZRAgRLaaQU5rNIJ0QO3hP1Lupwqe
 7moUz3jgjutKVFetslX9OyJSJpVnFQeQt3jD6S/U+gY/BYgVtCwfio854RaTzXU10YqU
 Q8PceNR6nNqN+mP4kr5lR2LcvmVhzkENUr0ZvQL4H5rOflqKTQwSUtfx2Z8HoXeOtYs7
 2SSTAhTBQHkC52o9Pz9QFYQoQw1xz7uyCsRyU/1jbzwETmimyNgakFPe+EUwL8IdxIDt
 6YOsbSsY8y2cIpZXE5y1Y1X5p3QTBnF7VTyXoi+XAbwWHKBX9/AJdl2g4JVq0KNYz10t
 /+vQ==
X-Gm-Message-State: APuU4Z9yagUA8EZSZxrPEqJbXN4XQDY4QZPy3S1hF+z/zWSBBTx7wdhP
 zIqoG2aRChH9OMdO1TxnlDrxPIn6pPodgsqG2H4RDhIZc6mwMzDgmByyZU65UCkYvRpFWeV9eRf
 ixZrtDoY=
X-Gm-Gg: AZFdTZc6biv5pXVIBN4WGqw/uiH6uDKpw+e32/8oumSgOHYZXdZYrYpcFpG7vVDPuRi
 9mBPe9RH/ov8p4Ck67xSLKG6pda4jPrB6H0gvwvAf5zP9ld7AGmd6xVxfZ3PFY2R8gC3iK1fmxr
 67WhYa7IFEIk0Z4nrTOQ/lvbB/r6oWKUuapI2w1uaJ8Ou34DxiqhhwoCN7mKFsQqpVNy+Gzwwdw
 /hJqVHsZ1iEEpnA/riKl1a6becKVikBE5huSXLHGYaImMJJNglOsKXlGnVoCDrZgrAt7Vi+rbft
 WbFO44GoevV9Yh2KVK35ZyHuWIEgT2dxM2RBB/IJ5kW7xdDHblQp0Hsn+R4TqcFBH2tPOiSyjy8
 ZvGjaGom+VWGGo9MMLfUmNNntQWx1KwyS/zKxpcXFrvYwf4CjCs1HfRwoBp8q3prLCA3nv7rVO3
 dJcjZlUAoYAIXJ0puRvx2W/LtFgrZRyg9GH4sDfWwYGmp4EEUlIhxbb6/J1KUiZkHaAewdtaXNA
 w7DAShmPfiuiByGivPpFy7Y4GrW8Vrn1zaW/LNM1/sC8SoXgEVhTtczT7wJYB0T45XJYhmnaB8c
 WAOKe0Mgykitrij3FnMQ333+MtdPNOR4AO34AyNmYVC5vm8OMWrkClno55oyO0hZgWk1gX+1sZK
 b7ySyJ8jKt4zaVmdxp1TIvD7gROX+/KqAo9PDiB3OpKwqMSdzzbSkDtrSOr7bmrqdfxShb5EFH4
 /NopPwNe8cXolz8TpbdMJHqzTS+lR9alyaizfzy31WLBAxw+ohvKXDCSjJ9BQ3m6/tY2YF4JmU7
 J5wGNwOnJv4TInYmOFk0bJfYFI=
X-Received: by 2002:a05:600c:3b07:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bc27b6b49amr34566445e9.13.1796981303313; 
 Fri, 11 Dec 2026 01:28:23 -0800 (PST)
Received: from rcc-ThinkPad-P14s-Gen-5.amarulasolutions.com
 (host-79-43-46-128.retail.telecomitalia.it. [79.43.46.128])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm36260245e9.10.2026.12.11.01.28.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:28:22 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 10:28:20 +0100
Message-ID: <20261211092820.529242-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libcppconnman: bump version to 2.1.0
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

https://github.com/amarula/libcppconnman/releases/tag/v2.1.0

Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---
 package/libcppconnman/libcppconnman.hash | 2 +-
 package/libcppconnman/libcppconnman.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libcppconnman/libcppconnman.hash b/package/libcppconnman/libcppconnman.hash
index 70960d4a17..8f2227bd49 100644
--- a/package/libcppconnman/libcppconnman.hash
+++ b/package/libcppconnman/libcppconnman.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  5eb38232c3f9fcf2136c6508472841f6ee88d7155c384f4e6f2f3de1cd2fba62  libcppconnman-2.0.0.tar.gz
+sha256  a5ecdba581a6c4e3b02991a47c8abdfb4dc072ba6e9ee476af7757456a2d8f41  libcppconnman-2.1.0.tar.gz
 sha256  7ffe1954587c77dfba1cf8eb9b2ea743671fa6e63f9e7a2f258119d42e14eefe  LICENSE
diff --git a/package/libcppconnman/libcppconnman.mk b/package/libcppconnman/libcppconnman.mk
index 1b41db3a0c..838012de0a 100644
--- a/package/libcppconnman/libcppconnman.mk
+++ b/package/libcppconnman/libcppconnman.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBCPPCONNMAN_VERSION = 2.0.0
+LIBCPPCONNMAN_VERSION = 2.1.0
 LIBCPPCONNMAN_SITE = $(call github,amarula,libcppconnman,v$(LIBCPPCONNMAN_VERSION))
 LIBCPPCONNMAN_LICENSE = LGPL-2.1-or-later
 LIBCPPCONNMAN_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
