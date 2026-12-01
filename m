Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FA2606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ssvlMgmZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDGYCnF4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB5338104B;
	Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id me-URQl8bZYn; Tue,  1 Dec 2026 02:02:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB60E81025
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090532;
	b=e7vkwgzFrL36V37QMlN5VHe8CorrtxAr1onCDmDkWnRe8s3XDzO96DwY3YFIC6Ip/nbe
	 uQsHTOOTtl7e9bBys0ADKNcrWbx9lMPhcn/RFEAdvUwnMu1E2lXGtOvkPN4+ko0OBdCvB
	 PkBgO4EPpZ7FYmI1S+amjd6AuAH0MrLQyr+r2iECJHX30vo5u8p6QbtiAJmTTFeaiGWBk
	 Ed029IT36SGoYCt6DUB62x7EgizzYuhy4CG9nBKHixUebTK31bBfC7r7VJ1ZycuwInte1
	 MG8g2/nm8UeLcOpoxKmTYhNA4JefQCXw9PYTnsdtRMujQ4kuc1WnfzLAcZZIy2aONcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KYJNl5IwLqDpM4YXhuVBRb872Y74/vGYtk3KCuklDj4=;
	b=rBKkA+tr0l0X8FCndOisvpWLR1HOfkgbURAAuwg7J72Jham4oBERBs7pyzKIM40aEDSB
	 T+WwvW4tcqjU6SaPbW++XfL7YDRKoFElGWVC3dnOEhQWlVJq7DhOUBZwdfyxRfLuTKfIT
	 /clk9xpWsfit/eX5YI1t5G5T0Jh8VGWnIvjAK/pDxTUPIhVvCCyb8Jfezb5pMR5JIQT5F
	 16QE0c+1ZMdZgtTbeWHAcokN8DaDxs05lm0YgVm/KyHWKeHY4xTgnrhLKETWb3qNA5jgy
	 kjdBhVXNbPDPWgMBpNJYDkFiZd0t1126xn1lQS42mHM7oxmoW51FsIbGIWUWW61IM+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090532;
	bh=KYJNl5IwLqDpM4YXhuVBRb872Y74/vGYtk3KCuklDj4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ssvlMgmZSWoEYkYIvVHL0iflWesgMoDje952jwgzPrFBxOtrrRYYoWcGK+jTsw+Zl
	 g620JfAKsD1laCmIZ78Rx2Cj8PP4Zd8tNXIklAv34Hr8Hwxu4dUKu1E/X0Z73geDLy
	 IMV4fhE/uVULTN2maVImdFr8BRDZgKVxk3otb85bZHtJQ6Qll8DESEfSgYu9iPglOB
	 Jb7IDttkDpqFWhm5ppQbb6RqCZtcJxsIG26o/ZCeyp4OXuYPpL+sgVAVH4dUf4H3vM
	 AdlEty/WqPRCzPrWx/uGt8NHaPhLzrBtxfpKK4RD18/iW3LAu9xikd804ergIm8VSM
	 XTBRVnPmYjrfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB60E81025;
	Tue,  1 Dec 2026 02:02:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 544C9D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45A9C4074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m-Phk_b5DTEk for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FC394074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MDGYCnF4
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5FC394074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-475920b9ca2so3648982fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090525; x=1796695325; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Yml9hLNuMZ70mkx2MLPItBi922vWhZtqQuJ7J26Xmo=;
 b=MDGYCnF4/3TNOaWN5Qa6lTBGlysV5cqbWuPwKfiPXix1i5tDmn1t3q0WwYiLOBQeca
 1oOaZ/25Iy1V/JfXQj+oFnsW7XZXPpSZ0DNSnrzKI8GtkAkfk+Weju1E3VM4rXGvqH4i
 cUZfU901lldYvf5spxWg2iVBZmgAf8ZLNDpr4+VgZZ/izXUimDpBb3qEepxuhGixukIw
 W35HhFRni5v7g8K45CZp+xiL4b3pKLKOON3JKadsOYN/tAuIW4EE/0JDfDqCm9BOZKFs
 lehg1lKNAf0MtfHblfA5ZU40BO7z8RkNcSpij4aSPGhvc8cPAsliNy5+psYJzvoWs1yT
 a+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090525; x=1796695325;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Yml9hLNuMZ70mkx2MLPItBi922vWhZtqQuJ7J26Xmo=;
 b=J2x1hQDKag/x9gibXYNp+7Wbru2D0OmyjZtGEzJSRjQiyRc876k2dUffo5nL3p343a
 k9corC00OnozxMeJpamz6EdCKuYTWSVjqhZUVr1zlP9Ul4k0oWZUvaFQd/6ZO3Lgsz0B
 sFnoKrXiIQyW+ZnLVp9cd4tauJGgHP/u3WmkccCF969d51P24jmJJUI47Rag1EqJquGL
 KW2g1pjmmIMVX2vjs+GXfS73Uj69M8K2ch2c9VCzLrtzwQKazi0lKJfrO82Cubb4hu9n
 hiOI5555AnDVKCu6KU3kaioy6XGMy8l37WsUCaVdWwXycGBdBcavv6RyKMeS/7YbaysL
 s6FA==
