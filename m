Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77DC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nLLRpTba;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zp5rqrjD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AD4740DDE;
	Thu, 10 Dec 2026 22:39:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CSSVLeaFfJMz; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B86BB40DE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942359;
	b=ql0w09zdQzZ9gibRVST3NtLO75rFfnz/TjLJJRIVxFlzibzAEY/QUxLRsCQz0Rn9PJhU
	 OmcPdHQu0IATF53DN4cbfq8nkQsS5oWQOtUQmfhpa574lIsHp1g53hMyTisLjwEoQMEmU
	 ZIfSyL4BfmKrVC3VbyGLi61iuVEL1TeatuZ+i0tm7w5gZ0VIvaWkXifWz9dORJmWyH2rZ
	 oMLkhBm0H3wixn1JzirgmMhr+j/b39ySHlsi6R/lpy1k+ZsdwYZnhaPe+i795iRpmZK+2
	 1alALrk3tXyIkqfxGmzwm82ihvpLROsYz8Nxr1NnssBcEatDkyOxzfD6FYjFXgtZpZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Lk7vUbEnLiUfTkAIJ/8SNAqlQbg1ILMFTJi2pCutJyY=;
	b=eQ8GaoftBoeAHvrxUprXTcMr+sEYP6YynjsHvXBjW6DcgYHZyn76aATJFvObEUe3/o9h
	 hdC3DSrrwkaE/+CzClEHL9mAdXIIzlf2vTBV7JtPkHKHcymgc9zHWS/EMzLlKbg1unEoS
	 mM/HZ/D18IcZ8wTqmov+y3DR/GMXzNG47gw7n3hM+kbsCFtIYOnHz65vC7n2n1IuHWIuk
	 pcWSZ5BOe5G9O78bcxqMHICgt7c13Yq1EkY50yLN3Mtuu7P75e0/EHMmJ4R6wZXdgoEnQ
	 1oD6/b2kpxppFm6WkinY/xVFKPzuiKq9AZ4RfJwPRgmuKo4EDDqK2sh6zyrIAHQJ9CQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942359;
	bh=Lk7vUbEnLiUfTkAIJ/8SNAqlQbg1ILMFTJi2pCutJyY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=nLLRpTbaSLId506qjIypA/a0/bTz9ZJ9PSzMfydzaMzH8qGF3R84zwXbczVt92AWG
	 QJpQslRFnWZccT9TVNJtFGNNAPnGXoWDBf4P32kulpU7LPucFw51+9NjqK+sFLyuma
	 Y2hE0IxqSJ2n0U9mQcbU0MgxJ6NxP5v/BH/M8f08Chk7u9Fsa5zN22YgI1+e/9QSKs
	 rWuCXYsmx9gCyYgZpaqlTswN9Sobzw6jF5qHZBjseGM3LZiMBycZ646c+DWqEBbfJ8
	 y2seRtSz4JifQ/N+HAXs/j0UmY9m71z4idGkr4kKI26CIMZqiPpbYj3CO0ttAvbBG1
	 nnGtdqMY/8ItQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B86BB40DE0;
	Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 53E29364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 45F7B60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ab8ZIKpOYGSd for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 67AC4607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zp5rqrjD
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 67AC4607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-85ac281604dso222846a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942351; x=1797547151; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YaYTrwfWEZJblNNpGa/yN7pCRmLuF0knr3IABOad240=;
 b=zp5rqrjD56CGw8xY7Te1UTfdhZsVOFRa8dDLALpykbuagjOGw1qUC05OrPvOEbx3Ik
 jTvox0cEedTMtGtdkBCFcCcDWxU8QweBt+ZRBhqJE/2BBWaJFvWdbdKnqhyzoPk6tbPF
 XRRgPVEsKHZuZ//c1GULX2vAMmdf1t0wv19Fcgtj0u8IvIylIy2nZ1t6FC4EW+eeuXVo
 j8OB4xFG+axlyR4Iqi+gHbjBDjyQ+dRnhGAjEVf4Kh2Jia4eXBT0NzQYqZhzwGZ5Y2/z
 HOglm0v0bl8fGpXDdtj2MaVn3+KkJfmGfV0EIyS54cB0xaeBjpqYKLeV+QJi8IvExt3h
 l9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942351; x=1797547151;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YaYTrwfWEZJblNNpGa/yN7pCRmLuF0knr3IABOad240=;
 b=bvfDbRPpAWMg3YPczv4XoH3afqji5sZJYc4MIW1U1Y+VjdtD3GIWcpOYsD5WtSIDgV
 DnQHw1B2+tOgCPm0fxP8d09W3a0rnBjNRzFj/MrGPDVvW4RSGmP9ohBo+kR2YaZ1Xhfl
 JWfEMQXebG0/7q3RM28afrqFHemD3JTtDGRIKOMEKdnLUglFuCiR0Cs8sotwrz6ky188
 yV0ZiJdpnUkCKjdM/GXyz5naSXz1v6OuxPBl0w5AEUxtK1KxV1iixcPaUK3kMSZDypil
 n1PENAhf8609lEwWMOpRWkcig7vZiFJHuArf6wVj8RlGLvtQgXlhUtpUNDa7PXdjS45f
 huWw==
X-Gm-Message-State: APuU4Z9YrhfiKY5A4U6FioxWg/fQc6Fh4Sy4zvbhgm5RMuuudGjKdOUD
 JRfEOnPuXHw+mlddMY9hUCuQZh+3XGGSv4oQVQeWcvKbuE2P0dESQwEG9h5RVbsugsk=
X-Gm-Gg: AZFdTZcpzFCqhdyFuJHrlI4H4s3b1fcBoBeaw6QT5PRSSB2shEI167ID5Lj5YXIqQI4
 4TR11alpYXLUUzHGYABWx0fYKcnLw8NSFXgJn57DoxvyLaKTeTqg6L/hxMTcxedDW5w9JZ0pRbd
 UPsIMiI5hmMHsbRrKtL54K8jcSgCPJ27tCc2P+hhGTvPzDyhL6aa88TKKpYwXirtgj8UrAXzED6
 SDBGi1jcvYXrjCbVb+OjVsTZUD5KGh73IE2LvUh14/6C3Xp4P3A2lR16Hzru9coS7HUNx/x5y7v
 WMPkxZRpgMYBw1kv+65r99JxdTJZE6mvyx9+5sZ59uwq3+jCaga3g1E67/i71qA6VxVzrCAmUf6
 Ep+g42l8chNq58GiJ9r1UFiLMDHzTQrqTcChsyBOyHA2XlkFK1bzNlahJcG8yjVPWDUy1uknsOV
 AEH5VAwfQTExpqhhNrT6xMIlMtZpVQWfnBKqubP2RlCE1BYQyq00f8KlbbT4k3fHd+aKSfbShak
 iXajmud37SEI57CDNRnmGgD6MYDhtjgTZ20HRolq+YJslcdQsi/qvWsEFw/dqIOL6596SGyPzEJ
 953goa+89Tjsz5sTQHE/feKdIW7itnJnI9jWhDv03XyBcoFwjuMddeILFrzWQNCd2G5Ov0J5HTx
 QgibZg1FzJsLXhPr4NSX1adj/QF4aRBbN2FhfY3pBq0QnX/zt3R3SmWZE6KsZzgkEC3njvXXnlq
 xVbx1xcfAaqqUGb2iYgNk44Zc9UxXIKbSLjZq6joPgralqXk3Meo3E8Adih1FAnaFB98COLA0fZ
 2b57A+bBNzTdJF1wK/ZMTnJHj1DZ1a0z7YG97p5rWBYsQ==
X-Received: by 2002:a05:6830:4106:b0:864:4b95:5706 with SMTP id
 46e09a7af769-8645bffc758mr1040719a34.23.1796942351212; 
 Thu, 10 Dec 2026 14:39:11 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:34 -0700
Message-ID: <20261210223840.3536640-20-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-passlib: bump to version 1.9.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-passlib/python-passlib.hash | 4 ++--
 package/python-passlib/python-passlib.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-passlib/python-passlib.hash b/package/python-passlib/python-passlib.hash
index ee83ead52d..2ac79112d6 100644
--- a/package/python-passlib/python-passlib.hash
+++ b/package/python-passlib/python-passlib.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/passlib/json
-md5  9bc8e0ca75c637bcc8f8d0925fd5951e  passlib-1.9.5.tar.gz
-sha256  15d39a9b2044a86f341a2e443170e4e9a6d71fe0266fe28b91032a8ca723f8aa  passlib-1.9.5.tar.gz
+md5  d5ca1ae3054208e6a05c8508aef1d292  passlib-1.9.6.tar.gz
+sha256  f9d440ac69d82781df69bc231b1f48b09f8578766c3baed45d2eb734ae320b46  passlib-1.9.6.tar.gz
 # Locally computed sha256 checksums
 sha256  a95ba8f1af88ff8d5f0d0c33519f430b7f9d8992b69d4bc369ac0423a7a05a89  LICENSE
diff --git a/package/python-passlib/python-passlib.mk b/package/python-passlib/python-passlib.mk
index dcf2e2d420..548f41618b 100644
--- a/package/python-passlib/python-passlib.mk
+++ b/package/python-passlib/python-passlib.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PASSLIB_VERSION = 1.9.5
+PYTHON_PASSLIB_VERSION = 1.9.6
 PYTHON_PASSLIB_SOURCE = passlib-$(PYTHON_PASSLIB_VERSION).tar.gz
-PYTHON_PASSLIB_SITE = https://files.pythonhosted.org/packages/4a/05/0c74404b2e028a949ab89eac270203dc151d3033656b60b2f71db9fea6dd
+PYTHON_PASSLIB_SITE = https://files.pythonhosted.org/packages/72/38/fed8eb065647a00f8bc603f6e55425776760a199a01e86672005da72bf10
 PYTHON_PASSLIB_SETUP_TYPE = hatch
 PYTHON_PASSLIB_LICENSE = BSD-3-Clause
 PYTHON_PASSLIB_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