X-Gm-Message-State: APuU4Z8un1a4JXZGHS7Bj10lBCwqsKF+LrHsIXixn9kwVYdchiv1JiWB
 p0dAuQFuzd7l5E6ldq31ErD/3wkArDw5LDeXupnl6452vjjeIaRgec50DYs53qx0iVo=
X-Gm-Gg: AZFdTZdojhSDqNDDQTm7Vu6alSP19pgr3clqIgKjJbnOPwTdjFx6zktQwA0v+7nGlKj
 aHypYUJTHFQIuRi0dr3FoFRj9jW9b+oGRyRtw6wFvX++/p1QNU2uI0i+UQv1TGmoZIeFnVjEitk
 QoEeXUeFOdUZGzzCAOcn5DlNoqAsk7oQnYRwLzPOf014X02+XcVX6uffSn0aB6Al42UVlUjrrM1
 zlgogGgLn2nhq8RPcxI0pDSVYaPczZCMCg9gw/Tm3b4XKe+K7+c3Ke1t8B/yNVUZ0a+63gQXf01
 30UWNOW0bClBwnVhj2ixU1KzUmgXCWDhLoR8KqThguvweDz4Eb5NPcm6e8C3gQLlVVwGTIfdRmG
 ugevXkQUhxQ45zMy1HkX92BVW7ZIlrCt2/ws9d3ze0KNM9dUJ3d7BZd1K/Qdg44m3n+AeQBkMUg
 8j6O/rp3X+t29O+a/MFXPup7S1iIqLWOSvyBD2sfhaKTkra41i8e8klhveP8xz1PatJANxd5D9G
 WZwCACrRDYD2xFtwsgO9QGupqhE1y7G0qtuB8USPfesQ0jge/Yzdcou2LXjMHdQh3nnG61rUgpi
 OvlMYlf/B3PeLql6orW9n03RQfRqc3+vbnsz9kE2MO2BEUJ+jtJJ9Nf9iTVQTO40I6yPbWDKO0+
 DgF6zQYB4stwAxZRkAkR2CYai02WFXt4pHj/pS9cKKS562TGsMyHt14TWSzExarCf0wMX6Lx0Hn
 NM8Y8XU7pMLx2QLvS6TWo96G0cLv4rdApwTPm1kmFA8923Q6otq+09oqQQ5KPzhYMPcaPoH0UKF
 daf
X-Received: by 2002:a05:6870:3183:b0:457:4470:96e2 with SMTP id
 586e51a60fabf-4ca13ad795fmr18951097fac.12.1796090524653; 
 Mon, 30 Nov 2026 18:02:04 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:54 -0700
Message-ID: <20261201020116.1873731-29-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-magic-wormhole: bump to version
 0.25.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-magic-wormhole/python-magic-wormhole.hash | 4 ++--
 package/python-magic-wormhole/python-magic-wormhole.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-magic-wormhole/python-magic-wormhole.hash b/package/python-magic-wormhole/python-magic-wormhole.hash
index f04a60770d..dc4f8b5e0e 100644
--- a/package/python-magic-wormhole/python-magic-wormhole.hash
+++ b/package/python-magic-wormhole/python-magic-wormhole.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/magic-wormhole/json
-md5  20b6a0c2f69f23c63eb15f166b12e912  magic_wormhole-0.24.0.tar.gz
-sha256  c01b4815878e5fbcad7a22cfa190c529349bf271164189a0ad955a34a8d4cde0  magic_wormhole-0.24.0.tar.gz
+md5  b7263cc9d235aaaa6a1c20bff27ee5f8  magic_wormhole-0.25.0.tar.gz
+sha256  c610dcbe72ae8934461c88d66d7dd24bfe8ccdd2094dee9857f491de23481a5a  magic_wormhole-0.25.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4a9cc2415c52cef591b6822eee68fed36d7e6d80284b09638cff61d762d99060  LICENSE
diff --git a/package/python-magic-wormhole/python-magic-wormhole.mk b/package/python-magic-wormhole/python-magic-wormhole.mk
index d2ae7a09c0..0215ee3949 100644
--- a/package/python-magic-wormhole/python-magic-wormhole.mk
+++ b/package/python-magic-wormhole/python-magic-wormhole.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MAGIC_WORMHOLE_VERSION = 0.24.0
+PYTHON_MAGIC_WORMHOLE_VERSION = 0.25.0
 PYTHON_MAGIC_WORMHOLE_SOURCE = magic_wormhole-$(PYTHON_MAGIC_WORMHOLE_VERSION).tar.gz
-PYTHON_MAGIC_WORMHOLE_SITE = https://files.pythonhosted.org/packages/d7/8c/964308aeed7b828ca726da4bbfcc8f2bc89713b39ba768e24ce6331b30f3
+PYTHON_MAGIC_WORMHOLE_SITE = https://files.pythonhosted.org/packages/67/86/df9282587dfab5cc4d198b3810b9c2ff8ee67849fee6be989101dd20e559
 PYTHON_MAGIC_WORMHOLE_SETUP_TYPE = setuptools
 PYTHON_MAGIC_WORMHOLE_LICENSE = MIT
 PYTHON_MAGIC_WORMHOLE_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
